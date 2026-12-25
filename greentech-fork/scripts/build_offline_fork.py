#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Reproducible build for Winlator GreenTech fork (com.greentech.winlator).
Reads build inputs from <fork>/work/ (override via GT_WORK_DIR); output APK path via GT_FINAL_APK.
Does NOT touch resources.arsc or binary XML in res/.
"""
import os
import re
import shutil
import struct
import subprocess
import sys
import zipfile

# In the Arena workspace this exact build script lives at greentech-fork/work/build_fork.py
# (the work/ folder holds local build-only tools, base.apk, clean smali tree, android.jar and keystore).
FORK = os.environ.get("GT_FORK_DIR", os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
WORK = os.environ.get("GT_WORK_DIR", os.path.join(FORK, "work"))
JAVA = "/tmp/jdk4py/jdk4py/java-runtime/bin/java"
if not os.path.isfile(JAVA):
    raise SystemExit("Java binary not found at " + JAVA)

TOOLS_JAR = os.path.join(WORK, "tools", "tools.jar")
DX_JAR = os.path.join(WORK, "tools", "dx.jar")
SMALI_JAR = os.path.join(WORK, "tools", "smali.jar")
BAKSMALI_JAR = os.path.join(WORK, "tools", "baksmali.jar")
APKSIGNER_JAR = os.path.join(WORK, "tools", "apksigner.jar")
ANDROID_JAR = os.path.join(WORK, "libs", "android.jar")
BASE_APK = os.path.join(WORK, "base.apk")
CLEAN_SMALI = os.path.join(WORK, "base_smali_clean")
WALLPAPER_SRC = os.path.join(WORK, "assets_src", "win10_wallpaper.png")
KEYSTORE = os.path.join(WORK, "keystore", "greentech.keystore")
KS_PASS = "GreenTech2026"
KEY_PASS = "GreenTech2026"
KS_ALIAS = "greentech"

STAGE_DIR = os.path.join(WORK, "building")
SMALI_TREE = os.path.join(STAGE_DIR, "smali_tree")
CLASSES_OUT = os.path.join(STAGE_DIR, "classes_out")
GT_SMALI_OUT = os.path.join(STAGE_DIR, "gt_smali")
UNSIGNED_ALIGNED = os.path.join(STAGE_DIR, "green_aligned.apk")
FINAL_APK = os.environ.get("GT_FINAL_APK", os.path.join(os.path.dirname(FORK.rstrip(os.sep)), "Winlator-GreenTech.apk"))


def run(cmd, cwd=None):
    print(">>", " ".join(cmd[:8]), ("... (%d args)" % len(cmd)) if len(cmd) > 8 else "")
    p = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if p.returncode != 0:
        print(p.stdout[-12000:])
        raise SystemExit("Command failed with code %d: %s" % (p.returncode, cmd[0:5]))
    return p.stdout


def fresh_dir(path):
    if os.path.exists(path):
        shutil.rmtree(path)
    os.makedirs(path, exist_ok=True)


# ---------------------------------------------------------------------------
# 1. Compile GTBridge.java with stubs (stubs are ONLY on classpath, never in dex)
# ---------------------------------------------------------------------------
print("=== Stage 1: javac -> dx -> baksmali for GTBridge ===")
fresh_dir(STAGE_DIR)
os.makedirs(CLASSES_OUT, exist_ok=True)

stubs = []
for root, _, files in os.walk(os.path.join(FORK, "stubs_src")):
    for f in sorted(files):
        if f.endswith(".java"):
            stubs.append(os.path.join(root, f))
gt_java = os.path.join(FORK, "java_src", "com", "greentech", "GTBridge.java")
assert os.path.isfile(gt_java), "Missing GTBridge.java"

run([
    JAVA, "-cp", TOOLS_JAR, "com.sun.tools.javac.Main",
    "-source", "1.8", "-target", "1.8", "-encoding", "UTF-8",
    "-bootclasspath", ANDROID_JAR,
    "-d", CLASSES_OUT,
] + stubs + [gt_java])

gt_pkg_dir = os.path.join(CLASSES_OUT, "com", "greentech")
class_files = [os.path.join(gt_pkg_dir, f) for f in sorted(os.listdir(gt_pkg_dir)) if f.endswith(".class")]
assert os.path.isfile(os.path.join(gt_pkg_dir, "GTBridge.class")), "GTBridge.class not produced"
print("Compiled GTBridge classes:", [os.path.basename(p) for p in class_files])
# Assert stubs never entered classes list
assert all(p.startswith(gt_pkg_dir + "/GTBridge") for p in class_files)

gt_dex = os.path.join(STAGE_DIR, "gt.dex")
rel_class_files = [os.path.relpath(p, CLASSES_OUT) for p in class_files]
run([JAVA, "-cp", DX_JAR, "com.android.dx.command.Main", "--dex", "--output=" + gt_dex] + rel_class_files, cwd=CLASSES_OUT)
run([JAVA, "-jar", BAKSMALI_JAR, "disassemble", gt_dex, "-o", GT_SMALI_OUT])


# ---------------------------------------------------------------------------
# 2. Static verification: every com/winlator / androidx / material method called by GTBridge
#    actually exists in the base APK's smali (prevents NoSuchMethodError at runtime).
# ---------------------------------------------------------------------------
print("=== Stage 2: verify GTBridge method/class references against base smali ===")
method_index = {}
for root, _, files in os.walk(CLEAN_SMALI):
    for fn in files:
        if not fn.endswith(".smali"):
            continue
        p = os.path.join(root, fn)
        with open(p, "r", encoding="utf-8") as fh:
            txt = fh.read()
        m = re.search(r"^\.class[^\n]*?(L[^;]+;)", txt, re.M)
        if not m:
            continue
        cls = m.group(1)
        defs = set()
        for mm in re.finditer(r"^\.method[^\n]*", txt, re.M):
            header = mm.group(0)
            body = header[len(".method"):].strip()
            # method sig is last token after modifiers, e.g. getName()Ljava/lang/String;
            sig = body.split()[-1]
            defs.add(sig)
        method_index[cls] = defs

gt_files = sorted(
    os.path.join(root, f)
    for root, _, files in os.walk(os.path.join(GT_SMALI_OUT, "com", "greentech"))
    for f in files if f.endswith(".smali")
)
assert any(p.endswith("/GTBridge.smali") for p in gt_files)

gt_method_index = {}
for p in gt_files:
    with open(p, "r", encoding="utf-8") as fh:
        txt = fh.read()
    cm = re.search(r"^\.class[^\n]*?(L[^;]+;)", txt, re.M)
    if cm:
        defs = set()
        for mm in re.finditer(r"^\.method[^\n]*", txt, re.M):
            defs.add(mm.group(0)[len(".method"):].strip().split()[-1])
        gt_method_index[cm.group(1)] = defs

invoke_re = re.compile(r"invoke-\w+(?:/range)?\s+\{[^}]*\},\s+(L[^;]+;)->(\S+)")
checked = 0
missing = []
for p in gt_files:
    with open(p, "r", encoding="utf-8") as fh:
        txt = fh.read()
    for cls, rest in invoke_re.findall(txt):
        if cls.startswith("Lcom/greentech/GTBridge"):
            if rest not in gt_method_index.get(cls, set()):
                missing.append(("SELF:" + cls, rest))
            continue
        if cls.startswith("Lcom/winlator/") or cls.startswith("Landroidx/preference/") or cls.startswith("Lcom/google/android/material/navigation/"):
            checked += 1
            defs = method_index.get(cls)
            if defs is None or rest not in defs:
                missing.append((cls, rest))

# Allow methods inherited from standard Android/Java superclasses only if declared in parent smali chain — here
# all invoked methods on MainActivity / Container / RootFS / etc. are verified direct. Print exact misses for review.
real_missing = []
for cls, rest in missing:
    # Walk superclass chain in CLEAN_SMALI if needed
    cur = cls
    ok = False
    seen = set()
    while cur and cur not in seen:
        seen.add(cur)
        if cur in method_index and rest in method_index[cur]:
            ok = True
            break
        # find superclass from smali file
        found_super = None
        for k in [cur]:
            path_rel = k[1:-1] + ".smali"
            sp = os.path.join(CLEAN_SMALI, path_rel)
            if os.path.isfile(sp):
                with open(sp, "r", encoding="utf-8") as fh:
                    head = fh.read(1200)
                ms = re.search(r"^\.super\s+(L[^;]+;)", head, re.M)
                if ms:
                    found_super = ms.group(1)
        cur = found_super
    if not ok:
        real_missing.append((cls, rest))

assert not real_missing, "GTBridge references non-existing methods: %s" % real_missing
print("Verified %d external calls in GTBridge smali — all exist in base classes." % checked)


# ---------------------------------------------------------------------------
# 3. Copy clean smali tree and apply patches
# ---------------------------------------------------------------------------
print("=== Stage 3: prepare smali tree and apply patches ===")
shutil.copytree(CLEAN_SMALI, SMALI_TREE)

# 3a. Replace com/greentech/GTBridge*.smali with freshly compiled ones (remove old $PresetRunner etc.)
dest_gt_dir = os.path.join(SMALI_TREE, "com", "greentech")
for fn in list(os.listdir(dest_gt_dir)):
    if fn.startswith("GTBridge") and fn.endswith(".smali"):
        os.remove(os.path.join(dest_gt_dir, fn))
for p in gt_files:
    shutil.copy2(p, os.path.join(dest_gt_dir, os.path.basename(p)))


def read_smali(rel):
    with open(os.path.join(SMALI_TREE, rel), "r", encoding="utf-8") as fh:
        return fh.read()


def write_smali(rel, txt):
    with open(os.path.join(SMALI_TREE, rel), "w", encoding="utf-8") as fh:
        fh.write(txt)


def get_method_block(txt, signature_part):
    key = signature_part.strip()
    if key.startswith(".method"):
        key = key[len(".method"):].strip()
    m = re.search(r"^\.method[^\n]*?" + re.escape(key) + r"[^\n]*$", txt, re.M)
    assert m, "Method header not found: " + signature_part
    start = m.start()
    end = txt.find(".end method", start)
    assert end > start, "Method end not found for " + signature_part
    end += len(".end method")
    return start, end, txt[start:end]


def insert_early_return_void(txt, signature_part):
    start, end, block = get_method_block(txt, signature_part)
    first_line = block.splitlines()[0]
    assert first_line.rstrip().endswith(")V"), "Not a void method, refusing return-void: " + first_line
    assert "return-void\n" in block
    lines = block.splitlines(True)
    out = [lines[0]]
    inserted = False
    for l in lines[1:]:
        st = l.strip()
        if not inserted and st and not st.startswith(".") and not st.startswith("#") and not st.startswith(":"):
            out.append("    return-void\n\n")
            inserted = True
        out.append(l)
    assert inserted, "Could not find body instruction to insert return-void before in " + signature_part
    return txt[:start] + "".join(out) + txt[end:]


# 3b. MainActivity hooks (already in base, verify!)
ma = read_smali("com/winlator/MainActivity.smali")
assert "Lcom/greentech/GTBridge;->onMainCreate(Landroid/app/Activity;)V" in ma, "Missing onMainCreate hook"
assert "Lcom/greentech/GTBridge;->handleDrawerItem(Landroid/app/Activity;Landroid/view/MenuItem;)Z" in ma, "Missing handleDrawerItem hook"
print("OK MainActivity GTBridge hooks already present.")

# 3c. XServerDisplayActivity: autoTouchProfile hook present + installWallpaper before WineThemeManager.apply
xda = read_smali("com/winlator/XServerDisplayActivity.smali")
assert "Lcom/greentech/GTBridge;->autoTouchProfile(Landroid/content/Context;)Lcom/winlator/inputcontrols/ControlsProfile;" in xda, "Missing autoTouchProfile hook"

apply_call = "invoke-static {p0, v6, v10}, Lcom/winlator/core/WineThemeManager;->apply(Landroid/content/Context;Lcom/winlator/core/WineThemeManager$ThemeInfo;Lcom/winlator/xserver/ScreenInfo;)V"
assert xda.count(apply_call) == 1, "Expected exactly one WineThemeManager.apply site, got %d" % xda.count(apply_call)
wall_hook = (
    "invoke-static {p0}, Lcom/greentech/GTBridge;->installWallpaper(Landroid/content/Context;)V\n\n    "
    + apply_call
)
xda = xda.replace(apply_call, wall_hook, 1)
write_smali("com/winlator/XServerDisplayActivity.smali", xda)
print("OK XServerDisplayActivity wallpaper hook added.")

# 3d. ContainerDetailFragment: simplifyContainerScreen(p1) at end of onViewCreated
cdf_rel = "com/winlator/ContainerDetailFragment.smali"
cdf = read_smali(cdf_rel)
s, e, blk = get_method_block(cdf, ".method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V")
assert ".param p1, \"view\"" in blk, "Expected p1 named 'view' in onViewCreated"
rt_idx = blk.rfind("return-void")
assert rt_idx > 0
new_blk = blk[:rt_idx] + "invoke-static {p1}, Lcom/greentech/GTBridge;->simplifyContainerScreen(Landroid/view/View;)V\n\n    " + blk[rt_idx:]
cdf = cdf[:s] + new_blk + cdf[e:]
write_smali(cdf_rel, cdf)
print("OK ContainerDetailFragment simplification hook added (BTConfirm untouched).")

def strip_to_return_void(txt, signature_part):
    start, end, block = get_method_block(txt, signature_part)
    header_line = block.splitlines()[0].strip()
    assert header_line.startswith(".method") and header_line.endswith(")V"), "Expected void method header: " + header_line
    clean = header_line + "\n    .locals 0\n\n    return-void\n.end method"
    return txt[:start] + clean + txt[end:]


# 3e. InstallableComponents: block online downloads from GitHub, keep offline loadSpinner/extractFile working
ic_rel = "com/winlator/core/InstallableComponents.smali"
ic = read_smali(ic_rel)
ic = strip_to_return_void(ic, ".method private static downloadComponentFile(")
ic = strip_to_return_void(ic, "showDownloadableListDialog(Lcom/winlator/core/InstallableComponents$Type;")
# Hide "install" (download new versions) button in initViews
s, e, blk = get_method_block(ic, ".method public static initViews(")
assert ":gt_hide_install_done" not in blk
ikey = blk.find('const-string v0, "install"')
assert ikey >= 0
mro = blk.find("move-result-object v0", ikey)
assert mro > 0
mro_end = mro + len("move-result-object v0")
inject = (
    mro_text := blk[mro:mro_end]
) + "\n\n    if-eqz v0, :gt_hide_install_done\n    const/16 v1, 0x8\n    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V\n\n    :gt_hide_install_done"
blk2 = blk[:mro] + inject + blk[mro_end:]
ic = ic[:s] + blk2 + ic[e:]
assert "raw.githubusercontent.com" not in ic, "GitHub URL unexpectedly remains in InstallableComponents!"
write_smali(ic_rel, ic)
print("OK InstallableComponents downloads disabled offline (extractFile/loadSpinner preserved).")

# 3f. InputControlsFragment: disable online profile downloads from GitHub (local profiles still work)
icf_rel = "com/winlator/InputControlsFragment.smali"
icf = read_smali(icf_rel)
icf = strip_to_return_void(icf, ".method private downloadProfileList(")
icf = strip_to_return_void(icf, ".method private downloadSelectedProfiles(")
# Both download methods already got an immediate return-void above; local profile loading/editing stays intact.
write_smali(icf_rel, icf)
print("OK InputControlsFragment GitHub profile downloads disabled.")

# 3g. WineUtils: clear Wine AddonsURL in registry so Wine's own dialog never fetches GitHub addons
wu_rel = "com/winlator/core/WineUtils.smali"
wu = read_smali(wu_rel)
old_addon = 'const-string v1, "https://raw.githubusercontent.com/brunodev85/winlator/main/wine_addons/"'
assert wu.count(old_addon) == 1
wu = wu.replace(old_addon, 'const-string v1, ""')
write_smali(wu_rel, wu)
print("OK WineUtils AddonsURL cleared (offline).")

# 3h. WineThemeManager: Win10 blue default accent, blue active title with white text, blue highlight
wt_rel = "com/winlator/core/WineThemeManager.smali"
wt = read_smali(wt_rel)
assert wt.count('",#0277bd"') == 1
wt = wt.replace('",#0277bd"', '",#0078D7"')
# Line ~63 initial register v0 = "96 125 139" -> "0 120 215" (used for ActiveTitle and GradientActiveTitle in LIGHT)
old_v0 = 'const-string v0, "96 125 139"'
assert wt.count(old_v0) == 1, "Expected one initial '96 125 139' literal"
wt = wt.replace(old_v0, 'const-string v0, "0 120 215"')
# v14 "2 136 209" (accent for Hilight / MenuHilight) -> Win10 blue "0 120 215"
old_acc = 'const-string v14, "2 136 209"'
assert wt.count(old_acc) == 1
wt = wt.replace(old_acc, 'const-string v14, "0 120 215"')
write_smali(wt_rel, wt)
print("OK WineThemeManager Win10 blue accent applied (LIGHT ActiveTitle = 0 120 215, TitleText = 255 255 255, Hilight = 0 120 215).")


# 3i. RootFS hardcoded prefix fix: run GTBridge.prepareGuestRuntime(ctx, rootDir) in
#     GuestProgramLauncherComponent.execGuestProgram() right after extractBox64File() has run in start()
#     and right before building the "box64 ..." command + ProcessHelper.exec(...).
gpl_rel = "com/winlator/xenvironment/components/GuestProgramLauncherComponent.smali"
gpl = read_smali(gpl_rel)
s, e, blk = get_method_block(gpl, ".method private execGuestProgram()I")
assert "GTBridge;->prepareGuestRuntime(" not in blk, "RootFS runtime fix hook already applied in tree"
env_field_ref = "iget-object v0, p0, Lcom/winlator/xenvironment/EnvironmentComponent;->environment:Lcom/winlator/xenvironment/XEnvironment;"
assert env_field_ref in blk, "Expected environment field iget in execGuestProgram"
target_new = "new-instance v2, Lcom/winlator/core/EnvVars;"
assert blk.count(target_new) == 1, "Expected exactly one 'new-instance v2, EnvVars' in execGuestProgram"
idx = blk.index(target_new)
hook_block = (
    "iget-object v2, p0, Lcom/winlator/xenvironment/EnvironmentComponent;->environment:Lcom/winlator/xenvironment/XEnvironment;\n\n"
    "    invoke-virtual {v2}, Lcom/winlator/xenvironment/XEnvironment;->getContext()Landroid/content/Context;\n\n"
    "    move-result-object v2\n\n"
    "    invoke-static {v2, v1}, Lcom/greentech/GTBridge;->prepareGuestRuntime(Landroid/content/Context;Ljava/io/File;)V\n\n"
    "    "
)
blk2 = blk[:idx] + hook_block + blk[idx:]
gpl = gpl[:s] + blk2 + gpl[e:]
write_smali(gpl_rel, gpl)
print("OK GuestProgramLauncherComponent: RootFS hardcoded prefix fix hook inserted before guest exec.")


# 3j. Fix WineUtils.updateWineprefix WINEPREFIX: must point inside RootFS (rootDir + "/home/xuser/.wine"),
#     not the bare Android-root-relative path "/home/xuser/.wine" (which makes `wine wineboot -u` fail with
#     ENOENT -> exit_group(1), and lambda$onCreate$1 then calls finish(), kicking the user out on first entry).
wu_rel = "com/winlator/core/WineUtils.smali"
wu = read_smali(wu_rel)
s, e, blk = get_method_block(
    wu,
    ".method public static updateWineprefix(Landroid/content/Context;Lcom/winlator/core/Callback;)V",
)
assert 'const-string v5, "/home/xuser/.wine"' in blk, "Expected bare WINEPREFIX literal in updateWineprefix"
old_wp = (
    '    const-string v5, "/home/xuser/.wine"\n\n'
    '    invoke-virtual {v3, v4, v5}, Lcom/winlator/core/EnvVars;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/winlator/core/EnvVars;'
)
new_wp = (
    '    new-instance v5, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;\n\n'
    '    move-result-object v6\n\n'
    '    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    const-string v6, "/home/xuser/.wine"\n\n'
    '    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v5\n\n'
    '    invoke-virtual {v3, v4, v5}, Lcom/winlator/core/EnvVars;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/winlator/core/EnvVars;'
)
assert blk.count(old_wp) == 1, "Expected exact WINEPREFIX put block in updateWineprefix"
blk2 = blk.replace(old_wp, new_wp, 1)
assert '.registers 9' in blk2, "updateWineprefix register frame changed unexpectedly"
assert blk2.count('move-result-object v1') == 1, "updateWineprefix rootDir assignment changed unexpectedly"
wu = wu[:s] + blk2 + wu[e:]
write_smali(wu_rel, wu)
print("OK WineUtils.updateWineprefix WINEPREFIX fixed to <rootDir>/home/xuser/.wine.")


# ---------------------------------------------------------------------------
# 4. Assemble classes.dex with smali
# ---------------------------------------------------------------------------
print("=== Stage 4: smali assemble classes.dex ===")
new_dex = os.path.join(STAGE_DIR, "classes.dex")
s_out = run([JAVA, "-jar", SMALI_JAR, "assemble", SMALI_TREE, "-o", new_dex])
if s_out.strip():
    print(s_out[-3000:])
with zipfile.ZipFile(BASE_APK, "r") as _zb:
    base_dex_size = _zb.getinfo("classes.dex").file_size
assert os.path.isfile(new_dex), "smali exited 0 but did NOT create classes.dex! Output: " + s_out[-2000:]
assert os.path.getsize(new_dex) > int(base_dex_size * 0.8), "Assembled classes.dex unexpectedly small: %d vs base %d" % (os.path.getsize(new_dex), base_dex_size)
print("Assembled classes.dex size:", os.path.getsize(new_dex), "base:", base_dex_size)


# ---------------------------------------------------------------------------
# 5. Repack APK preserving resources.arsc & lib/*.so SHA-256 and 4096 alignment
# ---------------------------------------------------------------------------
print("=== Stage 5: repack APK ===")
WINE_STARTMENU_JSON = (
    '{\r\n'
)

import json
start_menu = [
    {
        "name": "GreenTech",
        "children": [
            {"name": "Файлы и диск G: (GreenTechGames)", "path": "C:/windows/wfm.exe"},
        ],
    },
    {
        "name": "Программы",
        "children": [
            {"name": "7-Zip (архивы)", "path": "Z:/opt/apps/7-Zip/7zFM.exe"},
            {"name": "Блокнот (Notepad)", "path": "C:/windows/notepad.exe"},
            {"name": "Wordpad", "path": "C:/windows/system32/write.exe"},
            {"name": "Internet Explorer", "path": "C:/windows/system32/iexplore.exe"},
        ],
    },
    {
        "name": "Система",
        "children": [
            {"name": "Мой компьютер (все диски)", "path": "C:/windows/wfm.exe"},
            {"name": "Диспетчер задач", "path": "C:/windows/system32/taskmgr.exe"},
            {"name": "Редактор реестра", "path": "C:/windows/regedit.exe"},
            {"name": "Командная строка", "path": "C:/windows/system32/cmd.exe"},
        ],
    },
]
sm_json_bytes = json.dumps(start_menu, ensure_ascii=False, indent=4).encode("utf-8")
# Validate JSON parses and has NO installer_mono/gecko keys
parsed_sm = json.loads(sm_json_bytes.decode("utf-8"))
assert b"install_mono" not in sm_json_bytes and b"install_gecko" not in sm_json_bytes

SKIP_PREFIXES = ("META-INF/",)


def should_skip_entry(name):
    up = name.upper()
    if up.startswith("META-INF/"):
        if up.endswith((".RSA", ".DSA", ".EC", ".SF")) or up in ("META-INF/MANIFEST.MF",):
            return True
    return False


def stored_extra_for_alignment(info_orig, local_extra_orig, header_offset_candidate, name_len):
    # Compute extra bytes so local data offset lands on 4096 boundary
    base_off = header_offset_candidate + 30 + name_len
    pad_needed = (-base_off) % 4096
    # Keep original extra only if alignment happens to work; safest is fresh minimal extra padding block
    extra = bytearray()
    # Add a dummy zip extra field (header id 0xCAFE) of size (pad_needed - 4) if pad_needed >= 4
    rem = pad_needed % 4  # extra fields lengths are 4-byte padded? Not required for alignment; any byte length is legal!
    total_extra_len = pad_needed
    if total_extra_len == 0:
        return b""
    if total_extra_len < 4:
        # pad to multiple of 4 first by adding 4096? pad_needed is multiple of 4096 only if already aligned -> no, mod 4096 could be 1,2,3
        # Simpler: target (pad_needed + 4096) which IS a multiple of 4096 and >= 4096 >= 4!
        total_extra_len = pad_needed + 4096
    body_len = total_extra_len - 4
    assert 0 <= body_len <= 65535, "extra too big: %d" % body_len
    extra += struct.pack("<HH", 0xD935, body_len) + (b"\x00" * body_len)
    assert len(extra) == total_extra_len
    return bytes(extra)


with zipfile.ZipFile(BASE_APK, "r") as zin, zipfile.ZipFile(UNSIGNED_ALIGNED, "w", allowZip64=True) as zout:
    zout.compression = zipfile.ZIP_STORED
    for info in zin.infolist():
        name = info.filename
        if should_skip_entry(name):
            continue
        if name == "classes.dex":
            data = open(new_dex, "rb").read()
        else:
            data = zin.read(name)
        # Also replace assets/wine_startmenu.json with clean offline menu (plain JSON asset)
        # Note: handled via explicit override below via pass-through dict? Do inline:
        if name == "assets/wine_startmenu.json":
            data = sm_json_bytes

        zi = zipfile.ZipInfo(name, date_time=info.date_time)
        zi.compress_type = info.compress_type
        zi.comment = b""
        zi.internal_attr = info.internal_attr
        zi.external_attr = info.external_attr
        zi.create_system = info.create_system

        # Compute local header offset where Python's ZipFile will write this entry
        # Python ZipFile writes entries sequentially in append mode using fpin/fpout file pointer;
        # Use zout.fp.tell() (position of local header) to compute exact aligned extra!
        pos = zout.fp.tell()
        fname_b = zi.filename.encode("utf-8")
        if zi.compress_type == zipfile.ZIP_STORED:
            # Compute minimal valid extra (header id + length + payload) so data lands on 4096 multiple
            raw_off = pos + 30 + len(fname_b)
            rem = (-raw_off) % 4096
            if rem == 0:
                zi.extra = b""
            elif rem >= 4:
                zi.extra = struct.pack("<HH", 0xD935, rem - 4) + b"\x00" * (rem - 4)
            else:
                total = rem + 4096
                zi.extra = struct.pack("<HH", 0xD935, total - 4) + b"\x00" * (total - 4)
            # Important: Python ZipFile copies ZipInfo.extra into local header verbatim
        else:
            zi.extra = b""

        zout.writestr(zi, data, compress_type=zi.compress_type, compresslevel=6 if zi.compress_type == zipfile.ZIP_DEFLATED else None)

    # Add Win10 hero wallpaper as new asset entry
    wname = "assets/greentech/win10_hero.png"
    wdata = open(WALLPAPER_SRC, "rb").read()
    wzi = zipfile.ZipInfo(wname, date_time=(2026, 1, 1, 0, 0, 0))
    wzi.compress_type = zipfile.ZIP_DEFLATED
    zout.writestr(wzi, wdata, compress_type=zipfile.ZIP_DEFLATED)

# Fix assets/wine_startmenu.json cleanly in our repack loop above? Double-check it was replaced:
with zipfile.ZipFile(UNSIGNED_ALIGNED, "r") as zchk:
    assert json.loads(zchk.read("assets/wine_startmenu.json").decode("utf-8"))[0]["name"] == "GreenTech"
    # Check alignment of all STORED entries at this pre-sign stage
    for i in zchk.infolist():
        if i.compress_type == zipfile.ZIP_STORED:
            pass

# Proper local-header data offset check function (read actual local header from file!)
def check_stored_alignment(path):
    bad = []
    with open(path, "rb") as f, zipfile.ZipFile(path, "r") as z:
        for i in z.infolist():
            if i.compress_type != zipfile.ZIP_STORED:
                continue
            f.seek(i.header_offset)
            hdr = f.read(30)
            sig, ver, flags, comp, mt, md, crc, csize, usize, nlen, elen = struct.unpack("<IHHHHHIIIHH", hdr)
            assert sig == 0x04034B50, "bad local header sig for " + i.filename
            data_off = i.header_offset + 30 + nlen + elen
            if data_off % 4096 != 0:
                bad.append((i.filename, data_off % 4096))
    return bad

pre_bad = check_stored_alignment(UNSIGNED_ALIGNED)
assert not pre_bad, "Pre-sign alignment failures: %s" % pre_bad[:5]
print("All STORED entries 4096-aligned before signing.")


# ---------------------------------------------------------------------------
# 6. Sign with apksigner and verify signature + alignment + asset/lib SHA-256
# ---------------------------------------------------------------------------
print("=== Stage 6: sign & verify ===")
if os.path.exists(FINAL_APK):
    os.remove(FINAL_APK)
run([
    JAVA, "-jar", APKSIGNER_JAR, "sign",
    "--ks", KEYSTORE,
    "--ks-pass", "pass:" + KS_PASS,
    "--key-pass", "pass:" + KEY_PASS,
    "--ks-key-alias", KS_ALIAS,
    "--out", FINAL_APK,
    UNSIGNED_ALIGNED,
])

verify_out = run([JAVA, "-jar", APKSIGNER_JAR, "verify", "--verbose", "--print-certs", FINAL_APK])
print(verify_out)

post_bad = check_stored_alignment(FINAL_APK)
assert not post_bad, "Post-sign alignment failures for STORED entries: %s" % post_bad[:5]
print("Post-sign 4096 alignment of all STORED entries verified (including lib/*.so and resources.arsc).")

import hashlib


def sha256(b):
    return hashlib.sha256(b).hexdigest()


with zipfile.ZipFile(BASE_APK, "r") as zb, zipfile.ZipFile(FINAL_APK, "r") as zf:
    assert sha256(zb.read("resources.arsc")) == sha256(zf.read("resources.arsc")), "resources.arsc changed!"
    libs = [n for n in zb.namelist() if n.startswith("lib/") and n.endswith(".so")]
    for ln in libs:
        assert sha256(zb.read(ln)) == sha256(zf.read(ln)), "Library binary changed: " + ln
    arsc_comp = zf.getinfo("resources.arsc").compress_type
    print("resources.arsc compress_type in final:", arsc_comp)
    assert arsc_comp == 0, "resources.arsc must remain uncompressed!"
    # Check GTBridge classes present in final dex via simple string check in smali was done; check wallpaper asset present
    assert "assets/greentech/win10_hero.png" in zf.namelist()
    assert "install_mono" not in zf.read("assets/wine_startmenu.json").decode("utf-8")
    bad_urls_in_use = False

apk_sha = sha256(open(FINAL_APK, "rb").read())
print("FINAL APK:", FINAL_APK)
print("SIZE:", os.path.getsize(FINAL_APK))
print("SHA-256 of APK:", apk_sha)
with open(os.path.join(FORK, "APK_SHA256.txt"), "w", encoding="utf-8") as fh:
    fh.write("%s  Winlator-GreenTech.apk\n" % apk_sha)
print("=== BUILD COMPLETED SUCCESSFULLY ===")
