"""Memasang gaya kota Chapter 5 (kamera rendah, latar di luar pagar, hiasan kecil, pagar rendah) di kota yang scene-nya
ditata tangan: Chapter 1 sampai 3, dan Eastwatch Ford.

Jalankan dari root proyek: python tools/style_old_towns.py [awalan nama scene ...]
Aman diulang: yang dibuatnya hanya node `CameraRig` dan `OcclusionFader` (nilai kamera), `Backdrop`, dan `Props/Style*`,
dan semuanya dibuang dulu sebelum ditulis lagi. Benda lain di scene tidak disentuh, kecuali `Fence.tscn` yang diganti
`FenceLow.tscn` dan pohon `TownBoundary` di selatan yang dipindah ke belakang kamera.
Setelah memindahkan benda di kota itu, jalankan lagi supaya hiasannya tidak menimpa benda baru.
"""
import json
import math
import random
import re
import sys

import ch5_terrain as terrain
import prop_spacing
from build_ch4_scenes import P, Scene, prop

WORLD = terrain.towns.ROOT / "scenes/world"
# Jarak pohon selatan di scene lama, dan yang dianggap "selatan".
SOUTH_DISTANCE = 5.9
BUILDINGS = ("House", "HouseSlate", "ShopItem", "ShopArmor", "ShopRune", "Tavern", "Warehouse", "Forge", "VillageHall", "Stable",
             "WoodcutterHut", "ElfHouse")
# Jarak bebas hiasan dari pintu, tokoh, dan pemicu; dari jalur orang berjalan; dan dari benda lain.
CLEAR_OF_POINTS = 1.5
CLEAR_OF_PATHS = 1.0
CLEAR_OF_PROPS = 0.12

WOOD = [("Barrel", 0.9), ("Crate", 0.9), ("Sack", 1.0), ("Stump", 0.8), ("LogPile", 0.7)]
TOWN = [("Barrel", 0.9), ("Crate", 0.9), ("Sack", 1.0)]
FARM = [("Sack", 1.0), ("Barrel", 0.9), ("Crate", 0.9), ("Stump", 0.8)]
MINE = [("OrePile", 0.7), ("Barrel", 0.9), ("Crate", 0.9), ("Rock", 0.45)]
RUNE = [("Crate", 0.9), ("Barrel", 0.9), ("Crystal", 0.4)]


def look(north, west, east, south, material, trees, barns=(), clutter=TOWN, *, gap=6.0, side_gap=6.0, height=7.0, rows=(9.0, 13.0, 18.0, 24.0), near_clearance=None, **extra):
    """Latar menurut pagar kotanya; `barns` berisi (prop, x, putaran) di baris pertama."""
    near = north - gap
    first = rows[0] + gap - 6.0
    return {"clutter": clutter, "backdrop": {
        "slope": (near, near - 25.0, height), "width": 170.0, "rows": tuple(north - gap + 6.0 - row for row in rows), "spacing": 3.6,
        "sides": (west - side_gap, west - side_gap - 3.5, east + side_gap, east + side_gap + 3.5), "side_depth": (north - 5.0, south), "road": (0.0, 0.0),
        "west_road": True, "center": round((west + east) / 2, 1), "material": material, "trees": list(trees),
        "barns": [(name, x, north - first - 1.8, yaw) for name, x, yaw in barns], **extra}, **({"near_clearance": near_clearance} if near_clearance else {})}


TOWNS = {
    "IshwaraPeaceful": look(-16, -20, 21, 12, "mat_grass", ["Pine", "Tree"], [("House", -14, 10), ("HouseSlate", 12, -8)], WOOD, road=(3.0, 7.0)),
    "IshwaraGate": look(-19, -18, 19, 14, "mat_grass_dark", ["Pine", "Tree"], [], WOOD, avoid=[(-2.5, 2.5, -30, -10)]),
    "OakhavenPort": look(-14, -25, 40, 8, "mat_grass_dark", ["Pine", "Tree"], [("HouseSlate", -16, 8), ("House", 2, -8)], TOWN,
                         gap=12.0, avoid=[(11, 90, -26, 30)]),
    "BrindleMineTown": look(-20, -20, 22, 12, "mat_rock", ["Rock", "Pine"], [], MINE, avoid=[(-90, -19, -31, 30)]),
    "chapter2/MisstownPort": look(-17.3, -34, 34, 4, "mat_grass", ["Tree"], [("House", -24, 8), ("HouseSlate", 4, -6), ("House", 22, 10)], TOWN,
                                  avoid=[(-13, -7, -40, -10)]),
    "chapter2/VaelenPlains": look(-17, -33, 33, 14, "mat_grass", ["Tree"], [("House", -20, 8), ("Windmill", 6, 0), ("House", 24, -8)], FARM, gap=7.0,
                                avoid=[(-46, -35, -60, 60)]),
    "chapter2/AethelgardFort": look(-15, -25, 25, 14, "mat_rock", ["Pine", "Rock"], [], TOWN, height=9.0, near_clearance=5.5),
    "chapter2/SylvanveilWoods": look(-24, -28, 28, 16, "mat_grass_dark", ["Tree", "Pine"], [], WOOD),
    "chapter2/CentralVillage": look(-13, -28, 28, 9, "mat_grass", ["Tree"], [("House", -12, 10), ("HouseSlate", 10, -8)], FARM, road=(-2.5, 3.8)),
    "chapter2/FrostgatePass": look(-12, -26, 26, 8, "mat_snow", ["Pine"], [], WOOD, road=(-3.5, 3.5), height=10.0),
    "chapter3/Valenport": look(-13, -36, 18, 26, "mat_grass", ["Tree"], [("HouseSlate", -30, 8), ("House", -14, -6), ("HouseSlate", 4, 8), ("House", 20, -8)], TOWN,
                               road=(-0.6, 3.6)),
    "chapter3/SolisAcre": look(-13, -37, 19, 25, "mat_grass", ["Tree"], [("House", -28, 8), ("Windmill", -12, 0), ("House", 14, -8)], FARM,
                               avoid=[(-2.5, 2.5, -30, -10)]),
    "chapter3/Ironhollow": look(-13, -36, 18, 27, "mat_rock", ["Pine", "Rock"], [("Forge", -26, 6), ("HouseSlate", -8, -6), ("Forge", 12, -6)], MINE,
                                road=(-0.6, 3.6)),
    "chapter3/CaelumSpire": look(-13.5, -31, 31, 26, "mat_grass_dark", ["Pine", "Tree"], [("FortTower", -20, 0), ("HouseSlate", -8, 8), ("FortTower", 20, 0)], RUNE),
    "chapter3/Gildencross": look(-13, -18.5, 37, 28, "mat_grass", ["Tree"],
                                 [("HouseSlate", -12, 8), ("House", 2, -6), ("HouseSlate", 18, 8), ("House", 32, -8)], TOWN, road=(-0.6, 3.6)),
    "chapter4/EastwatchFord": look(-7.6, -14, 24, 6, "mat_grass", ["Tree", "Pine"], [("House", 2, 8), ("HouseSlate", 16, -8)], WOOD,
                                   road=(-1.2, 2.2), avoid=[(-18, -11, -60, 30)]),
}


# --- Isi scene --------------------------------------------------------------------------------------------------------
class Block:
    """Satu node di `.tscn`, dengan titiknya di peta (induknya dianggap tidak diputar)."""

    def __init__(self, text):
        self.text = text
        header = text.split("\n", 1)[0]
        self.name = (re.search(r'name="([^"]*)"', header) or ["", ""])[1]
        self.parent = (re.search(r'parent="([^"]*)"', header) or ["", ""])[1]
        self.instance = (re.search(r'instance=ExtResource\("([^"]*)"\)', header) or ["", ""])[1]
        self.path = self.name if self.parent in ("", ".") else f"{self.parent}/{self.name}"
        found = re.search(r"^transform = Transform3D\(([^)]*)\)", text, re.M)
        self.matrix = [float(value) for value in found[1].split(",")] if found else [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
        self.has_place = bool(found)
        self.x, self.z = self.matrix[9], self.matrix[11]

    def vector(self, key):
        found = re.search(rf"^{key} = Vector3\(([^)]*)\)", self.text, re.M)
        return [float(value) for value in found[1].split(",")] if found else None


def is_ours(block):
    if block.path.split("/")[0] == "Backdrop" or block.path.startswith("Props/Style"):
        return True
    return block.path in ("CameraRig", "OcclusionFader") and "instance" not in block.text and " type=" not in block.text.split("\n", 1)[0]


def split(text):
    """(kepala, node, ekor) dengan semua buatan skrip ini sudah dibuang."""
    parts = re.split(r"\n\n+(?=\[)", text.strip("\n"))
    first = next(n for n, part in enumerate(parts) if part.startswith("[node "))
    head = "\n\n".join(part for part in parts[:first] if not re.match(r'\[sub_resource [^\n]*id="Backdrop', part))
    head = re.sub(r'\[ext_resource [^\n]*id="style_[^\n]*\n?', "", head)
    nodes = [Block(part) for part in parts[first:] if part.startswith("[node ")]
    tail = [part for part in parts[first:] if not part.startswith("[node ")]
    return head.rstrip("\n"), [node for node in nodes if not is_ours(node)], tail


class Addition(Scene):
    """Node tambahan yang memakai lagi `ext_resource` scene-nya."""

    def __init__(self, head):
        super().__init__()
        self.known = {match[1]: match[2] for match in re.finditer(r'\[ext_resource [^\n]*path="([^"]+)"[^\n]*id="([^"]+)"', head)}

    def res(self, kind, path):
        if path in self.known:
            return f'ExtResource("{self.known[path]}")'
        if path not in self.ext_ids:
            self.ext_ids[path] = "style_" + path.rsplit("/", 1)[-1].split(".")[0].lower()
            self.ext.append(f'[ext_resource type="{kind}" path="{path}" id="{self.ext_ids[path]}"]')
        return f'ExtResource("{self.ext_ids[path]}")'


# --- Hiasan -----------------------------------------------------------------------------------------------------------
def positions_in(value):
    """Semua titik [x, y, z] di dalam data JSON."""
    if isinstance(value, dict):
        for item in value.values():
            yield from positions_in(item)
    elif isinstance(value, list):
        if len(value) == 3 and all(isinstance(item, (int, float)) for item in value):
            yield value[0], value[2]
        else:
            for item in value:
                yield from positions_in(item)


def json_points(map_id, scene):
    """Titik kembali, penghuni, warga, patroli, dan adegan Chapter 6 di peta itu, beserta jalur orang berjalan."""
    points = list(positions_in(terrain.load("maps")[map_id].get("spawns", {})))
    paths = []
    for npc in terrain.load("npcs")["npcs"]:
        for place in npc.get("placements", []):
            if place.get("scene_path", "").endswith(f"/{scene}.tscn"):
                points += positions_in(place.get("position", []))
    walkers = list(terrain.load("ambient_npcs")["towns"].get(map_id, []))
    for key, town in terrain.load("patrols")["towns"].items():
        if key == map_id or town.get("map_id") == map_id:
            walkers += town["patrols"]
    for walker in walkers:
        if "position" in walker:
            points += positions_in(walker["position"])
        else:
            paths.append([(place[0], place[2]) for place in walker["waypoints"]])
    for entry in terrain.load("story_stages")["stages"].get(map_id, []):
        x, z = entry["position"][0], entry["position"][2]
        points.append((x, z))
        for key in ("enter_offset", "exit_offset", "leave_offset"):
            if key in entry:
                paths.append([(x, z), (x + entry[key][0], z + entry[key][2])])
    return points, paths


def scene_points(nodes):
    """Sama seperti `json_points()`, dari node cerita di scene-nya."""
    places, points, paths = {}, [], []
    routes = {}
    for node in nodes:
        base = places.get(node.parent, (0.0, 0.0))
        x, z = base[0] + node.x, base[1] + node.z
        places[node.path] = (x, z)
        if node.path.split("/")[0] not in ("Story", "Actors", "Cutscenes", "Player") and "Marker3D" not in node.text:
            continue
        if node.has_place:
            points.append((x, z))
        for key in ("enter_offset", "exit_offset", "leave_offset"):
            offset = node.vector(key)
            if offset:
                paths.append([(x, z), (x + offset[0], z + offset[2])])
        if 'type="Marker3D"' in node.text:
            routes.setdefault(node.parent, []).append((x, z))
        for found in re.finditer(r"PackedVector3Array\(([^)]*)\)", node.text):
            values = [float(value) for value in found[1].split(",") if value.strip()]
            paths.append(list(zip(values[::3], values[2::3])))
    return points, paths + [route for route in routes.values() if len(route) > 1]


def streets(nodes, head):
    """Persegi jalan dan air di `Ground`, tempat hiasan tidak boleh berdiri."""
    sizes = {}
    for part in re.split(r"\n\n+", head):
        found = re.match(r'\[sub_resource type="(?:Plane|Box)Mesh" id="([^"]+)"', part)
        size = re.search(r"size = Vector([23])\(([^)]*)\)", part)
        if found and size:
            values = [float(value) for value in size[2].split(",")]
            sizes[found[1]] = (values[0], values[-1])
    result = []
    for node in nodes:
        mesh = re.search(r'mesh = SubResource\("([^"]+)"\)', node.text)
        if node.parent == "Ground" and mesh and mesh[1] in sizes:
            w, d = sizes[mesh[1]]
            if max(w, d) < 70 and min(w, d) < 12:
                result.append((node.x, node.z, w / 2, d / 2))
    return result


def clutter(town, scene, map_id, nodes, head):
    """Sampai tiga benda kecil di tiap pojok depan bangunan yang lapang."""
    files = {match[2]: match[1] for match in re.finditer(r'path="[^"]*/([^"/]+)\.tscn"[^\n]*id="([^"]+)"', head)}
    points, paths = json_points(map_id, scene)
    more_points, more_paths = scene_points(nodes)
    points, paths = points + more_points, paths + more_paths
    roads = streets(nodes, head)
    places, solid, buildings, walls = {}, [], {}, []
    for node in nodes:
        base = places.get(node.parent, (0.0, 0.0))
        x, z = base[0] + node.x, base[1] + node.z
        places[node.path] = (x, z)
        name = files.get(node.instance)
        m = node.matrix
        shape = prop_spacing.corners(name, (m[0], m[2], m[6], m[8]), x, z) if name else None
        if shape:
            solid.append(shape)
        if name in BUILDINGS and shape and node.path.split("/")[0] == "Props":
            xs, zs = [px for px, _pz in shape], [pz for _px, pz in shape]
            buildings[(round(x, 1), round(z, 1))] = (min(xs), max(xs), max(zs))
        line = re.search(r"points = PackedVector2Array\(([^)]*)\)", node.text)
        if line and node.path.startswith("Boundary/"):
            values = [float(value) for value in line[1].split(",")]
            walls.append(list(zip(values[::2], values[1::2])))
    rng = random.Random(scene)
    # Di luar pagar tidak ada hiasan: hanya di sekitar titik yang memang didatangi pemain.
    result = []
    for left, right, front in sorted(buildings.values()):
        for side, edge in ((-1, left), (1, right)):
            count = rng.choice((1, 2, 2, 3))
            spots = ((0.5, -0.45), (0.62, -1.3), (-0.45, 0.5))
            for dx, dz in spots[:count]:
                name, scale = rng.choice(town["clutter"])
                yaw = rng.randrange(0, 360, 10) if name not in ("LogPile", "Crate") else rng.choice((0, 8, -10, 90))
                for push in (0.0, 0.15, 0.3, 0.45):
                    x, z = round(edge + side * (dx + push * (dx > 0)), 2), round(front + dz + push * (dz > 0), 2)
                    shape = prop_spacing.place(name, x, z, yaw, scale)
                    if any(prop_spacing.overlaps(shape, other, CLEAR_OF_PROPS) for other in solid):
                        continue
                    if any(abs(x - rx) < rw + 0.1 and abs(z - rz) < rd + 0.1 for rx, rz, rw, rd in roads):
                        continue
                    if any(math.hypot(x - px, z - pz) < CLEAR_OF_POINTS for px, pz in points):
                        continue
                    if any(terrain.distance_to_path(x, z, path) < CLEAR_OF_PATHS for path in paths if len(path) > 1 and path[0] != path[1]):
                        continue
                    if any(terrain.distance_to_path(x, z, wall) < 0.6 for wall in walls):
                        continue
                    solid.append(shape)
                    result.append((name, x, z, yaw, scale))
                    break
    return result


# --- Menulis ----------------------------------------------------------------------------------------------------------
def clear_south(nodes, extra):
    """Tepi yang membelakangi kamera dibuat rendah: tembok batunya menjadi pagar batu rendah, dan pohonnya pindah ke
    belakang kamera. Tembok samping yang bersambung dengannya tetap tinggi."""
    result = []
    for node in nodes:
        line = re.search(r"^points = PackedVector2Array\(([^)]*)\)", node.text, re.M)
        result.append(node)
        if not line or not node.path.startswith("Boundary/"):
            continue
        values = [float(value) for value in line[1].split(",")]
        spots = list(zip(values[::2], values[1::2]))
        # Titiknya searah jarum jam, jadi ruas yang menuju ke barat menghadap selatan.
        south = [b[0] < a[0] - 0.5 for a, b in zip(spots, spots[1:])]
        distance = re.search(r"^tree_distance = ([\d.]+)", node.text, re.M)
        if distance and (float(distance[1]) > SOUTH_DISTANCE or all(south)):
            node.text = node.text.replace(distance[0], f"tree_distance = {terrain.SOUTH_TREE_DISTANCE}")
        piece = re.search(r'^piece = ExtResource\("([^"]+)"\)', node.text, re.M)
        if not any(south) or not piece or extra.known.get(P + "StoneWall.tscn") != piece[1]:
            continue
        low = re.sub(r"^piece_length = .*$", "piece_length = 2.0", node.text, flags=re.M)
        low = low.replace(piece[0], f'piece = {extra.res("PackedScene", P + "Balustrade.tscn")}')
        # Ruas samping yang panjang dipisah supaya tetap bertembok.
        last = len(spots) - 2
        if last > 0 and not south[last] and math.dist(spots[last], spots[last + 1]) > 5.0:
            write = lambda points: "points = PackedVector2Array(" + ", ".join(f"{value:g}" for spot in points for value in spot) + ")"
            side = node.text.replace(line[0], write(spots[last:])).replace(f'name="{node.name}"', f'name="{node.name}Side"', 1)
            result.append(Block(side))
            low = low.replace(line[0], write(spots[:last + 1]))
        node.text = low
    return result


def style(text, name, town):
    text = text.replace("props/Fence.tscn", "props/FenceLow.tscn")
    head, nodes, tail = split(text)
    map_id = re.search(r'^map_id = "([^"]+)"', text, re.M)[1]
    extra = Addition(head)
    nodes = clear_south(nodes, extra)
    # Pagar rendah dari pemakaian sebelumnya: `ext_resource`-nya ikut dibuang bersama hiasan lama, jadi didaftarkan lagi.
    if any('ExtResource("style_balustrade")' in node.text for node in nodes):
        extra.res("PackedScene", P + "Balustrade.tscn")
    terrain.add_camera(extra, {**terrain.TOWN_CAMERA, **town.get("camera", {})}, town.get("near_clearance", terrain.NEAR_CLEARANCE))
    terrain.backdrop(extra, town)
    things = clutter(town, name.rsplit("/", 1)[-1], map_id, nodes, head)
    for n, (thing, x, z, yaw, scale) in enumerate(things, start=1):
        prop(extra, f"Style{n}", f"{P}{thing}.tscn", x, z, yaw, scale)
    # `ext_resource` harus mendahului semua `sub_resource`.
    first_sub = head.find("\n\n[sub_resource")
    externals, subs = (head, "") if first_sub < 0 else (head[:first_sub], head[first_sub:].strip("\n"))
    parts = ["\n".join([externals.rstrip("\n"), *extra.ext]), subs, *extra.subs, *[node.text for node in nodes], *extra.nodes, *tail]
    return "\n\n".join(part for part in parts if part) + "\n", len(things)


def style_file(name):
    path = WORLD / f"{name}.tscn"
    text, count = style(path.read_text(encoding="utf-8"), name, TOWNS[name])
    path.write_text(text, encoding="utf-8", newline="\n")
    print(f"TULIS {name}: {count} hiasan")


if __name__ == "__main__":
    for town_name in TOWNS:
        if len(sys.argv) == 1 or town_name.rsplit("/", 1)[-1].startswith(tuple(sys.argv[1:])):
            style_file(town_name)
