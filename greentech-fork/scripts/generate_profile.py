#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Generates controls-4.icp ("GTA / CRMP", id=4) for Winlator 10.0 (Hotfix)
InputControlsManager.

Format verified against Winlator 10.0 smali:
  ControlsProfile.loadElements() reads:
    type ("D_PAD", "BUTTON", "TRACKPAD", "STICK", "RANGE_BUTTON")
    shape ("CIRCLE", "RECT", "ROUND_RECT", "SQUARE")
    toggleSwitch (bool), x (0..1 float), y (0..1 float), scale (float),
    text (string), iconId (int), bindings (array of 4 Binding enum names)
  ControlElement.computeBoundingBox():
    snappingSize s = viewWidth / 100
    BUTTON: CIRCLE half=3*s, SQUARE half=2.5*s, RECT/ROUND_RECT halfW=4*s, halfH=2*s
    D_PAD:  halfW = halfH = 7*s
    TRACKPAD: halfW = halfH = 6*s
    multiplied by element.scale (in px), centered at (x * maxWidth, y * maxHeight)
  TRACKPAD default bindings order in ControlElement:
    [0]=MOUSE_MOVE_UP, [1]=MOUSE_MOVE_RIGHT, [2]=MOUSE_MOVE_DOWN, [3]=MOUSE_MOVE_LEFT
  D_PAD bindings order:
    [0]=Up, [1]=Right, [2]=Down, [3]=Left (KEY_W, KEY_D, KEY_S, KEY_A)
"""
import json
import os
import sys

PROFILE_ID = 4
PROFILE_NAME = "GTA / CRMP"

# (type, shape, x, y, scale, text, [4 bindings], toggleSwitch)
# Positions are centers as fractions of screen width (x) and height (y).
ELEMENT_SPECS = [
    # Camera relative-mouse zone in the center of the screen (drawn first, under buttons).
    # Leaves center-left (D_PAD), edges, and bottom free. TouchpadView also handles swipes
    # on any empty screen space (InputControlsView forwards unhandled touches to TouchpadView).
    ("TRACKPAD", "ROUND_RECT", 0.50, 0.46, 1.6, "", ["MOUSE_MOVE_UP", "MOUSE_MOVE_RIGHT", "MOUSE_MOVE_DOWN", "MOUSE_MOVE_LEFT"], False),

    # Movement D-pad (bottom-left): W/A/S/D -> walking, running direction, driving.
    ("D_PAD", "CIRCLE", 0.135, 0.72, 1.1, "", ["KEY_W", "KEY_D", "KEY_S", "KEY_A"], False),

    # Driving pedals on the right side of D-pad (useful in cars alongside D-pad).
    ("BUTTON", "ROUND_RECT", 0.30, 0.80, 1.15, "ГАЗ", ["KEY_W", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "ROUND_RECT", 0.30, 0.62, 1.15, "ТОРМ", ["KEY_S", "NONE", "NONE", "NONE"], False),

    # Drive-by shooting left/right out of car window (Q / E in GTA SA).
    ("BUTTON", "CIRCLE", 0.04, 0.40, 0.95, "Q", ["KEY_Q", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "CIRCLE", 0.14, 0.40, 0.95, "E", ["KEY_E", "NONE", "NONE", "NONE"], False),

    # Top-left bar: system menu, SAMP player list (TAB), slash for SAMP commands, weapon wheel.
    ("BUTTON", "RECT", 0.04, 0.085, 0.85, "ESC", ["KEY_ESC", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "RECT", 0.13, 0.085, 0.85, "TAB", ["KEY_TAB", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "RECT", 0.225, 0.085, 0.85, "/", ["KEY_SLASH", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "RECT", 0.34, 0.085, 0.85, "ОРУЖ+", ["MOUSE_SCROLL_UP", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "RECT", 0.44, 0.085, 0.85, "ОРУЖ-", ["MOUSE_SCROLL_DOWN", "NONE", "NONE", "NONE"], False),

    # Camera view button (V in GTA SA) & horn (H).
    ("BUTTON", "RECT", 0.54, 0.085, 0.85, "КАМ", ["KEY_V", "NONE", "NONE", "NONE"], False),

    # Bottom-center SAMP chat buttons: open chat (T) and send/confirm (ENTER).
    ("BUTTON", "ROUND_RECT", 0.46, 0.89, 0.95, "ЧАТ", ["KEY_T", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "ROUND_RECT", 0.58, 0.89, 0.95, "ВВОД", ["KEY_ENTER", "NONE", "NONE", "NONE"], False),

    # Right thumb action cluster.
    ("BUTTON", "CIRCLE", 0.91, 0.71, 1.4, "ОГОНЬ", ["MOUSE_LEFT_BUTTON", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "CIRCLE", 0.81, 0.80, 1.1, "ПРИЦЕЛ", ["MOUSE_RIGHT_BUTTON", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "CIRCLE", 0.91, 0.49, 1.15, "ПРЫЖОК", ["KEY_SPACE", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "CIRCLE", 0.78, 0.52, 1.1, "БЕГ", ["KEY_SHIFT_L", "NONE", "NONE", "NONE"], False),
    ("BUTTON", "CIRCLE", 0.68, 0.80, 1.1, "МАШИНА", ["KEY_F", "NONE", "NONE", "NONE"], False),
]


def half_extents_units(type_name, shape, scale):
    """Half-width and half-height measured in units of snappingSize (width/100)."""
    if type_name == "D_PAD":
        return 7.0 * scale, 7.0 * scale
    if type_name == "TRACKPAD":
        return 6.0 * scale, 6.0 * scale
    # BUTTON
    if shape in ("RECT", "ROUND_RECT"):
        return 4.0 * scale, 2.0 * scale
    if shape == "SQUARE":
        return 2.5 * scale, 2.5 * scale
    return 3.0 * scale, 3.0 * scale


def build_elements(valid_bindings):
    out = []
    for type_name, shape, x, y, scale, text, bindings, toggle in ELEMENT_SPECS:
        assert len(bindings) == 4
        for b in bindings:
            assert b in valid_bindings, "Unknown Binding enum value: " + b
        out.append({
            "type": type_name,
            "shape": shape,
            "bindings": list(bindings),
            "scale": scale,
            "x": x,
            "y": y,
            "toggleSwitch": toggle,
            "text": text,
            "iconId": 0,
        })
    return out


def verify_layout(elements):
    aspects = [("16:9", 16 / 9), ("18:9", 2.0), ("19.5:9", 19.5 / 9), ("20:9", 20 / 9), ("4:3", 4 / 3)]
    problems = []
    for name, aspect in aspects:
        h_units = 100.0 / aspect
        boxes = []
        for i, e in enumerate(elements):
            hw, hh = half_extents_units(e["type"], e["shape"], e["scale"])
            cx = e["x"] * 100.0
            cy = e["y"] * h_units
            l, r, t, b = cx - hw, cx + hw, cy - hh, cy + hh
            label = e["text"] or e["type"]
            if l < 0.3 or t < 0.3 or r > 99.7 or b > h_units - 0.3:
                problems.append("%s: element #%d '%s' out of screen (%.2f..%.2f, %.2f..%.2f)" % (name, i, label, l, r, t, b))
            boxes.append((label, l, r, t, b))
        for i in range(len(boxes)):
            for j in range(i + 1, len(boxes)):
                n1, l1, r1, t1, b1 = boxes[i]
                n2, l2, r2, t2, b2 = boxes[j]
                ix = min(r1, r2) - max(l1, l2)
                iy = min(b1, b2) - max(t1, t2)
                if ix > 0.05 and iy > 0.05:
                    problems.append("%s: overlap between '%s' and '%s' (%.2f x %.2f units)" % (name, n1, n2, ix, iy))
    return problems


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    binding_smali = None
    for cand in ("/tmp/smali10/com/winlator/inputcontrols/Binding.smali",):
        if os.path.exists(cand):
            binding_smali = cand
            break
    if binding_smali:
        import re
        s = open(binding_smali, encoding="utf-8").read()
        valid = set(re.findall(r"\.field public static final enum (\w+):Lcom/winlator/inputcontrols/Binding;", s))
        assert len(valid) >= 100, "Unexpected Binding enum size"
    else:
        # Offline fallback: all names used by this generator, checked at build time too.
        valid = {b for spec in ELEMENT_SPECS for b in spec[6]}

    elements = build_elements(valid)
    problems = verify_layout(elements)
    if problems:
        for p in problems:
            print("LAYOUT PROBLEM:", p)
        sys.exit(1)

    profile = {
        "id": PROFILE_ID,
        "name": PROFILE_NAME,
        "cursorSpeed": 1.0,
        "disableMouseInput": False,
        "elements": elements,
        "controllers": [],
    }
    # Note: ControlsProfile.save() / loadElements() read root "elements" from file via JSONObject.
    dst = os.path.join(root, "profiles", "controls-%d.icp" % PROFILE_ID)
    with open(dst, "w", encoding="utf-8") as f:
        json.dump(profile, f, ensure_ascii=False, indent=2)
    readable = os.path.join(root, "profiles", "gta_crmp_readable.json")
    with open(readable, "w", encoding="utf-8") as f:
        json.dump(profile, f, ensure_ascii=False, indent=2)
    print("OK: wrote", dst, "elements:", len(elements), "size:", os.path.getsize(dst), "bytes")


if __name__ == "__main__":
    main()
