"""Mengukir jaringan sungai di peta Central dan membuat gambar layar World Map.

Sumbernya `data/json/rivers.json` dan peta tanpa sungai di `tools/central_base/`, jadi aman dijalankan
berulang kali. Jalankan dari root proyek: python tools/build_central_rivers.py

Hasil: central_height.png, central_ground.png, scenes/world/chapter3/CentralRivers.tscn,
world_view.png, dan world_view_icons.png. `--world-view` hanya menggambar ulang layar World Map
(termasuk Benua Timur dari eastern_height.png bila ada) tanpa mengukir ulang peta Central. Pohon dan rumput yang terkena sungai dibuang dari
CentralMap.tscn; yang sudah dibuang tidak kembali bila alurnya dipindah.
"""
import json
import math
import os
import re
import sys

import numpy as np
from PIL import Image

TEXTURES = "assets/textures/"
BASE = "tools/central_base/"
MAP_SCENE = "scenes/world/chapter3/CentralMap.tscn"
RIVER_SCENE = "scenes/world/chapter3/CentralRivers.tscn"
ORIGIN = (-64.0, -60.0)
TEXELS = 4
BRIDGE_WIDTH = 1.7
# Sama dengan pengodean di world_terrain.gdshader dan world_sea.gdshader.
HEIGHT_RANGE, HEIGHT_ZERO, SHORE_RANGE, SHORE_ZERO = 10.2, 1.0, 12.0, 6.0
# Benda yang dipasang build_scene(); hiasan di sekitarnya dibuang.
PLACED = [(40.3, 0.8), (39.3, 3.4), (-46.6, -4.2), (-2.8, 35.2), (-48.4, -3.9), (-48.0, 1.6)]
# Miniatur Meridian Gate (build_meridian()); hiasan sejauh ini darinya dibuang.
MERIDIAN, MERIDIAN_CLEARANCE = (4.0, 41.6), 3.4
ROAD_CLEARANCE = 1.3

DATA = json.load(open("data/json/rivers.json", encoding="utf8"))


def smooth(points, steps=10):
    """Catmull-Rom, sama dengan Vector2.cubic_interpolate() di WorldViewRules.gd."""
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
    best = np.full(x.shape, 1e9)
    for a, b in zip(points[:-1], points[1:]):
        d = b - a
        t = np.clip(((x - a[0]) * d[0] + (z - a[1]) * d[1]) / max(d @ d, 1e-9), 0, 1)
        best = np.minimum(best, np.hypot(x - a[0] - t * d[0], z - a[1] - t * d[1]))
    return best


LINES = {key: smooth(river["points"]) for key, river in DATA["rivers"].items()}


def river_distance(x, z):
    """Jarak ke tepi sungai; negatif = di air. Lebarnya sedikit berubah-ubah supaya alami."""
    x, z = np.asarray(x, float), np.asarray(z, float)
    wobble = 0.16 * np.sin(x * 0.9 + z * 0.5) + 0.1 * np.sin(z * 1.7 - x * 0.6)
    best = np.full(x.shape, 1e9)
    for key, river in DATA["rivers"].items():
        width = river["half_width"]
        best = np.minimum(best, line_distance(LINES[key], x, z) - width - wobble * min(width, 1))
    return best


def bridge_distance(x, z):
    best = np.full(np.shape(x), 1e9)
    for bridge in DATA["layout"]["bridges"]:
        d = np.array(bridge["direction"], float)
        d /= np.hypot(*d)
        rx, rz = x - bridge["position"][0], z - bridge["position"][1]
        along, across = np.abs(rx * d[0] + rz * d[1]), np.abs(rx * d[1] - rz * d[0])
        best = np.minimum(best, np.maximum(along - bridge["length"] / 2, across - BRIDGE_WIDTH / 2 + 0.08))
    return best


def carve():
    height = np.array(Image.open(BASE + "central_height.png").convert("RGB")).astype(float)
    ground = np.array(Image.open(BASE + "central_ground.png").convert("RGBA")).astype(float)
    rows, columns = height.shape[:2]
    x, z = np.meshgrid(ORIGIN[0] + (np.arange(columns) + 0.5) / TEXELS,
                       ORIGIN[1] + (np.arange(rows) + 0.5) / TEXELS)
    distance = river_distance(x, z)
    near = distance < 8
    level = height[..., 0] / 255 * HEIGHT_RANGE - HEIGHT_ZERO
    bed = -np.clip(-distance / 0.7, 0, 1)
    # Di pegunungan sungai mengalir di ngarai yang dindingnya naik menjauhi air.
    bank = np.clip(distance - 0.5, 0, None) * 1.7
    level = np.minimum(level, np.where(distance < 0, bed, bank))
    shore = np.minimum(height[..., 1] / 255 * SHORE_RANGE - SHORE_ZERO, distance)
    height[..., 0] = np.where(near, np.round((level + HEIGHT_ZERO) / HEIGHT_RANGE * 255), height[..., 0])
    height[..., 1] = np.where(near, np.round((shore + SHORE_ZERO) / SHORE_RANGE * 255), height[..., 1])
    sand = np.clip(1.25 - distance / 0.55, 0, 1) * 255
    # Jalan tambahan yang tidak ada di peta asalnya, mis. ke Meridian Gate (`layout.roads`).
    for road in DATA["layout"].get("roads", []):
        reach = line_distance(smooth(road["points"]), x, z) - road["half_width"]
        reach += 0.14 * np.sin(x * 1.3 + z * 0.7)
        paint = np.clip(0.5 - reach / 0.5, 0, 1) * 235
        ground[..., 0] = np.maximum(ground[..., 0], paint)
        ground[..., 2] = np.minimum(ground[..., 2], 255 - paint)
    ground[..., 1] = np.maximum(ground[..., 1], sand)
    ground[..., 2] = np.minimum(ground[..., 2], 255 - sand)
    Image.fromarray(height.clip(0, 255).astype(np.uint8)).save(TEXTURES + "central_height.png")
    Image.fromarray(ground.clip(0, 255).astype(np.uint8)).save(TEXTURES + "central_ground.png")
    return height, ground


def wall_triangles(original):
    """Dinding tepi sungai dengan celah di jembatan (marching squares di petak 0,25 unit)."""
    step = 0.25
    xs, zs = np.arange(-63.5, 63.6, step), np.arange(-59.5, 51.6, step)
    gx, gz = np.meshgrid(xs, zs)
    field = np.maximum(river_distance(gx, gz) - 0.12, -bridge_distance(gx, gz))
    triangles = []
    for j, i in zip(*np.nonzero(np.abs(field[:-1, :-1]) < 1.0)):
        corners = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)]
        cut = []
        for (a, b), (c, d) in zip(corners, corners[1:] + corners[:1]):
            v, w = field[b, a], field[d, c]
            if (v < 0) != (w < 0):
                t = v / (v - w)
                cut.append((xs[a] + (xs[c] - xs[a]) * t, zs[b] + (zs[d] - zs[b]) * t))
        for p, q in zip(cut[::2], cut[1::2]):
            column = int((p[0] - ORIGIN[0]) * TEXELS)
            row = int((p[1] - ORIGIN[1]) * TEXELS)
            in_lake = original[row, column, 1] / 255 * SHORE_RANGE - SHORE_ZERO < -0.4
            is_mountain = original[row, column, 0] > 60
            if in_lake or is_mountain or p == q:
                continue
            a, b = "%.2f, 0, %.2f" % p, "%.2f, 0, %.2f" % q
            c, d = "%.2f, 2.5, %.2f" % p, "%.2f, 2.5, %.2f" % q
            triangles += [a, b, d, a, d, c]
    return triangles


def transform(x, y, z, scale=1.0, yaw=0.0):
    c, s = math.cos(yaw) * scale, math.sin(yaw) * scale
    return "transform = Transform3D(%.4f, 0, %.4f, 0, %.4f, 0, %.4f, 0, %.4f, %.3f, %.3f, %.3f)" % (
        c, s, scale, -s, c, x, y, z)


class Scene:
    def __init__(self):
        self.resources, self.subs, self.nodes = [], [], []

    def ext(self, kind, path, key):
        self.resources.append('[ext_resource type="%s" path="res://%s" id="%s"]' % (kind, path, key))

    def mesh(self, kind, key, material, body):
        self.subs.append('[sub_resource type="%s" id="%s"]\nmaterial = ExtResource("%s")\n%s\n'
                         % (kind, key, material, body))

    def node(self, name, parent, place="", extra="", kind="MeshInstance3D", instance=""):
        if instance:
            head = '[node name="%s" parent="%s" instance=ExtResource("%s")]' % (name, parent, instance)
        else:
            head = '[node name="%s" type="%s" parent="%s"]' % (name, kind, parent)
        self.nodes.append("\n".join(part for part in [head, place, extra] if part) + "\n")


def build_meridian(s):
    """Miniatur dan titik masuk Meridian Gate di ujung selatan Central (`central_meridian`)."""
    for key in ("NorthGate", "FortWall", "FortTower", "Tent", "Stall"):
        s.ext("PackedScene", "scenes/world/props/%s.tscn" % key, "south_" + key.lower())
    s.node("Meridian", ".", transform(MERIDIAN[0], 0, MERIDIAN[1]), kind="Node3D")
    for n, (key, x, z, scale, yaw) in enumerate([
            ("NorthGate", 0, 1.0, 0.42, 0), ("FortWall", -2.2, 1.0, 0.4, 0), ("FortWall", 2.2, 1.0, 0.4, 0),
            ("FortTower", -3.7, 0.9, 0.34, 0), ("FortTower", 3.7, 0.9, 0.34, 0),
            ("Tent", -2.4, -0.8, 0.36, 0.5), ("Stall", 2.5, -0.7, 0.36, 0)]):
        s.node("Piece%d" % n, "Meridian", transform(x, 0, z, scale, yaw), instance="south_" + key.lower())
    s.node("MeridianPortal", "Meridian", transform(0, 0, 0),
           'location_id = "central_meridian"\nreturn_offset = Vector3(0, 0, -1.8)', instance="portal")


def build_scene(triangles):
    s = Scene()
    for key, path in {
            "rowboat": "props/Rowboat", "ship": "props/Ship", "rock": "props/Rock", "log": "props/FallenLog",
            "tower": "props/WatchTower", "lamp": "props/Lamp", "crate": "props/Crate",
            "sign": "WorldSignpost", "portal": "LocationPortal3D"}.items():
        s.ext("PackedScene", "scenes/world/%s.tscn" % path, key)
    s.ext("Material", "assets/textures/mat_planks.tres", "planks")
    s.ext("Material", "assets/textures/mat_wood.tres", "wood")
    s.ext("Material", "assets/textures/mat_black_hull.tres", "iron")
    s.ext("Script", "scripts/world/FlagVisibility.gd", "flag")
    s.subs.append('[sub_resource type="ConcavePolygonShape3D" id="banks"]\nbackface_collision = true\n'
                  'data = PackedVector3Array(%s)\n'
                  % ", ".join(triangles))
    s.subs.append('[sub_resource type="BoxShape3D" id="post_shape"]\nsize = Vector3(0.3, 1, 0.3)\n')
    s.mesh("BoxMesh", "post", "wood", "size = Vector3(0.09, 0.95, 0.09)")
    s.mesh("BoxMesh", "pier", "planks", "size = Vector3(0.9, 0.08, 2)")
    s.mesh("CylinderMesh", "pile", "wood",
           "top_radius = 0.05\nbottom_radius = 0.06\nheight = 0.9\nradial_segments = 8")
    s.mesh("TorusMesh", "link", "iron", "inner_radius = 0.07\nouter_radius = 0.14\nrings = 10\nring_segments = 6")
    s.mesh("CylinderMesh", "boom", "wood",
           "top_radius = 0.12\nbottom_radius = 0.12\nheight = 0.8\nradial_segments = 8")
    for name in ["Bridges", "Docks", "Barriers"]:
        s.node(name, ".", kind="Node3D")
    s.node("Banks", ".", kind="StaticBody3D")
    s.node("Shape", "Banks", "", 'shape = SubResource("banks")', kind="CollisionShape3D")

    for bridge in DATA["layout"]["bridges"]:
        name, (x, z), length = bridge["name"], bridge["position"], bridge["length"]
        parent = "Bridges/" + name
        s.mesh("BoxMesh", "deck_" + name, "planks", "size = Vector3(%s, 0.1, %s)" % (BRIDGE_WIDTH, length))
        s.mesh("BoxMesh", "rail_" + name, "wood", "size = Vector3(0.07, 0.06, %s)" % length)
        s.node(name, "Bridges", transform(x, 0, z, 1, math.atan2(*bridge["direction"])), kind="Node3D")
        s.node("Deck", parent, transform(0, -0.03, 0), 'mesh = SubResource("deck_%s")' % name)
        for side, label in ((-1, "L"), (1, "R")):
            edge = side * (BRIDGE_WIDTH / 2 - 0.05)
            s.node("Rail" + label, parent, transform(edge, 0.42, 0), 'mesh = SubResource("rail_%s")' % name)
            for k in range(4):
                s.node("Post%s%d" % (label, k), parent,
                       transform(edge, 0.02, (k / 3 - 0.5) * (length - 0.2)), 'mesh = SubResource("post")')

    def pier(name, x, z, yaw, boat, boat_place):
        s.node(name, "Docks", transform(x, 0, z, 1, yaw), kind="Node3D")
        parent = "Docks/" + name
        s.node("Deck", parent, transform(0, -0.02, 0.6), 'mesh = SubResource("pier")')
        for k, (px, pz) in enumerate([(-0.48, 0.5), (0.48, 0.5), (-0.48, 1.5), (0.48, 1.5)]):
            s.node("Pile%d" % k, parent, transform(px, -0.15, pz), 'mesh = SubResource("pile")')
        s.node("Boat", parent, boat_place, instance=boat)

    pier("Valenport", 41.0, 0.9, math.radians(80), "rowboat", transform(1.0, -0.1, 1.0, 0.4, 0))
    s.node("Lamp", "Docks", transform(40.6, 0, 2.2, 0.45), instance="lamp")
    s.node("Crate", "Docks", transform(40.5, 0, -0.5, 0.34, 0.4), instance="crate")
    s.node("ValenportDockPortal", "Docks", transform(40.3, 0, 0.8),
           'location_id = "river_dock_valenport"\nreturn_offset = Vector3(-1.6, 0, 0.3)', instance="portal")
    pier("AethelCrown", 4.2, -1.2, math.radians(90), "ship", transform(1.7, -0.1, 2.2, 0.2, 0))

    # Penghalang yang menunggu chapter berikutnya. Hanya tampilan: pemain memang tidak bisa masuk air.
    s.node("EastTowerNorth", "Barriers", transform(-48.4, 0, -3.9, 0.45), instance="tower")
    s.node("EastTowerSouth", "Barriers", transform(-48.0, 0, 1.6, 0.45), instance="tower")
    s.node("EastChain", "Barriers", "", 'script = ExtResource("flag")\nblocked_by_flag = "ch4_river_east_open"',
           kind="Node3D")
    for k in range(13):
        # Mata rantai bergantian tegak dan rebah, melendut di tengah.
        basis = "0, 0, 1, 0, 1, 0, -1, 0, 0" if k % 2 else "0, 1, 0, 0, 0, 1, 1, 0, 0"
        s.node("Link%d" % k, "Barriers/EastChain", "transform = Transform3D(%s, %.2f, %.2f, %.2f)" % (
            basis, -48.2, 0.2 + 0.12 * ((k - 6) / 6) ** 2, -3.0 + k * 0.32), 'mesh = SubResource("link")')
    for k in range(3):
        s.node("Boom%d" % k, "Barriers/EastChain",
               "transform = Transform3D(1, 0, 0, 0, 0, -1, 0, 1, 0, -47.8, -0.02, %.2f)" % (-2.1 + k * 0.95),
               'mesh = SubResource("boom")')
    s.node("SouthJam", "Barriers", "", 'script = ExtResource("flag")\nblocked_by_flag = "ch5_river_south_open"',
           kind="Node3D")
    for k, (kind, x, z, size, yaw) in enumerate([
            ("rock", -6.3, 36.7, 0.62, 0.4), ("rock", -5.1, 37.1, 0.8, 1.9), ("rock", -4.4, 36.4, 0.5, 2.8),
            ("log", -5.5, 35.7, 0.5, 0.3), ("log", -5.0, 36.2, 0.45, -0.5), ("log", -5.7, 37.9, 0.4, 1.0)]):
        s.node("Piece%d" % k, "Barriers/SouthJam", transform(x, -0.12, z, size, yaw), instance=kind)
    for name, sign_id, x, z in [("SignDock", "to_valenport_dock", 39.3, 3.4),
                                ("SignEast", "to_river_east", -46.6, -4.2),
                                ("SignSouth", "to_river_south", -2.8, 35.2)]:
        s.node(name, ".", transform(x, 0, z), 'signpost_id = "%s"' % sign_id, instance="sign")
        s.node(name + "Shape", "Banks", transform(x, 0.5, z), 'shape = SubResource("post_shape")',
               kind="CollisionShape3D")
    build_meridian(s)
    text = "[gd_scene format=3]\n\n" + "\n".join(s.resources) + "\n\n" + "\n".join(s.subs) \
        + '\n[node name="CentralRivers" type="Node3D"]\n\n' + "\n".join(s.nodes)
    open(RIVER_SCENE, "w", encoding="utf8", newline="\n").write(text)


def clear_decor():
    raw = open(MAP_SCENE, encoding="utf8", newline="").read()

    def strip(match):
        count, middle = int(match[1]), match[2]
        values = np.array(match[3].split(","), float).reshape(-1, 12)
        x, z = values[:, 3], values[:, 11]
        keep = (river_distance(x, z) > (0.75 if "mini_" in middle else 0.15)) & (bridge_distance(x, z) > 0.3)
        for dx, dz in PLACED:
            keep &= np.hypot(x - dx, z - dz) > 1.1
        keep &= np.hypot(x - MERIDIAN[0], z - MERIDIAN[1]) > MERIDIAN_CLEARANCE
        for road in DATA["layout"].get("roads", []):
            keep &= line_distance(smooth(road["points"]), x, z) > ROAD_CLEARANCE
        print("hiasan dibuang:", count - keep.sum(), "dari", count)
        if keep.all():
            return match[0]
        numbers = ", ".join("%g" % v for v in values[keep].ravel())
        return "instance_count = %d\n%sbuffer = PackedFloat32Array(%s)" % (keep.sum(), middle, numbers)

    text = re.sub(r"instance_count = (\d+)\n(mesh = [^\n]*\n)buffer = PackedFloat32Array\(([^)]*)\)", strip, raw)
    if "CentralRivers.tscn" not in text:
        text = text.replace("\n\n[sub_resource", '\n[ext_resource type="PackedScene" path="res://%s" id="rivers"]'
                            "\n\n[sub_resource" % RIVER_SCENE, 1)
        text = text.rstrip("\n") + '\n\n[node name="Rivers" parent="." instance=ExtResource("rivers")]\n'
    open(MAP_SCENE, "w", encoding="utf8", newline="").write(text)


# --- Gambar layar World Map ---

def blur(values, radius):
    image = Image.fromarray(values.astype(np.float32))
    size = image.size
    small = image.resize((max(2, int(size[0] / radius)), max(2, int(size[1] / radius))), Image.BOX)
    return np.array(small.resize(size, Image.BICUBIC))


def noise(shape, cell, seed):
    grid = np.random.default_rng(seed).random((int(shape[0] / cell) + 3, int(shape[1] / cell) + 3))
    image = Image.fromarray(grid.astype(np.float32))
    return np.array(image.resize((shape[1], shape[0]), Image.BICUBIC)) - 0.5


def sample(grid, x, z, origin):
    # Piksel paling tepi dilewati: nilainya turun dan meninggalkan garis di sambungan kedua peta.
    column = np.clip(((x - origin[0]) * TEXELS).astype(int), 4, grid.shape[1] - 5)
    row = np.clip(((z - origin[1]) * TEXELS).astype(int), 4, grid.shape[0] - 5)
    return grid[row, column].astype(float)


def paint_world(central_height, central_ground):
    view = json.load(open("data/json/world_view.json", encoding="utf8"))
    ox, oz = view["map"]["origin"]
    width, depth = view["map"]["size"]
    cx, cz = view["regions"]["central_map"]["offset"]
    scale = 4
    shape = (int(depth * scale), int(width * scale))
    x, z = np.meshgrid(ox + (np.arange(shape[1]) + 0.5) / scale, oz + (np.arange(shape[0]) + 0.5) / scale)
    world_height = np.array(Image.open(TEXTURES + "world_height.png").convert("RGB"))
    world_ground = np.array(Image.open(TEXTURES + "world_ground.png").convert("RGBA"))
    warp = noise(shape, 22, 1) * 9 + noise(shape, 9, 2) * 4
    seam = -176
    in_central = (x < seam) & (x >= ORIGIN[0] + cx) & (z > ORIGIN[1] + cz) & (z < 52 + cz)
    in_world = (x >= seam) & (z < 42)
    level = np.full(shape, 8.0)
    level = np.where(in_world, sample(world_height, x, z, (-176, -134))[..., 0] / 255 * 10.2 - 1, level)
    level = np.where(in_central, sample(central_height, x - cx, z - cz, ORIGIN)[..., 0] / 255 * 10.2 - 1, level)
    ground = np.where(in_world[..., None], sample(world_ground, x, z, (-176, -134))[..., :3], 0)
    ground = np.where(in_central[..., None], sample(central_ground, x - cx, z - cz, ORIGIN)[..., :3], ground)
    # Benua Timur (Chapter 4), di kiri Central; petanya dari tools/build_eastern_map.py.
    if "eastern_map" in view["regions"] and os.path.exists(TEXTURES + "eastern_height.png"):
        layout = json.load(open("tools/eastern_map_layout.json", encoding="utf8"))
        ex, ez = view["regions"]["eastern_map"]["offset"]
        eo, es = layout["origin"], layout["size"]
        in_east = ((x < ORIGIN[0] + cx) & (x >= ex + eo[0]) & (x < ex + eo[0] + es[0])
                   & (z >= ez + eo[1]) & (z < ez + eo[1] + es[1]))
        east_height = np.array(Image.open(TEXTURES + "eastern_height.png").convert("RGB"))
        east_ground = np.array(Image.open(TEXTURES + "eastern_ground.png").convert("RGBA"))
        level = np.where(in_east, sample(east_height, x - ex, z - ez, eo)[..., 0] / 255 * 10.2 - 1, level)
        ground = np.where(in_east[..., None], sample(east_ground, x - ex, z - ez, eo)[..., :3], ground)
    # Benua Selatan (Chapter 5), di bawah Central; petanya dari tools/build_eastern_map.py southern.
    if "southern_map" in view["regions"] and os.path.exists(TEXTURES + "southern_height.png"):
        layout = json.load(open("tools/southern_map_layout.json", encoding="utf8"))
        sx, sz = view["regions"]["southern_map"]["offset"]
        so, ss = layout["origin"], layout["size"]
        in_south = ((x >= sx + so[0]) & (x < sx + so[0] + ss[0]) & (z >= sz + so[1]) & (z < sz + so[1] + ss[1]))
        south_height = np.array(Image.open(TEXTURES + "southern_height.png").convert("RGB"))
        south_ground = np.array(Image.open(TEXTURES + "southern_ground.png").convert("RGBA"))
        level = np.where(in_south, sample(south_height, x - sx, z - sz, so)[..., 0] / 255 * 10.2 - 1, level)
        ground = np.where(in_south[..., None], sample(south_ground, x - sx, z - sz, so)[..., :3], ground)
        # Laut di kiri Benua Selatan (di bawah Timur), dengan pantai yang tidak lurus.
        level = np.where((x < sx + so[0] + 2 + warp * 0.5) & (z > 36 + warp * 0.15), -1, level)
        # Pegunungan batas di selatan peta Selatan tidak ikut digambar.
        level = np.where(z > sz + so[1] + ss[1] - 6 + warp * 0.15, -1, level)
    # Laut selatan diteruskan sampai tepi gambar dengan garis pantai yang tidak lurus.
    level = np.where((x >= seam + warp * 0.8 - 3) & (z > 34 + warp * 0.5) & ~in_world, -1, level)
    level = np.where((x > seam - 9 + warp) & (z > 33 + warp * 0.4) & (x < seam + 14), -1, level)
    level = np.where(line_distance(LINES["west"] + np.array([cx, cz]), x, z) < 1.4, -1, level)
    level = np.where(line_distance(smooth(DATA["rivers"]["west"]["sea_route"]), x, z) < 2.2, -1, level)
    south_end = LINES["south"][-1] + np.array([cx, cz])
    level = np.where(line_distance(np.array([south_end - (0, 2), south_end + (0.4, 5)]), x, z) < 1.2, -1, level)

    # Pegunungan di sambungan disamakan tingginya supaya tidak ada garis lurus.
    gap = np.abs(x - seam)
    for edge_z in (ORIGIN[1] + cz, 52 + cz):
        gap = np.where(x < seam, np.minimum(gap, np.abs(z - edge_z)), gap)
    level = np.where(level > 0.45, level + (8 - level) * np.clip(1.3 - gap / 8, 0, 1), level)

    sea = level < -0.1
    coast = blur(sea.astype(float), 10)
    color = np.zeros(shape + (3,))
    color[:] = (205, 187, 136)
    color += (noise(shape, 3, 3) * 0.5 + noise(shape, 14, 4) * 0.8)[..., None] * 16
    forest = (ground[..., 2] > 120) & ~sea
    speckle = noise(shape, 2, 5) > -0.12
    color[forest] = np.where(speckle[forest][:, None], (138, 146, 88), (164, 164, 106))
    rugged = np.clip(level, 0, 6) + (noise(shape, 12, 6) * 7 + noise(shape, 5, 7) * 3.2) * (level > 0.5)
    slope = np.roll(rugged, 1, 1) - np.roll(rugged, -1, 1) + np.roll(rugged, 1, 0) - np.roll(rugged, -1, 0)
    shade = np.round(np.clip(0.5 - slope * 0.32, 0, 1) * 5) / 5
    rock = np.array((118, 98, 78)) + (np.array((206, 184, 148)) - (118, 98, 78)) * shade[..., None]
    rock[(rugged > 7.6) & (shade > 0.5)] = (232, 226, 210)
    mountain = level > 0.45
    color[mountain] = rock[mountain]
    color[(ground[..., 0] > 110) & ~sea] = (142, 96, 58)
    for points in view["map"]["extra_roads"]:
        # Jalan penghubung di antara dua potongan peta.
        color[(line_distance(smooth(points), x, z) < 0.65) & ~sea] = (142, 96, 58)
    depth_tone = np.round(np.clip((coast - 0.5) * 2, 0, 1) * 4) / 4
    water = np.array((112, 160, 168)) + (np.array((58, 96, 122)) - (112, 160, 168)) * depth_tone[..., None]
    ripple = (noise(shape, 2, 8) > 0.1) & (np.sin(z * 2.4 + noise(shape, 16, 9) * 8) > 0.9)
    water[ripple] += 12
    color[sea] = water[sea]
    edge = ~sea & (np.roll(sea, 1, 0) | np.roll(sea, -1, 0) | np.roll(sea, 1, 1) | np.roll(sea, -1, 1))
    color[edge] = (92, 74, 56)
    for bridge in DATA["layout"]["bridges"]:
        bx, bz = bridge["position"][0] + cx, bridge["position"][1] + cz
        d = np.array(bridge["direction"], float) / np.hypot(*bridge["direction"])
        along = np.abs((x - bx) * d[0] + (z - bz) * d[1])
        across = np.abs((x - bx) * d[1] - (z - bz) * d[0])
        color[(along < 2.2) & (across < 0.95)] = (74, 48, 32)
        color[(along < 2.0) & (across < 0.6)] = (196, 152, 98)
    Image.fromarray(color.clip(0, 255).astype(np.uint8)).save(TEXTURES + "world_view.png")


# 12 x 12 piksel; # garis tepi, warna lain menurut PALETTE. Urutannya = `icon_order` di world_view.json.
ICONS = {
    "town": ["............", ".....##.....", "....#rr#....", "...#rrrr#.#.", "..#rrrrrr#r#", ".#rrrrrrrr#r",
             "#####ww#####", ".#wwwwwwww#.", ".#wyywwddw#.", ".#wyywwddw#.", ".#wwwwwddw#.", ".##########."],
    "fort": ["............", "##.##..##.##", "#g#g####g#g#", "#gggggggggg#", ".##########.", ".#gggggggg#.",
             ".#gyggggyg#.", ".#gggddggg#.", ".#ggddddgg#.", ".#ggddddgg#.", ".#ggddddgg#.", ".##########."],
    "castle": [".....#rr....", ".....#rrr...", "#.#..#...#.#", "#b#.###..#b#", "#b##bbb###b#", "#bbbbbbbbbb#",
               "#byb#bb#byb#", "#bbbbbbbbbb#", "#bbbbddbbbb#", "#yybddddbyy#", "#bbbddddbbb#", "############"],
    "dock": [".....##.....", "....#ww#....", "....#ww#....", ".....##.....", "..########..", "..########..",
             ".....##.....", "#....##....#", "##...##...##", ".##..##..##.", "..########..", "....####...."],
    "forest": ["............", ".....##.....", "....#ff#....", "...#ffff#...", "...#ffff#...", "..#ffffff#..",
               ".#ffffffff#.", ".#ffffffff#.", "..########..", ".....dd.....", ".....dd.....", "............"],
    "pass": ["............", "....#.......", "...#w#......", "...#w#..#...", "..#wwg##w#..", "..#wgg#wwg#.",
             ".#ggggg#gg#.", ".#gggggg#gg#", "#ggggggg#gg#", "#gggggggg#g#", "############", "............"],
    "player": ["............", ".##########.", ".#yyyyyyyy#.", ".#yrrrrrry#.", ".#yrrrrrry#.", "..#yrrrry#..",
               "..#yrrrry#..", "...#yrry#...", "...#yrry#...", "....#yy#....", "....#yy#....", ".....##....."],
}
PALETTE = {"#": (44, 30, 26), "r": (186, 62, 46), "w": (240, 224, 188), "y": (250, 204, 92), "d": (98, 62, 40),
           "g": (164, 160, 154), "b": (112, 138, 190), "f": (84, 124, 70)}


def paint_icons():
    sheet = Image.new("RGBA", (12 * len(ICONS), 12))
    for index, rows in enumerate(ICONS.values()):
        for y, row in enumerate(rows):
            for x, key in enumerate(row):
                if key != ".":
                    sheet.putpixel((index * 12 + x, y), PALETTE[key] + (255,))
    sheet.save(TEXTURES + "world_view_icons.png")


if __name__ == "__main__":
    if "--world-view" in sys.argv:
        # Hanya gambar layar World Map, dari peta yang sudah diukir (mis. setelah build_eastern_map.py).
        paint_world(np.array(Image.open(TEXTURES + "central_height.png").convert("RGB")),
                    np.array(Image.open(TEXTURES + "central_ground.png").convert("RGBA")))
        paint_icons()
        sys.exit(0)
    original_height = np.array(Image.open(BASE + "central_height.png").convert("RGB"))
    new_height, new_ground = carve()
    build_scene(wall_triangles(original_height))
    clear_decor()
    paint_world(new_height, new_ground)
    paint_icons()
