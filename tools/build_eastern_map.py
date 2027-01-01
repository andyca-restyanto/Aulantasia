"""Membuat peta benua Chapter 4 dan 5: {wilayah}_height.png, {wilayah}_ground.png, kedua materialnya,
dan scene petanya, dari tools/{wilayah}_map_layout.json.

Jalankan dari root proyek:
    python tools/build_eastern_map.py            # Benua Timur (EasternMap.tscn)
    python tools/build_eastern_map.py southern   # Benua Selatan (SouthernMap.tscn)
Lalu perbarui gambar layar World Map: python tools/build_central_rivers.py --world-view

Pengodean petanya sama dengan peta Central (world_terrain.gdshader, world_sea.gdshader):
height R = tinggi (0 unit = 25, tiap tingkat 0,04 unit), height G = jarak ke pantai (-6..6, negatif = air),
ground R = jalan, G = pasir, B = lantai hutan, A = jalan tersembunyi (255 = tidak ada).
Tabrakan tepinya (TerrainEdge) dihitung dari kedua peta itu: pemain hanya bisa berjalan di daratan rendah.
"""
import json
import math
import sys

import numpy as np
from PIL import Image

# Scene, nama node, dan warna suasana tiap wilayah.
REGIONS = {
    # Cahaya pagi Timur: jingga.
    "eastern": {"scene": "scenes/world/chapter4/EasternMap.tscn", "node": "EasternMap",
                "background": "0.86, 0.78, 0.7", "ambient": "0.84, 0.78, 0.76", "fog": "0.94, 0.84, 0.74",
                "sun": "1, 0.86, 0.68", "sun_energy": 1.45},
    # Siang Selatan: kuning gandum yang hangat.
    "southern": {"scene": "scenes/world/chapter5/SouthernMap.tscn", "node": "SouthernMap",
                 "background": "0.88, 0.83, 0.68", "ambient": "0.82, 0.8, 0.72", "fog": "0.96, 0.89, 0.72",
                 "sun": "1, 0.93, 0.74", "sun_energy": 1.55},
}
REGION = sys.argv[1] if len(sys.argv) > 1 else "eastern"
if REGION not in REGIONS:
    sys.exit("Wilayah yang dikenal: " + ", ".join(REGIONS))
LOOK = REGIONS[REGION]
LAYOUT_PATH = f"tools/{REGION}_map_layout.json"
TEXTURES = "assets/textures/"
SCENE = LOOK["scene"]
TEXELS = 4
HEIGHT_RANGE, HEIGHT_ZERO, SHORE_RANGE, SHORE_ZERO = 10.2, 1.0, 12.0, 6.0
WALKABLE_LEVEL = 0.42
# Lereng di atas batas itu naik ke tinggi aslinya dalam selisih sebesar ini.
SLOPE_START = 0.15
ROAD_HALF_WIDTH = 0.75
TILE = 32

LAYOUT = json.load(open(LAYOUT_PATH, encoding="utf8"))
ORIGIN = tuple(LAYOUT["origin"])
SIZE = tuple(LAYOUT["size"])


def smooth(points, steps=10):
    """Catmull-Rom, sama dengan WorldViewRules.smooth()."""
    p = np.array(points, float)
    out = []
    for i in range(len(p) - 1):
        a, b = p[max(i - 1, 0)], p[i]
        c, d = p[i + 1], p[min(i + 2, len(p) - 1)]
        for s in range(steps):
            t = s / steps
            out.append(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (-a + 3 * b - 3 * c + d) * t ** 3))
    out.append(p[-1])
    return np.array(out)


def line_distance(points, x, z):
    best = np.full(np.shape(x), 1e9)
    for a, b in zip(points[:-1], points[1:]):
        d = b - a
        t = np.clip(((x - a[0]) * d[0] + (z - a[1]) * d[1]) / max(d @ d, 1e-9), 0, 1)
        best = np.minimum(best, np.hypot(x - a[0] - t * d[0], z - a[1] - t * d[1]))
    return best


def noise(shape, cell, seed):
    grid = np.random.default_rng(seed).random((int(shape[0] / cell) + 3, int(shape[1] / cell) + 3))
    image = Image.fromarray(grid.astype(np.float32))
    return np.array(image.resize((shape[1], shape[0]), Image.BICUBIC)) - 0.5


def ellipse(x, z, center, radius):
    return ((x - center[0]) / radius[0]) ** 2 + ((z - center[1]) / radius[1]) ** 2


def signed_distance(inside, limit_px=26):
    """Jarak (unit) ke batas `inside`: positif di luar, negatif di dalam. Cukup untuk garis pantai."""
    def grow(mask):
        result = np.full(mask.shape, float(limit_px))
        current = mask.copy()
        for step in range(1, limit_px + 1):
            grown = current.copy()
            for dz, dx in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1), (1, -1), (-1, 1)):
                grown |= np.roll(np.roll(current, dz, 0), dx, 1)
            result[grown & ~current] = step
            current = grown
        result[mask] = 0
        return result
    outside = grow(inside)
    inside_d = grow(~inside)
    return (outside - inside_d) / TEXELS


ROADS = [smooth(road["points"]) for road in LAYOUT["roads"]]
RIVER = smooth(LAYOUT["river"]["points"])


def road_distance(x, z):
    best = np.full(np.shape(x), 1e9)
    for road in ROADS:
        best = np.minimum(best, line_distance(road, x, z))
    return best


def build_maps():
    columns, rows = SIZE[0] * TEXELS, SIZE[1] * TEXELS
    x, z = np.meshgrid(ORIGIN[0] + (np.arange(columns) + 0.5) / TEXELS,
                       ORIGIN[1] + (np.arange(rows) + 0.5) / TEXELS)
    shape = x.shape
    roads = road_distance(x, z)
    river = line_distance(RIVER, x, z) - LAYOUT["river"]["half_width"] - 0.15 * np.sin(z * 0.9)

    # Air: laut selatan, teluk, sungai, dan kolam rawa (jalan selalu kering).
    warp = noise(shape, 18, 1) * 4 + noise(shape, 7, 2) * 1.5
    water = (z > LAYOUT["coast"]["south"] + warp) & (z < ORIGIN[1] + SIZE[1] - 5 + warp * 0.5)
    for bx, bz, rx, rz in LAYOUT["coast"]["bays"]:
        water |= ellipse(x, z, (bx, bz), (rx, rz)) < 1 + warp * 0.08
    water |= river < 0
    for pond in LAYOUT["marsh_ponds"]:
        water |= (ellipse(x, z, pond["center"], pond["radius"]) < 1) & (roads > 2.2)
    shore = np.clip(signed_distance(water), -SHORE_ZERO, SHORE_RANGE - SHORE_ZERO)

    # Tinggi: dataran landai, pegunungan, dan dasar air.
    level = 0.12 + noise(shape, 10, 3) * 0.18
    for mountain in LAYOUT["mountains"]:
        e = ellipse(x, z, mountain["center"], mountain["radius"])
        rise = np.clip(1.15 - e, 0, 1) ** 0.8 * mountain["height"]
        rise *= 1 + noise(shape, 6, 4) * 0.5 + noise(shape, 3, 5) * 0.25
        level = np.maximum(level, rise)
    # Tepi peta (kiri, atas, kanan) naik menjadi pegunungan supaya menyatu dengan gambar World Map;
    # celah di tempat sungainya masuk (kanan untuk Sungai Timur, atas untuk Sungai Selatan).
    edge = np.minimum.reduce([x - ORIGIN[0], z - ORIGIN[1], ORIGIN[0] + SIZE[0] - x, ORIGIN[1] + SIZE[1] - z])
    if LAYOUT["river"].get("rim_gap") == "top":
        river_gap = (z < ORIGIN[1] + 12) & (np.abs(x - RIVER[0][0]) < 4)
    else:
        river_gap = (x > ORIGIN[0] + SIZE[0] - 12) & (np.abs(z - RIVER[0][1]) < 5)
    rim = np.clip(1 - edge / 7.0, 0, 1) ** 1.3 * (8.2 + noise(shape, 4, 8) * 3)
    level = np.maximum(level, np.where(river_gap, 0, rim))
    sea_rim = np.clip(1 - (ORIGIN[1] + SIZE[1] - z) / 5.0, 0, 1) * rim
    level = np.where(roads < 2.5, np.minimum(level, 0.1 + roads * 0.05), level)
    level = np.where(water, np.minimum(-0.15, shore * 0.35), np.minimum(level, np.maximum(0.1 + shore * 0.9, sea_rim)))

    # Lantai fisiknya datar di y 0, jadi daratan yang bisa diinjak juga harus digambar di y 0; kalau lebih
    # tinggi, kaki pemain terbenam di tanah. Lerengnya baru naik di luar batas itu.
    raw_level = level
    level = np.where(raw_level > 0, raw_level * np.clip((raw_level - WALKABLE_LEVEL) / SLOPE_START, 0, 1), raw_level)

    height = np.zeros(shape + (3,))
    height[..., 0] = np.round((level + HEIGHT_ZERO) / HEIGHT_RANGE * 255)
    height[..., 1] = np.round((shore + SHORE_ZERO) / SHORE_RANGE * 255)

    ground = np.zeros(shape + (4,))
    ground[..., 3] = 255
    forest = np.zeros(shape, bool)
    for area in LAYOUT["forests"]:
        forest |= ellipse(x, z, area["center"], area["radius"]) < 1 + noise(shape, 5, 6) * 0.5
    ground[..., 2] = np.where(forest & (roads > 1.2) & ~water, 200, 0)
    sand = np.clip(1.3 - shore / 0.6, 0, 1) * 255 * ~water
    ground[..., 1] = np.where(raw_level < 0.6, sand, 0)
    for number, area in enumerate(LAYOUT.get("deserts", [])):
        # Gurun: pasir penuh di tengah, menipis tidak rata di tepinya.
        e = ellipse(x, z, area["center"], area["radius"]) + noise(shape, 6, 20 + number) * 0.5
        ground[..., 1] = np.maximum(ground[..., 1], np.clip((1.15 - e) * 3, 0, 1) * 255 * ~water)
    ground[..., 0] = np.where(roads < ROAD_HALF_WIDTH + noise(shape, 2, 7) * 0.3, 205, 0)
    ground[..., 2] = np.where(ground[..., 0] > 0, 0, ground[..., 2])

    Image.fromarray(height.clip(0, 255).astype(np.uint8)).save(TEXTURES + f"{REGION}_height.png")
    Image.fromarray(ground.clip(0, 255).astype(np.uint8)).save(TEXTURES + f"{REGION}_ground.png")
    walkable = (raw_level < WALKABLE_LEVEL) & (shore > 0.35) & (x < LAYOUT["coast"]["walkable_max_x"])
    walkable &= (x > ORIGIN[0] + 1) & (x < ORIGIN[0] + SIZE[0] - 1)
    walkable &= (z > ORIGIN[1] + 1) & (z < ORIGIN[1] + SIZE[1] - 1)
    return level, forest & ~water, walkable, roads


def wall_triangles(walkable):
    """Dinding di batas daratan yang bisa diinjak (marching squares per piksel peta)."""
    field = np.where(walkable, 1.0, -1.0)
    field = (field + np.roll(field, 1, 0) + np.roll(field, 1, 1) + np.roll(np.roll(field, 1, 0), 1, 1)) / 4
    rows, columns = field.shape
    xs = ORIGIN[0] + np.arange(columns) / TEXELS
    zs = ORIGIN[1] + np.arange(rows) / TEXELS
    triangles = []
    for j in range(1, rows - 1):
        for i in range(1, columns - 1):
            corners = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)]
            values = [field[b, a] for a, b in corners]
            if all(v > 0 for v in values) or all(v <= 0 for v in values):
                continue
            cut = []
            for (a, b), (c, d) in zip(corners, corners[1:] + corners[:1]):
                v, w = field[b, a], field[d, c]
                if (v > 0) != (w > 0):
                    t = v / (v - w)
                    cut.append((xs[a] + (xs[c] - xs[a]) * t, zs[b] + (zs[d] - zs[b]) * t))
            for p, q in zip(cut[::2], cut[1::2]):
                a, b = "%.2f, 0, %.2f" % p, "%.2f, 0, %.2f" % q
                c, d = "%.2f, 2.5, %.2f" % p, "%.2f, 2.5, %.2f" % q
                triangles += [a, b, d, a, d, c]
    return triangles


def material(kind):
    if kind == "terrain":
        textures = [("Shader", "res://assets/textures/world_terrain.gdshader", "1_shader"),
                    ("Texture2D", f"res://assets/textures/{REGION}_height.png", "2_height_map"),
                    ("Texture2D", f"res://assets/textures/{REGION}_ground.png", "3_ground_map"),
                    ("Texture2D", "res://assets/textures/tex_grass.png", "5_grass_texture"),
                    ("Texture2D", "res://assets/textures/tex_grass_dark.png", "6_forest_texture"),
                    ("Texture2D", "res://assets/textures/tex_dirt.png", "7_road_texture"),
                    ("Texture2D", "res://assets/textures/tex_sand.png", "8_sand_texture"),
                    ("Texture2D", "res://assets/textures/tex_rock.png", "9_rock_texture"),
                    ("Texture2D", "res://assets/textures/tex_snow.png", "10_snow_texture")]
        params = ["height_map", "ground_map", "edge_noise", "grass_texture", "forest_texture", "road_texture",
                  "sand_texture", "rock_texture", "snow_texture"]
    else:
        textures = [("Shader", "res://assets/textures/world_sea.gdshader", "1_shader"),
                    ("Texture2D", f"res://assets/textures/{REGION}_height.png", "2_height_map")]
        params = ["height_map", "noise_texture"]
    lines = ['[gd_resource type="ShaderMaterial" format=3]', ""]
    lines += [f'[ext_resource type="{k}" path="{p}" id="{i}"]' for k, p, i in textures]
    lines += ["", '[sub_resource type="FastNoiseLite" id="FastNoiseLite_a"]', "frequency = 0.03", "",
              '[sub_resource type="NoiseTexture2D" id="NoiseTexture2D_a"]', "width = 256", "height = 256",
              "seamless = true", 'noise = SubResource("FastNoiseLite_a")', "", "[resource]",
              'shader = ExtResource("1_shader")']
    resource_ids = {t[2].split("_", 1)[1]: t[2] for t in textures[1:]}
    for param in params:
        if param in ("edge_noise", "noise_texture"):
            lines.append(f'shader_parameter/{param} = SubResource("NoiseTexture2D_a")')
        else:
            lines.append(f'shader_parameter/{param} = ExtResource("{resource_ids[param]}")')
    lines += [f"shader_parameter/map_origin = Vector2({ORIGIN[0]}, {ORIGIN[1]})",
              f"shader_parameter/map_size = Vector2({SIZE[0]}, {SIZE[1]})"]
    name = f"mat_{REGION}_{kind}.tres"
    open(TEXTURES + name, "w", encoding="utf8", newline="\n").write("\n".join(lines) + "\n")


def xf(x, y, z, scale=1.0, yaw=0.0):
    c, s = math.cos(yaw) * scale, math.sin(yaw) * scale
    return "Transform3D(%.4f, 0, %.4f, 0, %.4f, 0, %.4f, 0, %.4f, %.3f, %.3f, %.3f)" % (c, s, scale, -s, c, x, y, z)


P = "res://scenes/world/props/"
# Miniatur tiap kota: (scene, dx, dz, skala, yaw derajat) dengan pemain kembali ke arah +z; diputar
# menurut `return` lokasinya, jadi bangunannya selalu di belakang titik masuk.
MINIATURES = {
    # Eastwatch: sungai tepat di belakang titik masuk, jadi miniaturnya di kedua sisi.
    "ford": [("WatchTower", -2.4, -0.6, 0.32, 0), ("Tent", 2.4, -0.4, 0.3, 0), ("Rowboat", 0.0, -3.2, 0.36, 90)],
    "hollow": [("AncientTree", 0.0, -3.6, 0.3, 0), ("ElfHouse", -2.6, -2.0, 0.32, 0), ("ElfHouse", 2.6, -2.2, 0.32, 0)],
    "port": [("Warehouse", -2.6, -2.4, 0.32, 0), ("Tavern", 2.4, -2.6, 0.3, 0), ("HouseSlate", 0.0, -3.6, 0.3, 0)],
    "marsh": [("Tent", -2.6, -1.8, 0.32, 0), ("Tent", 2.4, -1.8, 0.32, 0), ("WatchTower", 0.0, -3.6, 0.3, 0)],
    # Mulut tambangnya tepat di belakang titik masuk, di kaki lereng yang diratakan jalannya, jadi pemain masuk
    # begitu sampai di pintunya.
    "burrow": [("MineEntrance", 0.0, -1.0, 0.42, 0), ("OrePile", -2.0, 0.2, 0.4, 0), ("Minecart", 2.0, 0.4, 0.4, 90)],
    "terrace": [("Windmill", -2.4, -1.5, 0.36, 0), ("HouseSlate", 0.0, -1.2, 0.3, 0), ("Furnace", 2.2, -1.1, 0.36, 0)],
    # Benua Selatan (Chapter 5).
    "gate": [("FortTower", -2.0, -1.2, 0.32, 0), ("FortTower", 2.0, -1.2, 0.32, 0), ("Stall", -3.4, 0.6, 0.34, 0),
             ("Tent", 3.4, 0.4, 0.3, 0)],
    "granary": [("Windmill", -2.6, -1.8, 0.4, 0), ("Warehouse", 2.4, -2.0, 0.34, 0), ("House", 0.0, -2.8, 0.3, 0),
                ("HarvestSheaf", -1.6, 0.4, 0.5, 0), ("HarvestSheaf", 1.7, 0.5, 0.5, 0)],
    "lake": [("House", -2.6, -1.8, 0.3, 0), ("HouseSlate", 2.6, -1.6, 0.3, 0), ("Tree", 0.0, -3.4, 1.1, 0)],
    "caravan": [("Tent", -2.6, -1.4, 0.32, 0), ("Tent", 2.6, -1.4, 0.32, 0), ("Stall", 0.0, -2.4, 0.36, 0),
                ("RuneStand", -1.4, 0.6, 0.4, 0)],
    "forge": [("MineEntrance", 0.0, -1.2, 0.42, 0), ("Furnace", -2.4, -0.6, 0.38, 0), ("Forge", 2.4, -0.6, 0.34, 0)],
    "deep": [("MineEntrance", 0.0, -1.2, 0.46, 0), ("FortTower", -2.4, -0.9, 0.26, 0), ("FortTower", 2.4, -0.9, 0.26, 0)],
    "bay": [("Warehouse", -2.8, -1.6, 0.32, 0), ("Tavern", 2.6, -1.6, 0.3, 0), ("WatchTower", 0.0, -2.4, 0.32, 0)],
    "raven": [("FortKeep", 0.0, -2.0, 0.34, 0), ("FortTower", -2.6, -1.2, 0.34, 0), ("FortTower", 2.6, -1.2, 0.34, 0),
              ("RedMarker", -1.4, 0.4, 0.4, 0)],
    # Dungeon Chapter 5 di luar kotanya.
    "sealed_granary": [("StoneDoorway", 0.0, -0.9, 0.6, 0), ("Warehouse", 0.0, -2.6, 0.3, 0), ("HarvestSheaf", -1.6, -0.2, 0.5, 0),
                       ("Sack", 1.5, -0.2, 0.55, 20)],
    "willow_roots": [("ElderTree", 0.0, -2.5, 0.62, 0), ("StoneDoorway", 0.0, -0.9, 0.55, 0), ("Stump", -1.6, 0.0, 0.5, 0)],
    "waystone_ruins": [("StoneDoorway", 0.0, -0.9, 0.65, 0), ("Waystone", -1.9, -0.7, 0.55, 0), ("Waystone", 1.9, -0.7, 0.55, 0),
                       ("Rock", -1.2, -2.2, 0.8, 30)],
    "first_furnace": [("MineEntrance", 0.0, -1.2, 0.42, 0), ("Furnace", -2.3, -0.6, 0.42, 0), ("Furnace", 2.3, -0.6, 0.42, 0)],
    "bastion": [("FortKeep", 0.0, -1.5, 0.3, 0), ("FortTower", -2.3, -1.1, 0.3, 0), ("FortTower", 2.3, -1.1, 0.3, 0)],
}


class Scene:
    def __init__(self):
        self.ext, self.ids, self.subs, self.nodes = [], {}, [], []

    def res(self, kind, path):
        if path not in self.ids:
            self.ids[path] = path.rsplit("/", 1)[1].split(".")[0].lower()
            self.ext.append(f'[ext_resource type="{kind}" path="{path}" id="{self.ids[path]}"]')
        return f'ExtResource("{self.ids[path]}")'

    def sub(self, kind, sid, *props):
        self.subs.append("\n".join([f'[sub_resource type="{kind}" id="{sid}"]', *props]))
        return f'SubResource("{sid}")'

    def node(self, header, *props):
        self.nodes.append("\n".join([header, *props]))

    def text(self):
        return "\n\n".join(["[gd_scene format=3]", "\n".join(self.ext)] + self.subs + self.nodes) + "\n"


def height_at(level, x, z):
    column = int(np.clip((x - ORIGIN[0]) * TEXELS, 0, level.shape[1] - 1))
    row = int(np.clip((z - ORIGIN[1]) * TEXELS, 0, level.shape[0] - 1))
    return float(level[row, column])


def scatter_trees(level, forest, walkable, roads, rng):
    pines, trees = [], []
    keep_clear = [np.array(v["position"]) for v in LAYOUT["locations"].values()]
    for _ in range(4000):
        x = rng.uniform(ORIGIN[0] + 1, ORIGIN[0] + SIZE[0] - 1)
        z = rng.uniform(ORIGIN[1] + 1, ORIGIN[1] + SIZE[1] - 1)
        column, row = int((x - ORIGIN[0]) * TEXELS), int((z - ORIGIN[1]) * TEXELS)
        on_slope = 0.6 < level[row, column] < 3.2
        if not (forest[row, column] or on_slope) or roads[row, column] < 1.6:
            continue
        if any(np.hypot(x - p[0], z - p[1]) < 5.5 for p in keep_clear):
            continue
        if on_slope and rng.random() > 0.35:
            continue
        scale = rng.uniform(0.8, 1.15)
        yaw = rng.uniform(0, math.tau)
        c, s = math.cos(yaw) * scale, math.sin(yaw) * scale
        entry = "%.3f, 0, %.3f, %.3f, 0, %.3f, 0, %.3f, %.3f, 0, %.3f, %.3f" % (
            c, s, x, scale, level[row, column], -s, c, z)
        (pines if on_slope or rng.random() < 0.45 else trees).append(entry)
    return pines, trees


def build_scene(level, forest, walkable, roads):
    s = Scene()
    rng = np.random.default_rng(12)
    root = s.res("PackedScene", "res://scenes/world/FieldBase.tscn")
    terrain = s.res("Material", f"res://assets/textures/mat_{REGION}_terrain.tres")
    sea = s.res("Material", f"res://assets/textures/mat_{REGION}_sea.tres")
    floor = s.sub("BoxShape3D", "Floor", f"size = Vector3({SIZE[0]}, 1, {SIZE[1]})")
    tile = s.sub("PlaneMesh", "Tile", f"material = {terrain}", f"size = Vector2({TILE}, {TILE})",
                 "subdivide_width = 80", "subdivide_depth = 80")
    sea_mesh = s.sub("PlaneMesh", "Sea", f"material = {sea}", f"size = Vector2({SIZE[0]}, {SIZE[1]})")
    edge = s.sub("ConcavePolygonShape3D", "Edge",
                 "data = PackedVector3Array(" + ", ".join(wall_triangles(walkable)) + ")",
                 "backface_collision = true")
    pines, trees = scatter_trees(level, forest, walkable, roads, rng)
    pine_mm = s.sub("MultiMesh", "Pines", "transform_format = 1", f"instance_count = {len(pines)}",
                    f'mesh = {s.res("ArrayMesh", "res://assets/environment/mini_pine.res")}',
                    "buffer = PackedFloat32Array(" + ", ".join(pines) + ")")
    tree_mm = s.sub("MultiMesh", "Trees", "transform_format = 1", f"instance_count = {len(trees)}",
                    f'mesh = {s.res("ArrayMesh", "res://assets/environment/mini_tree.res")}',
                    "buffer = PackedFloat32Array(" + ", ".join(trees) + ")")

    s.node(f'[node name="{LOOK["node"]}" instance={root}]', f'map_id = "{REGION}_map"',
           f'script = {s.res("Script", "res://scripts/world/WorldMapController.gd")}')
    s.node('[node name="WorldEnvironment" type="WorldEnvironment" parent="."]',
           f'script = {s.res("Script", "res://scripts/world/HD2DWorldEnvironment.gd")}',
           f"background_color = Color({LOOK['background']}, 1)", f"ambient_color = Color({LOOK['ambient']}, 1)",
           "ambient_energy = 0.45", f"fog_color = Color({LOOK['fog']}, 1)", "fog_density = 0.006",
           "glow_intensity = 0.6")
    # Mataharinya menyamping seperti peta luar lain (azimut 50, tinggi 48).
    s.node('[node name="Sun" type="DirectionalLight3D" parent="."]',
           "transform = Transform3D(0.6428, 0.5693, -0.5126, 0, 0.6691, 0.7431, 0.766, -0.4777, 0.4301, 0, 12, 0)",
           f"light_color = Color({LOOK['sun']}, 1)", f"light_energy = {LOOK['sun_energy']}", "shadow_enabled = true",
           "shadow_blur = 1.5", "directional_shadow_mode = 2", "directional_shadow_max_distance = 60.0")
    for name in ("Ground", "Walls"):
        s.node(f'[node name="{name}" type="StaticBody3D" parent="."]')
    for name in ("Props", "Actors", "Story"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    start = LAYOUT["locations"][LAYOUT.get("start", "eastern_ford")]
    sx, sz = start["position"][0] + start["return"][0], start["position"][1] + start["return"][1]
    s.node('[node name="Player" parent="."]', f"transform = {xf(sx, 0, sz)}", "miniature_scale = 0.7")
    s.node('[node name="CameraRig" parent="."]', "target_offset = Vector3(0, 0.3, 0)", "distance = 15.0",
           "dof_near_margin = 2.6", "dof_near_transition = 3.0", "dof_far_margin = 4.0",
           "dof_far_transition = 8.0", "dof_blur_amount = 0.16")
    cx, cz = ORIGIN[0] + SIZE[0] / 2, ORIGIN[1] + SIZE[1] / 2
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground"]',
           f"transform = {xf(cx, -0.5, cz)}", f"shape = {floor}")
    index = 0
    for j in range(SIZE[1] // TILE):
        for i in range(SIZE[0] // TILE):
            index += 1
            tx, tz = ORIGIN[0] + TILE * (i + 0.5), ORIGIN[1] + TILE * (j + 0.5)
            s.node(f'[node name="Terrain{index}" type="MeshInstance3D" parent="Ground"]',
                   f"transform = {xf(tx, 0, tz)}", f"custom_aabb = AABB(-16, -1, -16, 32, 11, 32)",
                   f"mesh = {tile}")
    s.node('[node name="Sea" type="MeshInstance3D" parent="Ground"]', f"transform = {xf(cx, -0.12, cz)}",
           "cast_shadow = 0", f"mesh = {sea_mesh}")
    s.node('[node name="TerrainEdge" type="CollisionShape3D" parent="Walls"]', f"shape = {edge}")
    s.node('[node name="Pines" type="MultiMeshInstance3D" parent="Props"]', f"multimesh = {pine_mm}")
    s.node('[node name="Trees" type="MultiMeshInstance3D" parent="Props"]', f"multimesh = {tree_mm}")

    portal = s.res("PackedScene", "res://scenes/world/LocationPortal3D.tscn")
    for location_id, data in LAYOUT["locations"].items():
        px, pz = data["position"]
        rx, rz = data["return"]
        group = "".join(part.title() for part in location_id.split("_")[1:])
        s.node(f'[node name="{group}" type="Node3D" parent="Props"]', f"transform = {xf(px, 0, pz)}")
        # Miniatur di belakang titik masuk: sumbu +z templat diputar ke arah `return`.
        length = math.hypot(rx, rz)
        fx, fz = rx / length, rz / length
        for n, (prop, dx, dz, scale, yaw) in enumerate(MINIATURES[data["props"]]):
            ox, oz = dx * fz + dz * fx, -dx * fx + dz * fz
            y = height_at(level, px + ox, pz + oz)
            s.node(f'[node name="{prop}{n + 1}" parent="Props/{group}" instance={s.res("PackedScene", P + prop + ".tscn")}]',
                   f"transform = {xf(ox, max(0.0, y), oz, scale, math.radians(yaw))}")
        s.node(f'[node name="{group}Portal" parent="Story" instance={portal}]', f"transform = {xf(px, 0, pz)}",
               f'location_id = "{location_id}"', f"return_offset = Vector3({rx}, 0, {rz})")
    s.node('[node name="EncounterManager" type="Node" parent="."]',
           f'script = {s.res("Script", "res://scripts/world/EncounterManager.gd")}')
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           f'script = {s.res("Script", "res://scripts/world/DialogueFacing.gd")}', 'player = NodePath("../../Player")')
    open(SCENE, "w", encoding="utf8", newline="\n").write(s.text())
    print("TULIS", SCENE, "pohon", len(pines) + len(trees))


def check(walkable, roads):
    """Titik masuk, titik kembali, dan seluruh jalan harus bisa diinjak."""
    problems = []
    def ok(x, z):
        return walkable[int((z - ORIGIN[1]) * TEXELS), int((x - ORIGIN[0]) * TEXELS)]
    for location_id, data in LAYOUT["locations"].items():
        px, pz = data["position"]
        rx, rz = data["return"]
        for label, (x, z) in (("masuk", (px, pz)), ("kembali", (px + rx, pz + rz))):
            if not ok(x, z):
                problems.append(f"{location_id}: titik {label} ({x}, {z}) tidak bisa diinjak")
    for n, road in enumerate(ROADS):
        for x, z in road[::3]:
            if not ok(x, z):
                problems.append(f"jalan {n}: ({x:.1f}, {z:.1f}) tidak bisa diinjak")
                break
    return problems


if __name__ == "__main__":
    level, forest, walkable, roads = build_maps()
    material("terrain")
    material("sea")
    build_scene(level, forest, walkable, roads)
    problems = check(walkable, roads)
    for problem in problems:
        print("MASALAH", problem)
    sys.exit(1 if problems else 0)
