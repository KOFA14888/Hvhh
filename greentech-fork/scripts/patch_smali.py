#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Applies exact, assertion-checked smali edits for the Winlator GreenTech fork
onto a copy of disassembled Winlator 10.0 (Hotfix) classes.dex.

Usage: python3 patch_smali.py <smali_tree_to_edit> <fork_dir>

What it changes (NEVER changes class descriptors Lcom/winlator/... and NEVER changes
activity class names):
 1. Hardcoded internal storage path "/data/data/com.winlator/storage" ->
    "/data/data/com.greentech.winlator/storage" (3 files: WineUtils, Container,
    ContainerDetailFragment). WineUtils creates it via mkdirs()+chmod.
 2. New-container defaults in Container.<init> and ContainerDetailFragment:
    resolution 1280x720 -> 854x480, Box64 preset INTERMEDIATE -> PERFORMANCE.
 3. MainActivity.onCreate calls GTBridge.onMainCreate(Activity) at the end.
 4. MainActivity.onNavigationItemSelected calls GTBridge.handleDrawerItem(Activity, MenuItem)
    (adds "GreenTech: Пресеты и гайд" item to drawer, handles its clicks).
 5. XServerDisplayActivity.setupUI() auto-shows profile id=4 ("GTA / CRMP") on normal
    container launches (when shortcut == null and preference gt_touch_auto=true),
    without overriding shortcut profiles or any profile already visible.
 6. Copies compiled com/greentech/*.smali from fork's smali_prebuilt into tree.
"""
import glob
import os
import re
import shutil
import sys


def find_method_block(text, header_substr):
    lines = text.splitlines(True)
    cur_method = None
    for i, ln in enumerate(lines):
        if ln.startswith(".method"):
            if header_substr in ln:
                assert cur_method is None, "Multiple methods matched %r" % header_substr
                cur_method = [i, None]
        elif ln.startswith(".end method"):
            if cur_method is not None and cur_method[1] is None:
                cur_method[1] = i
                start, end = cur_method
                block = "".join(lines[start:end + 1])
                return start, end, block
            cur_method = None
    raise RuntimeError("Method not found: " + header_substr)


def patch_method(text, header_substr, fn):
    s, e, block = find_method_block(text, header_substr)
    new_block = fn(block)
    assert block != new_block or block in text
    lines = text.splitlines(True)
    return "".join(lines[:s]) + new_block + "".join(lines[e + 1:])


def main():
    smali_dir = os.path.abspath(sys.argv[1])
    fork_dir = os.path.abspath(sys.argv[2])

    # 1. Package-private storage path for drive E:
    old_storage = "/data/data/com.winlator/storage"
    new_storage = "/data/data/com.greentech.winlator/storage"
    storage_hits = 0
    files_with_storage = set()
    for p in glob.glob(os.path.join(smali_dir, "**", "*.smali"), recursive=True):
        t = open(p, encoding="utf-8").read()
        c = t.count(old_storage)
        if c:
            t = t.replace(old_storage, new_storage)
            open(p, "w", encoding="utf-8").write(t)
            storage_hits += c
            files_with_storage.add(os.path.relpath(p, smali_dir))
    assert storage_hits == 3, "Expected 3 storage path hits, got %d (%s)" % (storage_hits, files_with_storage)
    assert files_with_storage == {
        "com/winlator/container/Container.smali",
        "com/winlator/core/WineUtils.smali",
        "com/winlator/ContainerDetailFragment.smali",
    }, "Unexpected storage path files: %s" % files_with_storage
    print("Storage path patched in %s" % sorted(files_with_storage), flush=True)

    # 2a. Container.<init> defaults
    cpath = os.path.join(smali_dir, "com/winlator/container/Container.smali")
    ct = open(cpath, encoding="utf-8").read()

    def c_init_defaults(b):
        assert b.count('const-string v0, "1280x720"') == 1
        assert b.count('const-string v0, "INTERMEDIATE"') == 1
        b = b.replace('const-string v0, "1280x720"', 'const-string v0, "854x480"')
        b = b.replace('const-string v0, "INTERMEDIATE"', 'const-string v0, "PERFORMANCE"')
        return b
    ct = patch_method(ct, ".method public constructor <init>(I)V", c_init_defaults)
    open(cpath, "w", encoding="utf-8").write(ct)
    print("Container.<init> FPS defaults patched", flush=True)

    # 2b. ContainerDetailFragment new container defaults
    cdfp = os.path.join(smali_dir, "com/winlator/ContainerDetailFragment.smali")
    cdft = open(cdfp, encoding="utf-8").read()
    anchor_screen = ':cond_8c\n    const-string v0, "1280x720"\n\n    :goto_8e\n    invoke-static {v10, v0}, Lcom/winlator/ContainerDetailFragment;->loadScreenSizeSpinner(Landroid/view/View;Ljava/lang/String;)V'
    assert cdft.count(anchor_screen) == 1, "CDF screenSize anchor mismatch"
    cdft = cdft.replace(anchor_screen, anchor_screen.replace('"1280x720"', '"854x480"'), 1)

    anchor_pref = 'const-string v3, "INTERMEDIATE"\n\n    invoke-interface {v13, v1, v3}, Landroid/content/SharedPreferences;->getString'
    assert cdft.count(anchor_pref) == 1, "CDF box64Preset preference default anchor mismatch (%d)" % cdft.count(anchor_pref)
    cdft = cdft.replace(anchor_pref, anchor_pref.replace('"INTERMEDIATE"', '"PERFORMANCE"'), 1)
    open(cdfp, "w", encoding="utf-8").write(cdft)
    print("ContainerDetailFragment new container defaults patched", flush=True)

    # 3 & 4. MainActivity hooks
    mp = os.path.join(smali_dir, "com/winlator/MainActivity.smali")
    mt = open(mp, encoding="utf-8").read()

    def oncreate_patch(b):
        target = "    return-void\n.end method\n"
        assert b.endswith(target) or b.rstrip("\n").endswith("return-void\n.end method"), "Unexpected onCreate tail"
        idx = b.rfind("return-void")
        inject = "invoke-static {p0}, Lcom/greentech/GTBridge;->onMainCreate(Landroid/app/Activity;)V\n\n    "
        return b[:idx] + inject + b[idx:]
    mt = patch_method(mt, ".method protected onCreate(Landroid/os/Bundle;)V", oncreate_patch)

    def nav_patch(b):
        assert "gt_nav_continue" not in b
        anchor = "    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;"
        assert anchor in b, "Navigation anchor missing"
        code = (
            "    invoke-static {p0, p1}, Lcom/greentech/GTBridge;->handleDrawerItem(Landroid/app/Activity;Landroid/view/MenuItem;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :gt_nav_continue\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :gt_nav_continue\n\n"
        )
        return b.replace(anchor, code + anchor, 1)
    mt = patch_method(mt, ".method public onNavigationItemSelected(Landroid/view/MenuItem;)Z", nav_patch)
    open(mp, "w", encoding="utf-8").write(mt)
    print("MainActivity hooks patched", flush=True)

    # 5. XServerDisplayActivity.setupUI() auto-show GTA / CRMP
    xp = os.path.join(smali_dir, "com/winlator/XServerDisplayActivity.smali")
    xt = open(xp, encoding="utf-8").read()

    def xs_patch(b):
        assert ":gt_touch_done" not in b
        mreg = re.search(r'^    \.registers (\d+)\n', b, re.M)
        assert mreg, "Missing .registers directive"
        n_old = int(mreg.group(1))
        pregs = [int(x) for x in re.findall(r'\bp(\d+)\b', b)]
        pc = max(pregs) + 1 if pregs else 1
        assert pc >= 1
        first_new = n_old - pc
        n_new = n_old + 8
        r0, r1, r2 = "v%d" % first_new, "v%d" % (first_new + 1), "v%d" % (first_new + 2)
        # Sanity: r0..r2 must be strictly above original locals (n_old - pc) and far below new p0 (n_new - pc)
        assert first_new >= n_old - pc and first_new + 2 < n_new - pc

        b = b[:mreg.start()] + "    .registers %d\n" % n_new + b[mreg.end():]
        label_line = "    :cond_11a\n"
        assert b.count(label_line) == 1, "cond_11a label not unique"
        code = "\n".join([
            "    :cond_11a",
            "",
            "    # GT fork: auto-show profile id=4 (GTA / CRMP) on normal container start",
            "    iget-object %s, p0, Lcom/winlator/XServerDisplayActivity;->shortcut:Lcom/winlator/container/Shortcut;" % r0,
            "",
            "    if-nez %s, :gt_touch_done" % r0,
            "",
            "    invoke-static {p0}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;",
            "",
            "    move-result-object %s" % r1,
            "",
            '    const-string %s, "gt_touch_auto"' % r2,
            "",
            "    const/4 %s, 0x1" % r0,
            "",
            "    invoke-interface {%s, %s, %s}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z" % (r1, r2, r0),
            "",
            "    move-result %s" % r1,
            "",
            "    if-eqz %s, :gt_touch_done" % r1,
            "",
            "    iget-object %s, p0, Lcom/winlator/XServerDisplayActivity;->inputControlsManager:Lcom/winlator/inputcontrols/InputControlsManager;" % r1,
            "",
            "    const/4 %s, 0x4" % r2,
            "",
            "    invoke-virtual {%s, %s}, Lcom/winlator/inputcontrols/InputControlsManager;->getProfile(I)Lcom/winlator/inputcontrols/ControlsProfile;" % (r1, r2),
            "",
            "    move-result-object %s" % r2,
            "",
            "    if-eqz %s, :gt_touch_done" % r2,
            "",
            "    invoke-direct {p0, %s}, Lcom/winlator/XServerDisplayActivity;->showInputControls(Lcom/winlator/inputcontrols/ControlsProfile;)V" % r2,
            "",
            "    :gt_touch_done",
            "",
        ])
        return b.replace(label_line, code, 1)

    xt = patch_method(xt, ".method private setupUI()V", xs_patch)
    open(xp, "w", encoding="utf-8").write(xt)
    print("XServerDisplayActivity auto-touch hook patched", flush=True)

    # 6. Copy compiled com/greentech smali
    src_dir = os.path.join(fork_dir, "smali_prebuilt", "com", "greentech")
    files = sorted(glob.glob(os.path.join(src_dir, "*.smali")))
    assert files, "No prebuilt GTBridge smali in " + src_dir
    dst_dir = os.path.join(smali_dir, "com", "greentech")
    os.makedirs(dst_dir, exist_ok=True)
    for f in files:
        shutil.copy2(f, os.path.join(dst_dir, os.path.basename(f)))
    print("Copied %d com.greentech smali files" % len(files), flush=True)


if __name__ == "__main__":
    main()
