#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Lossless binary patcher for Android resources.arsc and binary AndroidManifest.xml
(Winlator 10.0 Hotfix), WITHOUT running aapt2/apktool.

Why not aapt2/apktool? Recompiling resources would change 0x7f... resource IDs and
break hardcoded references inside classes.dex. Here we ONLY rewrite the string pool
entries in place (same stringCount, same order -> all indices referenced by layouts,
menus, manifest attributes and style chunks stay identical) and change ONLY the
package name string in the manifest and package header (applicationId) while keeping
Java class names (com.winlator.*) untouched.

Also translates the Winlator UI strings to Russian across ALL locales (so the shell
is Russian even if the phone system language is English, etc.) without changing a
single string pool index position.
"""
import json
import os
import struct
import sys


def u16(b, o):
    return struct.unpack_from("<H", b, o)[0]


def u32(b, o):
    return struct.unpack_from("<I", b, o)[0]


def w16(b, o, v):
    struct.pack_into("<H", b, o, v)


def w32(b, o, v):
    struct.pack_into("<I", b, o, v)


def align4(n):
    return (n + 3) & ~3


def dec_u8len(b, pos):
    x = b[pos]
    if x & 0x80:
        return ((x & 0x7F) << 8) | b[pos + 1], 2
    return x, 1


def enc_u8len(n):
    if n < 0x80:
        return bytes([n])
    return bytes([0x80 | ((n >> 8) & 0x7F), n & 0xFF])


def dec_u16len(b, pos):
    x = u16(b, pos)
    if x & 0x8000:
        return ((x & 0x7FFF) << 16) | u16(b, pos + 2), 4
    return x, 2


def enc_u16len(n):
    if n < 0x8000:
        return struct.pack("<H", n)
    return struct.pack("<HH", 0x8000 | ((n >> 16) & 0x7FFF), n & 0xFFFF)


def read_pool(b, start):
    assert u16(b, start) == 1, "Expected RES_STRING_POOL_TYPE at 0x%x, got 0x%x" % (start, u16(b, start))
    hsize = u16(b, start + 2)
    size = u32(b, start + 4)
    sc = u32(b, start + 8)
    stc = u32(b, start + 12)
    flags = u32(b, start + 16)
    sstart = u32(b, start + 20)
    styles_start = u32(b, start + 24)
    is_utf8 = bool(flags & 0x100)
    strings = []
    for i in range(sc):
        rel = u32(b, start + hsize + 4 * i)
        p = start + sstart + rel
        if is_utf8:
            _, n1 = dec_u8len(b, p)
            blen, n2 = dec_u8len(b, p + n1)
            raw = bytes(b[p + n1 + n2:p + n1 + n2 + blen])
            strings.append(raw.decode("utf-8"))
        else:
            l16, ln = dec_u16len(b, p)
            raw = bytes(b[p + ln:p + ln + l16 * 2])
            strings.append(raw.decode("utf-16le"))
    return {
        "start": start, "hsize": hsize, "size": size, "sc": sc, "stc": stc,
        "flags": flags, "sstart": sstart, "styles_start": styles_start,
        "is_utf8": is_utf8, "strings": strings, "end": start + size,
    }


def rebuild_pool(pool_chunk_bytes):
    """Re-encode all pool strings from a dict/list of modified strings list (same count/order)."""
    b = bytes(pool_chunk_bytes)
    info = read_pool(b, 0)
    return encode_pool(info, info["strings"])


def encode_pool(info, strings):
    assert len(strings) == info["sc"], "String count must remain constant"
    b = info["_raw"]
    hs = info["hsize"]
    sc = info["sc"]
    stc = info["stc"]
    old_ss = info["sstart"]
    # Preserve styles offset array and any padding between offsets and string data.
    mid_region = b[hs + 4 * sc:old_ss]
    assert (old_ss - (hs + 4 * sc)) % 4 == 0 and old_ss >= hs + 4 * sc

    # Preserve style items blob if present (stored after strings at stylesStart).
    tail_styles = b""
    if stc > 0:
        assert info["styles_start"] > old_ss, "Unexpected stylesStart"
        old_end = u32(b, 4)
        tail_styles = b[info["styles_start"]:old_end]

    offsets = []
    blob = bytearray()
    for s in strings:
        offsets.append(len(blob))
        if info["is_utf8"]:
            b8 = s.encode("utf-8")
            u16len = len(s.encode("utf-16-le")) // 2
            blob += enc_u8len(u16len) + enc_u8len(len(b8)) + b8 + b"\x00"
        else:
            b16 = s.encode("utf-16-le")
            u16len = len(b16) // 2
            blob += enc_u16len(u16len) + b16 + b"\x00\x00"

    new_ss = align4(hs + 4 * sc + len(mid_region))
    mid_block = bytearray(mid_region) + bytearray(new_ss - (hs + 4 * sc) - len(mid_region))
    while len(blob) % 4 != 0:
        blob.append(0)
    new_styles_start = (new_ss + len(blob)) if tail_styles else 0
    payload_tail = b""
    if tail_styles:
        payload_tail = tail_styles + b"\x00" * (align4(new_styles_start + len(tail_styles)) - (new_styles_start + len(tail_styles)))
    else:
        payload_tail = b""

    out = bytearray(b[:hs]) + bytearray(4 * sc) + mid_block + blob + payload_tail
    assert len(out) % 4 == 0
    for i, off in enumerate(offsets):
        w32(out, hs + 4 * i, off)
    w32(out, 4, len(out))
    w32(out, 20, new_ss)
    w32(out, 24, new_styles_start)
    return bytes(out)


def read_pool_with_raw(b, start):
    info = read_pool(b, start)
    info["_raw"] = bytes(b[start:info["end"]])
    return info


def patch_arsc(in_path, out_path, trans, new_pkg_name="com.greentech.winlator"):
    data = bytearray(open(in_path, "rb").read())
    assert u16(data, 0) == 2, "Expected RES_TABLE_TYPE (0x0002) file"
    file_size = u32(data, 4)
    assert file_size == len(data), "ARSC size mismatch"

    gpool_info = read_pool_with_raw(data, 12)
    strings = list(gpool_info["strings"])
    pos = 12 + gpool_info["size"]
    pkgs = []
    while pos < len(data):
        ct = u16(data, pos)
        csz = u32(data, pos + 4)
        assert csz > 0
        if ct == 0x200:
            pkgs.append(pos)
        pos += csz
    assert len(pkgs) == 1, "Expected 1 package chunk"
    po = pkgs[0]
    phs = u16(data, po + 2)
    psz = u32(data, po + 4)
    assert phs >= 268, "Unexpected package header size"

    pools = []
    off = po + phs
    endp = po + psz
    while off < endp:
        ct, chs, csz = u16(data, off), u16(data, off + 2), u32(data, off + 4)
        assert csz > 0
        if ct == 1:
            pools.append(read_pool(data, off)["strings"])
        off += csz
    type_strings = pools[0]
    key_strings = pools[1]
    string_type_id = type_strings.index("string") + 1  # 1-based type id

    # Build kname -> set of global pool indices across all locales
    kname_gidxs = {}
    off = po + phs
    string_chunks = 0
    while off < endp:
        ct, chs, csz = u16(data, off), u16(data, off + 2), u32(data, off + 4)
        if ct == 0x201 and data[off + 8] == string_type_id:
            assert data[off + 9] == 0, "Sparse/OFFSET16 string type flags not expected"
            ec = u32(data, off + 12)
            es = u32(data, off + 16)
            string_chunks += 1
            for e in range(ec):
                eoff = u32(data, off + chs + e * 4)
                if eoff == 0xFFFFFFFF:
                    continue
                eo = off + es + eoff
                esz, eflags, key_idx = u16(data, eo), u16(data, eo + 2), u32(data, eo + 4)
                kname = key_strings[key_idx]
                if not (eflags & 0x1):
                    vo = eo + esz
                    if data[vo + 3] == 3:  # TYPE_STRING
                        gidx = u32(data, vo + 4)
                        kname_gidxs.setdefault(kname, set()).add(gidx)
        off += csz

    missing = [k for k in trans.keys() if k not in kname_gidxs]
    assert not missing, "Strings not found in ARSC: %s" % missing

    gidx_map = {}
    for kname, ru_text in trans.items():
        for gidx in kname_gidxs[kname]:
            if gidx in gidx_map:
                assert gidx_map[gidx] == ru_text, "Conflicting shared pool index %d" % gidx
            gidx_map[gidx] = ru_text

    changed = 0
    for gidx, txt in sorted(gidx_map.items()):
        if strings[gidx] != txt:
            strings[gidx] = txt
            changed += 1

    # Important: styles indices refer to string pool indices too, so pool index positions
    # are preserved -> all style indices remain valid!
    new_gpool = encode_pool(gpool_info, strings)

    data[po + 12:po + 268] = b"\x00" * 256
    pkg_utf16 = new_pkg_name.encode("utf-16le")
    assert len(pkg_utf16) <= 256 - 2
    data[po + 12:po + 12 + len(pkg_utf16)] = pkg_utf16

    new_data = bytearray(data[:12]) + bytearray(new_gpool) + bytearray(data[12 + gpool_info["size"]:])
    # Position of package chunk moved; write package name into new_data too
    new_po = po + (len(new_gpool) - gpool_info["size"])
    assert u16(new_data, new_po) == 0x200
    new_data[new_po + 12:new_po + 268] = b"\x00" * 256
    new_data[new_po + 12:new_po + 12 + len(pkg_utf16)] = pkg_utf16

    w32(new_data, 4, len(new_data))
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    open(out_path, "wb").write(new_data)

    # Self-verify by parsing written file again
    vd = open(out_path, "rb").read()
    vpool = read_pool(vd, 12)["strings"]
    assert len(vpool) == gpool_info["sc"], "stringCount changed!"
    assert strings == vpool
    print("ARSC patched OK: %d strings translated (pool count unchanged: %d, %d string-type chunks), pkg='%s', size %d -> %d" % (
        len(gidx_map), gpool_info["sc"], string_chunks, new_pkg_name, len(data), len(new_data)), flush=True)


def patch_manifest_axml(in_path, out_path, old_pkg="com.winlator", new_pkg="com.greentech.winlator", new_vername="10.0 GreenTech"):
    data = bytearray(open(in_path, "rb").read())
    assert u16(data, 0) == 3, "Expected RES_XML_TYPE (0x0003) binary manifest"
    assert u16(data, 8) == 1, "First AXML chunk must be string pool"
    pool_info = read_pool_with_raw(data, 8)
    old_strings = pool_info["strings"]
    new_strings = list(old_strings)

    pkg_hits = sum(1 for s in new_strings if s == old_pkg)
    assert pkg_hits >= 1, "Exact package string %r not found in manifest pool" % old_pkg

    # Replace exact package name only (never class names like com.winlator.MainActivity)
    replaced_pkg = 0
    for i, s in enumerate(new_strings):
        if s == old_pkg:
            new_strings[i] = new_pkg
            replaced_pkg += 1

    replaced_ver = 0
    for i, s in enumerate(new_strings):
        if s == "10.0 (Hotfix)" or s == "10.0 Hotfix":
            new_strings[i] = new_vername
            replaced_ver += 1

    # Verify class names and appComponentFactory references untouched
    for old_s, new_s in zip(old_strings, new_strings):
        if old_s != new_s:
            assert old_s in (old_pkg, "10.0 (Hotfix)", "10.0 Hotfix"), "Unexpected manifest change: %r -> %r" % (old_s, new_s)
        elif old_s.startswith("com.winlator."):
            assert new_s == old_s

    new_pool = encode_pool(pool_info, new_strings)
    old_pool_end = pool_info["end"]
    tail = bytes(data[old_pool_end:])  # all XML nodes and attribute string indices stay identical!
    out = bytearray(data[:8]) + bytearray(new_pool) + bytearray(tail)
    w32(out, 4, len(out))
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    open(out_path, "wb").write(out)
    print("Manifest patched OK: package->%s (%d strings), versionName strings->%r (%d), size %d -> %d" % (
        new_pkg, replaced_pkg, new_vername, replaced_ver, len(data), len(out)), flush=True)


def main():
    src_dir = sys.argv[1] if len(sys.argv) > 1 else "/tmp/w10git/app/src/main"
    out_dir = sys.argv[2] if len(sys.argv) > 2 else "/tmp/gt-patched-bin"
    here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    trans = json.load(open(os.path.join(here, "translations", "ru_strings.json"), encoding="utf-8"))
    os.makedirs(out_dir, exist_ok=True)
    patch_arsc(os.path.join(src_dir, "resources.arsc"), os.path.join(out_dir, "resources.arsc"), trans)
    patch_manifest_axml(os.path.join(src_dir, "AndroidManifest.xml"), os.path.join(out_dir, "AndroidManifest.xml"))


if __name__ == "__main__":
    main()
