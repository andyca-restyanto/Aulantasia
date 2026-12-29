"""Menjaga benda di scene hasil skrip supaya tidak saling menembus.

Ukuran tapaknya di `prop_footprints.json`, ditulis `tools/audit_prop_overlap.gd -- --footprints`. `clear()` dipakai
dungeon: lampu dinding digeser menjauhi benda dan pintu, lalu batu kecil (`Pebble*`) yang menimpa sesuatu dibuang.
`overlaps()` dipakai saat menata hiasan kota. Hasil akhirnya diperiksa `tools/audit_prop_overlap.gd`.
"""
import json
import math
import re
from pathlib import Path

FOOTPRINTS = json.loads(Path(__file__).with_name("prop_footprints.json").read_text(encoding="utf-8"))
PROPS = "res://scenes/world/props/"
# Yang bukan prop: pintu beserta tempat berdiri di depannya, dan peti.
OTHERS = {"DoorPortal3D": [-0.7, 0.7, -0.3, 1.1], "RandomLootChest": [-0.4, 0.4, -0.35, 0.35]}
LAMP = re.compile(r"(CornerLight|Light|Torch|Lamp)\d+$")
LAMP_SHIFTS = [side * step * 0.3 for step in range(1, 11) for side in (1, -1)]
LAMP_MARGIN = 0.2


def place(name, x, z, yaw=0.0, scale=1.0):
    """Empat sudut tapak prop `name`, atau `None` bila bendanya datar atau tidak dikenal."""
    angle = math.radians(yaw)
    c, k = math.cos(angle) * scale, math.sin(angle) * scale
    return corners(name, (c, k, -k, c), x, z)


def corners(name, basis, x, z):
    box = FOOTPRINTS.get(name) or OTHERS.get(name)
    if not box:
        return None
    xx, xz, zx, zz = basis
    return [(xx * px + xz * pz + x, zx * px + zz * pz + z)
            for px, pz in ((box[0], box[2]), (box[1], box[2]), (box[1], box[3]), (box[0], box[3]))]


def overlaps(a, b, margin=0.0):
    """Dua persegi miring bertumpuk, atau berjarak kurang dari `margin`."""
    if not a or not b:
        return False
    for shape in (a, b):
        for (ax, az), (bx, bz) in zip(shape, shape[1:] + shape[:1]):
            length = math.hypot(bx - ax, bz - az) or 1.0
            nx, nz = (bz - az) / length, (ax - bx) / length
            first, second = ([px * nx + pz * nz for px, pz in points] for points in (a, b))
            if min(first) >= max(second) + margin or min(second) >= max(first) + margin:
                return False
    return True


def clear(scene):
    """Merapikan lampu dan batu kecil satu layar dungeon (`Scene` ber-`frame`)."""
    from dungeon_bends import Node, movable
    files = {key: path.rsplit("/", 1)[-1][:-5] for path, key in scene.ext_ids.items() if path.endswith(".tscn")}
    nodes = [Node(text) for text in scene.nodes]
    things = [n for n in movable(nodes) if n.instance and files.get(n.instance[1], "") in {**FOOTPRINTS, **OTHERS}]

    def shape(n, dx=0.0):
        m = n.matrix
        return corners(files[n.instance[1]], (m[0], m[2], m[6], m[8]), m[9] + dx, m[11])

    lamps = [n for n in things if LAMP.match(n.name) and n.parent == "Props"]
    pebbles = [n for n in things if n.name.startswith("Pebble")]
    solid = [shape(n) for n in things if n not in lamps and n not in pebbles]
    # Isi benda cerita, mis. bijih di sekitar lori: letaknya dihitung dari induknya, yang tidak pernah diputar.
    parents = {n.path: n for n in nodes if n.matrix}
    for n in nodes:
        if n.instance and n.matrix and n.parent in parents and files.get(n.instance[1]) in FOOTPRINTS:
            m, base = n.matrix, parents[n.parent]
            solid.append(corners(files[n.instance[1]], (m[0], m[2], m[6], m[8]), m[9] + base.x, m[11] + base.z))
    half = scene.frame["half"]
    areas = scene.frame.get("areas") or [(-half, half, -math.inf, math.inf)]
    removed = []
    for lamp in lamps:
        if any(overlaps(shape(lamp), other) for other in solid):
            room = next((a for a in areas if a[0] <= lamp.x <= a[1] and a[2] - 0.1 <= lamp.z <= a[3]), None)
            for dx in LAMP_SHIFTS if room else ():
                if room[0] + 0.5 <= lamp.x + dx <= room[1] - 0.5 and not any(overlaps(shape(lamp, dx), other, LAMP_MARGIN) for other in solid):
                    lamp.place(round(lamp.x + dx, 2), lamp.z)
                    break
            else:
                print("LAMPU DIBUANG", scene.frame["name"], lamp.name)
                removed.append(lamp)
                continue
        solid.append(shape(lamp))
    removed += [n for n in pebbles if any(overlaps(shape(n), other) for other in solid)]
    scene.nodes = [n.text for n in nodes if n not in removed]
    return scene
