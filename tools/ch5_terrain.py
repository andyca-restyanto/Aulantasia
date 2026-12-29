"""Gaya visual kota: kamera, teras tinggi, tangga, latar, dan hiasan tepi. Dipakai `build_ch5_towns.py`,
`build_ch4_towns.py` (lewat `ch4_looks.py`), dan `style_old_towns.py` (kamera dan latar saja).

Teras hanya di utara: tepinya di Z `EDGE`, dan dinding penahannya menghadap kamera. Kota memintanya lewat `terraces`:
    "terraces": {"spans": [(x0, x1, tinggi)], "wall": bahan, "rail": prop pagar, "steps": bahan tangga (opsional), "street_stairs": [x]}
`None` pada x0 atau x1 berarti sampai jauh di luar batas kota. Tiap jalan tegak yang bertemu teras mendapat tangga;
`street_stairs` menambah tangga di Jalan Utara pada sisi teras itu. Semua benda, tokoh, pintu, dan pemicu di atasnya
dinaikkan `raise_nodes()`, dan titik di data JSON oleh `sync_heights()`.
"""
import json
import math
import random
import re

import build_ch4_towns as towns
import prop_spacing
from build_ch4_scenes import P, patch, prop, xf

# Kamera semua kota; hanya nilai yang berbeda dari bawaan `FieldCameraRig`.
TOWN_CAMERA = {"tilt_degrees": 19.5, "distance": 9.5, "target_offset": (0.0, 1.5, 0.0), "dof_near_margin": 1.6,
               "dof_near_transition": 2.5, "dof_far_margin": 5.0, "dof_far_transition": 9.0}
# Pohon selatan berdiri di belakang kamera, dan bangunan sedekat ini ke kamera memudar.
SOUTH_TREE_DISTANCE = 14.5
NEAR_CLEARANCE = 3.0

EDGE = -3.1
RUN = 2.1
STEPS = 8
STAIR_WIDTH = 2.4
FAR = 61.0
FAR_NORTH = -41.0
DATA = towns.ROOT / "data/json"


def add_camera(s, camera, near_clearance):
    s.node('[node name="CameraRig" parent="."]',
           **{key: f"Vector3{value}" if isinstance(value, tuple) else value for key, value in camera.items()})
    s.node('[node name="OcclusionFader" parent="."]', near_clearance=near_clearance)


def add_look(s, data):
    """Kamera, jarak pohon selatan, dan latar sebuah kota hasil `build_ch4_towns.build_town()`."""
    if "camera" in data:
        add_camera(s, data["camera"], data["near_clearance"])
    if "south_tree_distance" in data and not data.get("harbor"):
        south = next(n for n, node in enumerate(s.nodes) if node.startswith('[node name="South" type="Node3D" parent="Boundary"]'))
        s.nodes[south] = re.sub(r"tree_distance = [\d.]+", f"tree_distance = {data['south_tree_distance']}", s.nodes[south])
    if "backdrop" in data:
        backdrop(s, data)


def backdrop_of(material, trees, barns, **extra):
    """Latar bawaan kota 58 x 36,5 unit; `extra` mengganti sebagian isinya."""
    return {"slope": (-19.0, -44.0, 7.0), "width": 170.0, "rows": (-22.0, -26.0, -31.0, -37.0), "spacing": 3.6,
            "sides": (-36.0, -39.5, 34.0, 37.5), "side_depth": (-18.0, 12.0), "road": (-1.0, 6.0), "west_road": True,
            "material": material, "trees": trees, "barns": barns, **extra}


def spans_of(data):
    return [(-FAR if x0 is None else x0, FAR if x1 is None else x1, height)
            for x0, x1, height in data.get("terraces", {}).get("spans", [])]


def street_stairs(data):
    """(x tepi teras, arah turun, tinggi) tiap tangga di Jalan Utara."""
    result = []
    for x in data.get("terraces", {}).get("street_stairs", []):
        x0, _x1, height = next(span for span in spans_of(data) if x in span[:2])
        result.append((x, -1 if x == x0 else 1, height))
    return result


def level(data, x, z):
    """Tinggi tanah di titik itu, termasuk di tangga."""
    for x0, x1, height in spans_of(data):
        if x0 <= x <= x1 and z <= EDGE:
            return height
        if EDGE < z < EDGE + RUN and any(x0 < c < x1 and abs(x - c) <= STAIR_WIDTH / 2 for c in towns.CONNECTORS):
            return round(height * (EDGE + RUN - z) / RUN, 3)
    for edge, side, height in street_stairs(data):
        away = (x - edge) * side
        if 0 < away < RUN and abs(z - towns.NORTH_STREET_Z) <= STAIR_WIDTH / 2:
            return round(height * (RUN - away) / RUN, 3)
    return 0


def box(s, name, parent, material, center, size, solid=False):
    vector = "Vector3({}, {}, {})".format(*(round(value, 3) for value in size))
    mesh = s.sub("BoxMesh", f"{name}Mesh", material=material, size=vector)
    s.node(f'[node name="{name}" type="MeshInstance3D" parent="{parent}"]', transform=xf(*center), mesh=mesh)
    if solid:
        s.node(f'[node name="{name}Body" type="CollisionShape3D" parent="Ground"]', transform=xf(*center),
               shape=s.sub("BoxShape3D", f"{name}Shape", size=vector))


def stairs(s, name, material, x, z, yaw, height, width=STAIR_WIDTH):
    """Tangga yang puncaknya di (x, z) dan turun ke +Z setempat; pemain berjalan di bidang miring yang tidak terlihat."""
    parent = f"Ground/{name}"
    s.node(f'[node name="{name}" type="StaticBody3D" parent="Ground"]', transform=xf(x, 0, z, yaw))
    depth = RUN / STEPS
    for n in range(STEPS):
        top = height * (n + 1) / STEPS
        mesh = s.sub("BoxMesh", f"{name}Step{n + 1}", material=material, size=f"Vector3({width}, {top:.3f}, {depth:.3f})")
        s.node(f'[node name="Step{n + 1}" type="MeshInstance3D" parent="{parent}"]',
               transform=xf(0, round(top / 2, 3), round(RUN - (n + 0.5) * depth, 3)), mesh=mesh)
    # Bidangnya melewati ujung depan tiap undakan, jadi kaki pemain tidak pernah terbenam. Puncaknya
    # masuk sedikit ke badan teras supaya tidak ada celah.
    half, foot = width / 2 + 0.05, RUN + depth
    points = [value for side in (-half, half) for point in ((side, 0, -0.14), (side, height, -0.14), (side, height, round(depth, 3)),
                                                             (side, 0, round(foot, 3))) for value in point]
    shape = s.sub("ConvexPolygonShape3D", f"{name}Ramp", points=f"PackedVector3Array({', '.join(map(str, points))})")
    s.node(f'[node name="Ramp" type="CollisionShape3D" parent="{parent}"]', shape=shape)
    # Tembok pendek bertingkat di kedua sisi.
    for side, sx in (("Left", -1), ("Right", 1)):
        for part, z0, z1, top in (("High", 0.0, RUN / 2, height + 0.32), ("Low", RUN / 2, RUN + 0.1, height / 2 + 0.36)):
            size = f"Vector3(0.28, {top:.3f}, {z1 - z0:.3f})"
            place = xf(sx * (width / 2 + 0.16), round(top / 2, 3), round((z0 + z1) / 2, 3))
            key = f"{side}{part}"
            s.node(f'[node name="{key}" type="MeshInstance3D" parent="{parent}"]', transform=place,
                   mesh=s.sub("BoxMesh", f"{name}{key}Mesh", material=material, size=size))
            s.node(f'[node name="{key}Body" type="CollisionShape3D" parent="{parent}"]', transform=place,
                   shape=s.sub("BoxShape3D", f"{name}{key}Shape", size=size))


def rail(s, name, piece, points, height):
    values = ", ".join(f"{value:.2f}" for point in points for value in point)
    s.node(f'[node name="{name}" type="Node3D" parent="Boundary"]', transform=xf(0, height, 0),
           script=s.res("Script", "res://scripts/world/TownBoundary.gd"), points=f"PackedVector2Array({values})",
           piece=piece, piece_length=2.0, tree_rows=0)


def add_terraces(s, data):
    spans = spans_of(data)
    if not spans:
        return
    look = data["terraces"]
    wall = s.res("Material", f"res://assets/textures/{look['wall']}.tres")
    step = s.res("Material", f"res://assets/textures/{look.get('steps', look['wall'])}.tres")
    land = s.res("Material", data["land"])
    piece = s.res("PackedScene", f"{P}{look['rail']}.tscn")
    raise_nodes(s, data)
    split_boundary(s, data)
    replace_streets(s, data)
    for n, (x0, x1, height) in enumerate(spans, start=1):
        middle, width = (x0 + x1) / 2, x1 - x0
        box(s, f"Terrace{n}", "Ground", land, (middle, height / 2, (EDGE + FAR_NORTH) / 2), (width, height, EDGE - FAR_NORTH), True)
        box(s, f"TerraceWall{n}", "Ground", wall, (middle, height / 2 - 0.05, EDGE + 0.04), (width + 0.12, height - 0.06, 0.16))
        box(s, f"TerraceCap{n}", "Ground", wall, (middle, height + 0.0, EDGE + 0.02), (width + 0.24, 0.1, 0.34))
        gates = [x for x in towns.CONNECTORS if x0 < x < x1]
        for x in gates:
            stairs(s, f"Stairs{towns.CONNECTORS.index(x) + 1}", step, x, EDGE + 0.12, 0, height)
        gap = STAIR_WIDTH / 2 + 0.1
        marks = [max(x0 + 0.12, towns.WEST), *[value for x in gates for value in (x - gap, x + gap)], min(x1 - 0.12, towns.EAST)]
        for k in range(0, len(marks), 2):
            rail(s, f"Rail{n}{'ABCDE'[k // 2]}", piece, [(marks[k], EDGE - 0.12), (marks[k + 1], EDGE - 0.12)], height)
        for side, x, out in (("West", x0, -1), ("East", x1, 1)):
            if abs(x) == FAR:
                continue
            box(s, f"Side{side}{n}", "Ground", wall, (x + out * 0.04, height / 2 - 0.05, (EDGE + FAR_NORTH) / 2),
                (0.16, height - 0.06, EDGE - FAR_NORTH))
            box(s, f"Cap{side}{n}", "Ground", wall, (x + out * 0.02, height, (EDGE + FAR_NORTH) / 2), (0.34, 0.1, EDGE - FAR_NORTH - 0.4))
            inner, street = x - out * 0.12, towns.NORTH_STREET_Z
            if x in look.get("street_stairs", []):
                stairs(s, f"StreetStairs{side}{n}", step, x + out * 0.12, street, 90 * out, height)
                rail(s, f"Rail{side}{n}A", piece, [(inner, EDGE - 0.12), (inner, street + gap)], height)
                rail(s, f"Rail{side}{n}B", piece, [(inner, street - gap), (inner, towns.NORTH)], height)
            else:
                rail(s, f"Rail{side}{n}", piece, [(inner, EDGE - 0.12), (inner, towns.NORTH)], height)


def replace_streets(s, data):
    """Jalan Utara dan jalan tegak dipotong di tepi teras."""
    names = ["NorthStreet", *[f"Connector{n + 1}" for n in range(len(towns.CONNECTORS))]]
    s.nodes[:] = [node for node in s.nodes if not any(node.startswith(f'[node name="{name}" type="MeshInstance3D" parent="Ground"]') for name in names)]
    s.subs[:] = [sub for sub in s.subs if not any(f'id="Patch_{name}"' in sub for name in names)]
    street, z = data["street"], towns.NORTH_STREET_Z
    west, east = -29.0, 25.0
    cuts = sorted({west, east, *[x for span in spans_of(data) for x in span[:2] if west < x < east]})
    for n, (x0, x1) in enumerate(zip(cuts, cuts[1:]), start=1):
        for edge, side, _height in street_stairs(data):
            x0, x1 = (x0 + RUN if x0 == edge and side > 0 else x0), (x1 - RUN if x1 == edge and side < 0 else x1)
        patch(s, f"NorthStreet{n}", street, (x0 + x1) / 2, z, x1 - x0, 2.4, 0.014 + level(data, (x0 + x1) / 2, z))
    south = towns.SOUTH_STREET_Z
    for n, x in enumerate(towns.CONNECTORS, start=1):
        height = level(data, x, z)
        if height == 0:
            patch(s, f"Connector{n}", street, x, (z + south) / 2, 2.0, south - z, 0.018)
            continue
        foot = EDGE + RUN
        patch(s, f"Connector{n}", street, x, (foot + south) / 2, 2.0, south - foot, 0.018)
        patch(s, f"ConnectorTop{n}", street, x, (z + EDGE) / 2, 2.0, EDGE - z, 0.018 + height)


def split_boundary(s, data):
    """Pagar tepi kota ikut naik di atas teras."""
    result = []
    for node in s.nodes:
        found = re.match(r'\[node name="(\w+)" type="Node3D" parent="Boundary"\]', node)
        numbers = re.search(r"points = PackedVector2Array\(([^)]*)\)", node)
        if not found or not numbers:
            result.append(node)
            continue
        ax, az, bx, bz = (float(value) for value in numbers[1].split(","))
        marks = [0.0, 1.0]
        if az != bz and min(az, bz) < EDGE < max(az, bz):
            marks.append((EDGE - az) / (bz - az))
        if ax != bx and az < EDGE:
            marks += [(x - ax) / (bx - ax) for span in spans_of(data) for x in span[:2] if min(ax, bx) < x < max(ax, bx)]
        marks.sort()
        for k, (start, end) in enumerate(zip(marks, marks[1:])):
            p, q = [(ax + (bx - ax) * t, az + (bz - az) * t) for t in (start, end)]
            height = level(data, min(max((p[0] + q[0]) / 2, -40), 40), (p[1] + q[1]) / 2)
            part = node.replace(numbers[0], f"points = PackedVector2Array({p[0]:.2f}, {p[1]:.2f}, {q[0]:.2f}, {q[1]:.2f})")
            if k:
                part = part.replace(f'name="{found[1]}"', f'name="{found[1]}{k + 1}"', 1)
            if height:
                part += f"\ntransform = {xf(0, height, 0)}"
            result.append(part)
    s.nodes[:] = result


def raise_nodes(s, data):
    """Menaikkan semua yang berdiri di atas teras; anak dari benda yang sudah diletakkan ikut induknya."""
    placed = {}
    for index, node in enumerate(s.nodes):
        header = node.split("\n", 1)[0]
        name = re.search(r'name="([^"]+)"', header)[1]
        parent = (re.search(r'parent="([^"]+)"', header) or [None, ""])[1]
        path = name if parent in ("", ".") else f"{parent}/{name}"
        root = path.split("/")[0]
        found = re.search(r"transform = Transform3D\(([^)]*)\)", node)
        values = [float(value) for value in found[1].split(",")] if found else [0.0] * 12
        moved = any(values[9:])
        placed[path] = moved or placed.get(parent, False)
        if root not in ("Props", "Actors", "Story") or not moved or placed.get(parent, False):
            continue
        height = level(data, values[9], values[11])
        if height:
            parts = found[1].split(",")
            parts[10] = f" {values[10] + height:.3f}"
            s.nodes[index] = node.replace(found[1], ",".join(parts), 1)


def pitched(x, y, z, pitch):
    c, k = math.cos(math.radians(pitch)), math.sin(math.radians(pitch))
    return f"Transform3D(1, 0, 0, 0, {c:.4f}, {-k:.4f}, 0, {k:.4f}, {c:.4f}, {x:.3f}, {y:.3f}, {z:.3f})"


def backdrop(s, town):
    """Lereng di utara kota dengan baris pohon dan bangunan di atasnya. Semuanya di luar pagar, tidak bisa didatangi."""
    data = town["backdrop"]
    center = data.get("center", -1.0)
    # Petak (x0, x1, z0, z1) yang tidak boleh berpohon: laut, sungai, dan jalan keluar kota.
    clear = lambda x, z: not any(x0 <= x <= x1 and z0 <= z <= z1 for x0, x1, z0, z1 in data.get("avoid", []))
    near, far, height = data["slope"]
    lean = math.degrees(math.atan2(height, near - far))
    slope = lambda z: max(0.0, (near - z) / (near - far) * height)
    # Bila seluruh utara kota adalah teras, lerengnya mulai dari tinggi teras itu.
    base = min((level(town, x, near) for x in (-40.0, 0.0, 5.0, 40.0)), default=0)
    ground = lambda x, z: round(max(slope(z), level(town, x, z) - base), 3)
    s.node('[node name="Backdrop" type="Node3D" parent="."]', **({"transform": xf(0, base, 0)} if base else {}))
    material = data.get("material", "mat_grass")
    mesh = s.sub("PlaneMesh", "BackdropSlope", material=s.res("Material", f"res://assets/textures/{material}.tres"),
                 size=f'Vector2({data["width"]}, {round(math.hypot(near - far, height), 2)})')
    s.node('[node name="Slope" type="MeshInstance3D" parent="Backdrop"]', transform=pitched(center, height / 2 - 0.02, (near + far) / 2, lean),
           cast_shadow=0, mesh=mesh)
    rng = random.Random(len(data["rows"]))
    half = data["width"] / 2 - 4
    count = int(2 * half / data["spacing"])
    kinds = data.get("trees", ["Tree"])
    for n, z in enumerate(data["rows"], start=1):
        spots = [(center - half + (index + 0.5 * (n % 2)) * data["spacing"], z + rng.uniform(-0.8, 0.8)) for index in range(count)]
        spots = [(x, tz) for x, tz in spots if all(abs(x - bx) > 3.6 or abs(tz - bz) > 3.4 for _name, bx, bz, _yaw in data["barns"])]
        spots = [spot for spot in spots if clear(*spot)]
        heights = sorted({level(town, x, z) for x, _z in spots})
        for k, tall in enumerate(heights):
            group = [(x, tz) for x, tz in spots if level(town, x, z) == tall]
            tree_row(s, f"Trees{n}" + ("" if k == 0 else f"_{k + 1}"), ground(group[0][0], z), group, kinds)
    start, end = data["side_depth"]
    sides = [(x + rng.uniform(-0.5, 0.5), start + index * data["spacing"]) for x in data["sides"]
             for index in range(int((end - start) / data["spacing"]) + 1)]
    sides = [(x, z) for x, z in sides if (x < 0 and not data.get("west_road")) or not data["road"][0] < z < data["road"][1]]
    sides = [spot for spot in sides if clear(*spot)]
    heights = sorted({level(town, x, z) for x, z in sides})
    for k, tall in enumerate(heights):
        tree_row(s, "TreesSide" + ("" if k == 0 else f"_{k + 1}"), tall - base, [(x, z) for x, z in sides if level(town, x, z) == tall], kinds)
    for n, (name, x, z, yaw) in enumerate(data["barns"], start=1):
        prop(s, f"Barn{n}", P + f"{name}.tscn", x, z, yaw, parent="Backdrop", y=ground(x, z))


def tree_row(s, name, y, spots, kinds):
    values = ", ".join(f"{value:.2f}" for spot in spots for value in spot)
    trees = ", ".join(s.res("PackedScene", f"{P}{kind}.tscn") for kind in kinds)
    s.node(f'[node name="{name}" type="Node3D" parent="Backdrop"]', transform=xf(0, y, 0),
           script=s.res("Script", "res://scripts/world/TownBoundary.gd"), tree_spots=f"PackedVector2Array({values})",
           trees=f"Array[PackedScene]([{trees}])")


# --- Hiasan ----------------------------------------------------------------------------------------------------------
# Tempat hiasan kecil: sela bangunan utara, sela rumah selatan, tepi selatan, dan rumput di tepi Jalan Utama.
GAPS = [(-26.6, -8.6), (-17.5, -8.7), (-8.5, -8.7), (0.6, -8.7), (9.6, -8.7), (18.5, -8.7), (26.6, -8.4),
        (-27.2, 9.6), (-15.0, 9.7), (-7.2, 9.7), (-1.0, 9.6), (8.8, 9.7), (17.6, 9.7), (20.6, 9.7), (27.0, 10.2)]
FRINGE = [(x, 16.0) for x in (-27.4, -21.4, -14.2, -7.8, 0.2, 6.4, 12.4, 18.6, 26.4)]
VERGE = [(-27.2, 5.8), (-20.6, -0.6), (-13.4, 5.6), (-9.0, -0.6), (4.4, 5.6), (9.0, -0.6), (15.4, 5.6), (22.4, 5.6), (26.4, -0.8)]
SHAPE = [(-0.75, 0.05), (0.15, -0.35), (0.85, 0.15)]
MESSY = 0.55
CLEAR_OF_POINTS = 1.5
CLEAR_OF_PATHS = 1.0
CLEAR_OF_PROPS = 1.15
# Hiasan yang menembus benda lain didorong menjauhi pusat kelompoknya sejauh ini, dan baru dilewati bila tetap tidak muat.
NUDGES = (0.0, 0.2, 0.4, 0.6, 0.8)


def load(name):
    return json.loads((DATA / f"{name}.json").read_text(encoding="utf-8"))


def scene_file(data):
    return f"{data.get('folder', 'chapter5')}/{data['scene']}.tscn"


def used_points(town_id, data):
    """Titik yang harus tetap lapang: pintu, titik kembali, cerita, dan warga. Yang kedua: jalur orang berjalan."""
    points = [(place[0], place[2]) for place in towns.spawns_for(town_id).values()]
    points += [entry["position"] for entry in [*data.get("story", []), *towns._town_story(town_id)] if entry["kind"] != "prop"]
    points += [(entry["position"][0], entry["position"][1]) for entry in [*data.get("story", []), *towns._town_story(town_id)] if entry["kind"] == "prop"]
    points += [towns.facility_door(kind, slot) for slot, kind in data["facilities"]]
    points += [towns.home_door(index) for index in range(len(data["homes"]))]
    for npc in load("npcs")["npcs"]:
        points += [(place["position"][0], place["position"][2]) for place in npc.get("placements", [])
                   if place["scene_path"].endswith(scene_file(data)) and "position" in place]
    paths = []
    walkers = load("ambient_npcs")["towns"].get(data["map_id"], []) + load("patrols")["towns"].get(data["map_id"], {}).get("patrols", [])
    for citizen in walkers:
        if "position" in citizen:
            points.append((citizen["position"][0], citizen["position"][2]))
        else:
            paths.append([(place[0], place[2]) for place in citizen["waypoints"]])
    return points, paths


def distance_to_path(x, z, path):
    best = math.inf
    for (ax, az), (bx, bz) in zip(path, path[1:]):
        length = (bx - ax) ** 2 + (bz - az) ** 2
        t = max(0.0, min(1.0, ((x - ax) * (bx - ax) + (z - az) * (bz - az)) / length))
        best = min(best, math.hypot(x - ax - t * (bx - ax), z - az - t * (bz - az)))
    return best


def is_built(data, x, z):
    """Di dalam atau menempel bangunan, kolam, tangga, atau dinding teras."""
    rows = [(towns.FACILITY_SLOTS[slot], towns.NORTH_ROW_Z, 3.4 if kind in ("inn", "smithy") else 1.9, 2.2) for slot, kind in data["facilities"]]
    if "landmark" in data:
        rows.append((towns.FACILITY_SLOTS[data["landmark"][0]], towns.NORTH_ROW_Z, 3.5, 2.5))
    rows += [(slot, towns.HOME_ROW_Z, 2.45, 1.95) for slot in towns.HOME_SLOTS]
    rows += [(px, pz, w / 2 + 0.3, d / 2 + 0.3) for px, pz, w, d in data.get("ponds", [])]
    if "ditch" in data:
        rows.append((0.0, data["ditch"][0], 90.0, data["ditch"][1] / 2 + 0.35))
    if any(abs(x - bx) < half_w and abs(z - bz) < half_d for bx, bz, half_w, half_d in rows):
        return True
    if any(abs(x - c) < 1.7 for c in towns.CONNECTORS):
        return True
    for x0, x1, _height in spans_of(data):
        if any(abs(x - edge) < 0.9 for edge in (x0, x1)) and z < EDGE + 0.5:
            return True
        if x0 <= x <= x1 and abs(z - EDGE) < 0.8:
            return True
    return False


def clutter(town_id, data):
    """Benda kecil berkelompok di `GAPS`, `FRINGE`, dan `VERGE`, menurut tema `clutter` kota itu."""
    theme = data.get("clutter")
    if not theme:
        return []
    rng = random.Random(len(data["scene"]) * 31)
    points, paths = used_points(town_id, data)
    placed = [(x, z) for _name, x, z, _yaw, _scale in data["decor"]]
    solid = [prop_spacing.place(*item) for item in data["decor"]]
    solid += [prop_spacing.place("House" if n % 2 == 0 else "HouseSlate", x, towns.HOME_ROW_Z) for n, x in enumerate(towns.HOME_SLOTS)]
    solid += [prop_spacing.place(towns.BUILDINGS[kind][0], towns.FACILITY_SLOTS[slot], towns.NORTH_ROW_Z) for slot, kind in data["facilities"]]
    if "landmark" in data:
        slot, building, yaw = data["landmark"]
        solid.append(prop_spacing.place(building, towns.FACILITY_SLOTS[slot], towns.NORTH_ROW_Z - (0.6 if building == "Warehouse" else 0), yaw))
    solid += [prop_spacing.place("Waystone", x, z) for x, z in data.get("stones", [])]
    result = []
    fringe = [(x, 15.9) if data.get("harbor") else (x, z + 0.6) for x, z in FRINGE]
    for kind, spots in (("gap", GAPS), ("fringe", fringe), ("verge", VERGE)):
        for sx, sz in spots:
            for dx, dz in SHAPE if kind != "verge" else SHAPE[:2]:
                x, z = round(sx + dx + rng.uniform(-0.1, 0.1), 2), round(sz + dz + rng.uniform(-0.1, 0.1), 2)
                name, scale = rng.choice(theme[kind])
                yaw = rng.randrange(0, 360, 10) if name not in ("LogPile", "Crate") else rng.choice((0, 8, -10, 90))
                shape = lambda px, pz: prop_spacing.place(name, px, pz, yaw, scale)
                length = math.hypot(dx, dz)
                spots = [(round(x + dx / length * push, 2), round(z + dz / length * push, 2)) for push in NUDGES]
                x, z = next((spot for spot in spots if not any(prop_spacing.overlaps(shape(*spot), other, 0.03) for other in solid)), (None, None))
                if x is None:
                    continue
                if is_built(data, x, z) or any(math.hypot(x - px, z - pz) < CLEAR_OF_POINTS for px, pz in points):
                    continue
                if any(distance_to_path(x, z, path) < CLEAR_OF_PATHS for path in paths):
                    continue
                mine = sum(1 for px, pz in placed if math.hypot(x - px, z - pz) < CLEAR_OF_PROPS * (MESSY if (px, pz) in result_places(result) else 1.3))
                if mine:
                    continue
                solid.append(shape(x, z))
                placed.append((x, z))
                result.append((name, x, z, yaw, scale))
    return result


def result_places(result):
    return {(x, z) for _name, x, z, _yaw, _scale in result}


# --- Data ------------------------------------------------------------------------------------------------------------
def sync_heights(town_ids, all_towns):
    """Menulis tinggi teras ke titik NPC, warga, patroli, dan `spawns` kota itu di data JSON."""
    npcs, ambient, patrols, maps = (load(name) for name in ("npcs", "ambient_npcs", "patrols", "maps"))
    before = {name: json.dumps(table) for name, table in (("npcs", npcs), ("ambient_npcs", ambient), ("patrols", patrols), ("maps", maps))}
    for town_id in town_ids:
        data = all_towns[town_id]

        def lift(place):
            place[1] = level(data, place[0], place[2])

        for npc in npcs["npcs"]:
            for place in npc.get("placements", []):
                if place["scene_path"].endswith(scene_file(data)) and "position" in place:
                    lift(place["position"])
        for citizen in ambient["towns"].get(data["map_id"], []) + patrols["towns"].get(data["map_id"], {}).get("patrols", []):
            for place in [citizen["position"]] if "position" in citizen else citizen["waypoints"]:
                lift(place)
            heights = {place[1] for place in citizen.get("waypoints", [])}
            if len(heights) > 1:
                raise ValueError(f"{town_id}: {citizen['sprite_id']} berjalan melintasi tepi teras")
        for place in maps[data["map_id"]]["spawns"].values():
            lift(place)
    for name, table in (("npcs", npcs), ("ambient_npcs", ambient), ("patrols", patrols), ("maps", maps)):
        if json.dumps(table) != before[name]:
            (DATA / f"{name}.json").write_text(json.dumps(table, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")
            print("TULIS", f"{name}.json")
