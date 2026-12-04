#!/usr/bin/env python3
"""The host tiles' icons for the Android app, from the desktop's SVGs.

Writes OUT/HostIconShapes.kt: for each icon of crates/core/src/host_icons.rs,
by id, its shapes as path data, filled or stroked, for the app to draw as an
ImageVector tinted as the desktop tints it. A system's or provider's mark is
icons/os/<id>.svg or icons/cloud/<id>.svg; a theme names its SVG (as
scripts/host_icons_xcassets.sh does for iOS).

The SVGs are simple and kept so: a 24 by 24 viewBox, paths, circles,
ellipses and rounded rects, filled, or stroked (round caps and joins, the
stroke set on the shape or on its group). Anything else stops the build rather than drawing wrong. Path data
is written again with every number apart: an arc's flags run together in
the SVGs (`a3 3 0 01-.99.05`), which not every Android parser reads.

    scripts/host_icons_android.py OUT
"""

import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "crates/app/assets"
TABLE = ROOT / "crates/core/src/host_icons.rs"
SVG = "{http://www.w3.org/2000/svg}"

# How many numbers each command takes.
ARGS = {"m": 2, "l": 2, "h": 1, "v": 1, "c": 6, "s": 4, "q": 4, "t": 2, "a": 7, "z": 0}
NUMBER = re.compile(r"[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?")


def fail(why):
    sys.exit(f"host_icons_android: {why}")


def path_data(d, where):
    """`d` again, one command and its numbers at a time, all apart."""
    out = []
    i, n = 0, len(d)
    cmd = None

    def skip():
        nonlocal i
        while i < n and (d[i].isspace() or d[i] == ","):
            i += 1

    def number():
        nonlocal i
        skip()
        m = NUMBER.match(d, i)
        if not m:
            fail(f"{where}: a number wanted at {i} of {d[:40]}…")
        i = m.end()
        return m.group(0)

    def flag():
        nonlocal i
        skip()
        if i >= n or d[i] not in "01":
            fail(f"{where}: an arc flag wanted at {i}")
        i += 1
        return d[i - 1]

    while True:
        skip()
        if i >= n:
            break
        if d[i].isalpha():
            cmd = d[i]
            if cmd.lower() not in ARGS:
                fail(f"{where}: the path command {cmd!r}")
            i += 1
            out.append(cmd)
            if cmd.lower() == "z":
                continue
        elif cmd is None or cmd.lower() == "z":
            fail(f"{where}: numbers without a command")
        else:
            # More numbers: the command again (after M, an L).
            out.append({"M": "L", "m": "l"}.get(cmd, cmd))
        if cmd.lower() == "a":
            out += [number(), number(), number(), flag(), flag(), number(), number()]
        else:
            out += [number() for _ in range(ARGS[cmd.lower()])]
    return " ".join(out)


def num(e, name):
    return float(e.get(name, "0"))


def g(x):
    return f"{x:g}"


def shape(e, where):
    """An element as path data."""
    tag = e.tag.removeprefix(SVG)
    if tag == "path":
        return path_data(e.get("d", ""), where)
    if tag in ("circle", "ellipse"):
        cx, cy = num(e, "cx"), num(e, "cy")
        rx = num(e, "r") if tag == "circle" else num(e, "rx")
        ry = num(e, "r") if tag == "circle" else num(e, "ry")
        return (f"M {g(cx - rx)} {g(cy)} A {g(rx)} {g(ry)} 0 1 0 {g(cx + rx)} {g(cy)} "
                f"A {g(rx)} {g(ry)} 0 1 0 {g(cx - rx)} {g(cy)} Z")
    if tag == "rect":
        x, y, w, h = num(e, "x"), num(e, "y"), num(e, "width"), num(e, "height")
        r = min(float(e.get("rx", e.get("ry", "0"))), w / 2, h / 2)
        if r == 0:
            return f"M {g(x)} {g(y)} H {g(x + w)} V {g(y + h)} H {g(x)} Z"
        return (f"M {g(x + r)} {g(y)} H {g(x + w - r)} A {g(r)} {g(r)} 0 0 1 {g(x + w)} {g(y + r)} "
                f"V {g(y + h - r)} A {g(r)} {g(r)} 0 0 1 {g(x + w - r)} {g(y + h)} "
                f"H {g(x + r)} A {g(r)} {g(r)} 0 0 1 {g(x)} {g(y + h - r)} "
                f"V {g(y + r)} A {g(r)} {g(r)} 0 0 1 {g(x + r)} {g(y)} Z")
    fail(f"{where}: the element <{tag}>")


SHAPE_ATTRS = {"d", "cx", "cy", "r", "rx", "ry", "x", "y", "width", "height"}
STYLE_ATTRS = {"fill", "stroke", "stroke-width", "stroke-linecap", "stroke-linejoin"}
# How a shape is stroked; with none of these, it is filled.
STROKED = {"fill": "none", "stroke": "#000", "stroke-linecap": "round", "stroke-linejoin": "round"}


def parts(svg, where):
    """(path data, stroke width; 0 when filled) of each shape, in order."""
    root = ET.parse(svg).getroot()
    if root.get("viewBox") != "0 0 24 24":
        fail(f"{where}: the viewBox {root.get('viewBox')!r}, not 0 0 24 24")
    if set(root.attrib) - {"viewBox"}:
        fail(f"{where}: <svg> attributes {sorted(set(root.attrib) - {'viewBox'})}")
    out = []

    def walk(e, style):
        for c in e:
            tag = c.tag.removeprefix(SVG)
            allowed = STYLE_ATTRS | (set() if tag == "g" else SHAPE_ATTRS)
            if set(c.attrib) - allowed:
                fail(f"{where}: <{tag}> attributes {sorted(set(c.attrib) - allowed)}")
            mine = style | {k: v for k, v in c.attrib.items() if k in STYLE_ATTRS}
            if tag == "g":
                walk(c, mine)
                continue
            if not mine:
                out.append((shape(c, where), 0.0))
            elif {k: mine.get(k) for k in STROKED} == STROKED and "stroke-width" in mine:
                out.append((shape(c, where), float(mine["stroke-width"])))
            else:
                fail(f"{where}: <{tag}> neither filled nor a round stroke: {mine}")

    walk(root, {})
    if not out:
        fail(f"{where}: nothing to draw")
    return out


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    icons = {}
    for d in ("os", "cloud"):
        for svg in sorted((ASSETS / "icons" / d).glob("*.svg")):
            icons[svg.stem] = svg
    # theme!("database", "icons/theme/database.svg")
    for id, path in re.findall(r'theme!\("([^"]*)",\s*"([^"]*)"\)', TABLE.read_text()):
        icons[id] = ASSETS / path
    lines = []
    for id, svg in icons.items():
        if not svg.is_file():
            fail(f"{svg} is not there, for the icon {id}")
        shapes = ", ".join(f'IconPart("{d}", {g(w)}f)' for d, w in parts(svg, svg.name))
        lines.append(f'    "{id}" to listOf({shapes}),')
    out = Path(sys.argv[1])
    out.mkdir(parents=True, exist_ok=True)
    (out / "HostIconShapes.kt").write_text(
        "// Made by scripts/host_icons_android.py from the desktop's SVGs: not committed.\n"
        "package com.hivepaas.shellwing.ui\n\n"
        "/** Each host icon's shapes, by id, in a 24 by 24 box. */\n"
        "internal val hostIconShapes: Map<String, List<IconPart>> = mapOf(\n"
        + "\n".join(lines)
        + "\n)\n"
    )
    print(f"{len(icons)} host icons in {out / 'HostIconShapes.kt'}")


if __name__ == "__main__":
    main()
