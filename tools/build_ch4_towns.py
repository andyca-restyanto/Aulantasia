"""Membuat enam kota Timur Chapter 4 beserta interiornya, mengikuti standar kota Chapter 3.

Jalankan dari root proyek: python tools/build_ch4_towns.py
Data warga, toko, dan dialognya ada di data/json (npcs.json, shops.json, ambient_npcs.json, maps.json);
posisi pintu dan titik kembali di sini harus sama dengan `spawns` kota itu di maps.json
(dicek oleh `spawns_for()` yang dipakai juga untuk menulis maps.json).

Tata letak baku (58 x 36,5 unit, x -30..28, z -13,5..23), tiga jalan sejajar:
- Deret fasilitas di utara (pusat z -9), menghadap Jalan Utara (z -5,4).
- Jalan Utama (z 2,6) dari barat sampai gerbang timur (WorldExit, x 29,6) ke Peta Benua Timur.
- Deret lima rumah (pusat z 9,4), pintunya ke Jalan Selatan (z 12,8).
- Tiga jalan penghubung utara-selatan (x -24,5, -3, 19), lalu taman atau dermaga di selatan.
"""
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from build_ch4_scenes import Scene, xf, prop, patch, land, water, P  # noqa: E402

ROOT = Path(".")
OUT = ROOT / "scenes/world/chapter4"
INTERIORS = OUT / "interiors"

NORTH_ROW_Z, NORTH_STREET_Z = -9.0, -5.4
MAIN_STREET_Z = 2.6
HOME_ROW_Z, SOUTH_STREET_Z = 9.4, 12.8
WEST, EAST, NORTH, SOUTH = -30.0, 28.0, -13.5, 23.0
FACILITY_SLOTS = [-22.0, -13.0, -4.0, 5.0, 14.0, 23.0]
HOME_SLOTS = [-19.0, -11.0, 5.0, 12.5, 24.0]
CONNECTORS = [-24.5, -3.0, 19.0]
WORLD_SPAWN = (25.4, 0.0, MAIN_STREET_Z)

# Bangunan tiap fasilitas: (prop, letak pintu relatif ke pusat bangunan).
BUILDINGS = {
    "inn": ("Tavern", (0.0, 1.88)),
    "item_shop": ("ShopItem", (-0.6, 1.37)),
    "armor_shop": ("ShopArmor", (-0.6, 1.37)),
    "rune_shop": ("ShopRune", (-0.6, 1.37)),
    "smithy": ("Forge", (0.0, 1.92)),
}
HOME_DOOR = (-0.8, 1.62)
SUFFIX = {"inn": "Inn", "item_shop": "ItemShop", "armor_shop": "ArmorShop", "rune_shop": "RuneShop",
          "smithy": "Smithy"}

# Tema tiap kota. `facilities`: (slot, jenis); slot tanpa fasilitas diisi `landmark` atau dibiarkan kosong.
TOWNS = {
    "hollow": {
        "scene": "OakhavenHollow", "map_id": "eastern_hollow", "location": "eastern_hollow",
        # Kedatangan pertama lewat HollowRoad.tscn (palang tenda, `from_road`). Sejak `ch4_hollow_arrived`
        # lokasi peta langsung ke gerbang timur (`from_world`), dan gerbang itu kembali ke peta seperti kota lain.
        "entry_spawns": ["from_world", "from_road"],
        "facilities": [(1, "inn"), (2, "item_shop"), (4, "rune_shop")],
        "homes": ["acorn", "ropewalker", "herbalist", "woodcarver", "beekeeper"],
        "land": "res://assets/textures/mat_grass_dark.tres", "street": "res://assets/textures/mat_patch_dirt.tres",
        "boundary": ("Bush", 1.3, ["Tree", "Pine"]),
        "sun": ("Color(1, 0.84, 0.64, 1)", 1.3), "ambient": "Color(0.66, 0.74, 0.66, 1)",
        "background": "Color(0.7, 0.78, 0.66, 1)", "fog": "Color(0.78, 0.84, 0.7, 1)",
        "decor": [("AncientTree", -12, 18.6, 0, 1.0), ("AncientTree", 13, 18.4, 40, 0.9), ("ElfHouse", 1.0, 19.0, 0, 0.8),
                  ("Tent", 24.0, -9.0, 0, 1.0), ("RedMarker", 21.6, -7.4, 0, 1.0), ("Stump", -27.0, 17.0, 0, 1.0),
                  ("LogPile", -28.0, -9.0, 0, 1.0), ("Well", -9.0, 5.9, 0, 0.8), ("FallenLog", 24.0, 18.0, 20, 1.0)],
    },
    "brineport": {
        "scene": "Brineport", "map_id": "eastern_brineport", "location": "eastern_brineport",
        "entry_spawns": ["from_world", "from_harbor"],
        "facilities": [(0, "inn"), (1, "item_shop"), (2, "armor_shop"), (3, "rune_shop"), (4, "smithy")],
        "landmark": (5, "Warehouse", 0.0),
        "homes": ["netmender", "saltclerk", "dockhand", "widow", "cooper"],
        "land": "res://assets/textures/mat_sand.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("Fence", 2.0, ["Pine"]),
        "sun": ("Color(0.96, 0.88, 0.78, 1)", 1.2), "ambient": "Color(0.72, 0.76, 0.84, 1)",
        "background": "Color(0.7, 0.76, 0.8, 1)", "fog": "Color(0.8, 0.84, 0.88, 1)", "fog_density": 0.014,
        "harbor": True,
        "decor": [("Crate", -27.0, 16.2, 0, 1.0), ("Barrel", -26.0, 16.4, 0, 1.0), ("FishingNet", -14.0, 16.0, 0, 1.0),
                  ("Sack", 8.6, 16.2, 0, 1.0), ("Crate", 10.0, 16.0, 30, 1.0), ("Barrel", 24.0, 16.3, 0, 1.0),
                  ("Stall", -9.0, 5.8, 0, 1.0), ("Stall", 9.0, 5.8, 0, 1.0)],
    },
    "howlfen": {
        "scene": "Howlfen", "map_id": "eastern_howlfen", "location": "eastern_howlfen",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (3, "item_shop")],
        "homes": ["moonwatcher", "reedcutter", "packmother", "drummer", "frogcatcher"],
        "land": "res://assets/textures/mat_grass_dark.tres", "street": "res://assets/textures/mat_planks.tres",
        "boundary": ("Bush", 1.3, ["Pine", "Tree"]),
        "sun": ("Color(0.62, 0.7, 0.96, 1)", 0.8), "ambient": "Color(0.52, 0.58, 0.82, 1)",
        "background": "Color(0.08, 0.1, 0.2, 1)", "fog": "Color(0.26, 0.32, 0.46, 1)", "fog_density": 0.016,
        "night": True,
        "ponds": [(-14.0, 18.5, 7.0, 3.2), (12.0, 18.5, 8.0, 3.0), (-26.0, -9.0, 4.0, 3.0)],
        "decor": [("Rock", -2.0, 17.2, 0, 1.2), ("Rock", 2.0, 19.6, 60, 1.0), ("Rock", -4.4, 20.2, 120, 1.1),
                  ("Rock", 0.0, 15.6, 200, 0.9), ("Campfire", -1.0, 18.2, 0, 1.0), ("WatchTower", 23.0, -9.0, 0, 1.0),
                  ("Stump", 5.0, -9.0, 0, 1.0), ("Lamp", -9.0, 0.4, 0, 1.0), ("Lamp", 9.0, 0.4, 0, 1.0),
                  ("Lamp", -9.0, 11.2, 0, 1.0), ("Lamp", 17.0, 11.2, 0, 1.0)],
    },
    "burrowdeep": {
        "scene": "Burrowdeep", "map_id": "eastern_burrowdeep", "location": "eastern_burrowdeep",
        "entry_spawns": ["from_world"],
        "facilities": [(0, "item_shop"), (1, "armor_shop"), (2, "rune_shop"), (4, "smithy")],
        "landmark": (5, "MineEntrance", 0.0),
        "homes": ["tallyclerk", "blaster", "goggler", "lampwright", "tunnelcook"],
        "land": "res://assets/textures/mat_cave.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("CaveRock", 2.8, ["CaveCliff"]),
        "sun": ("Color(1, 0.78, 0.54, 1)", 0.9), "ambient": "Color(0.66, 0.56, 0.48, 1)",
        "background": "Color(0.06, 0.05, 0.05, 1)", "fog": "Color(0.2, 0.15, 0.12, 1)", "fog_density": 0.02,
        "decor": [("LightShaft", -12.0, 2.6, 0, 1.0), ("LightShaft", 10.0, 2.6, 0, 1.0), ("LightShaft", 0.0, 18.0, 0, 1.0),
                  ("OrePile", -27.0, 17.0, 0, 1.0), ("Minecart", -20.0, 18.0, 90, 1.0), ("Furnace", 8.0, 18.5, 0, 1.0),
                  ("Crystal", 14.0, 19.0, 0, 1.0), ("Crystal", -6.0, 19.5, 40, 0.8), ("Torch", -9.0, 5.6, 0, 1.0),
                  ("Torch", 9.0, 5.6, 0, 1.0), ("Torch", -9.0, -0.4, 0, 1.0), ("Torch", 9.0, -0.4, 0, 1.0),
                  ("Stall", -9.0, 18.6, 0, 1.0), ("Stall", 24.0, 18.0, 0, 1.0)],
    },
    "sunscar": {
        "scene": "SunscarTerrace", "map_id": "eastern_sunscar", "location": "eastern_sunscar",
        "entry_spawns": ["from_world", "from_harbor"],
        "facilities": [(0, "inn"), (1, "item_shop"), (3, "rune_shop"), (4, "smithy")],
        "landmark": (2, "VillageHall", 0.0),
        "homes": ["saltraker", "glassblower", "sunpriest", "potter", "lensgrinder"],
        "land": "res://assets/textures/mat_sand.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 4.0, ["Pine"]),
        "sun": ("Color(1, 0.8, 0.56, 1)", 1.6), "ambient": "Color(0.86, 0.76, 0.66, 1)",
        "background": "Color(0.92, 0.78, 0.62, 1)", "fog": "Color(0.96, 0.84, 0.7, 1)",
        "harbor": True,
        "ponds": [(-16.0, 18.6, 9.0, 2.6), (3.0, 18.6, 9.0, 2.6)],
        "decor": [("Windmill", 24.0, -9.0, 0, 0.8), ("Furnace", -27.5, 16.5, 0, 1.0), ("Crystal", -9.0, 5.8, 0, 0.8),
                  ("Crystal", 9.0, 5.8, 30, 0.8), ("Sack", 16.0, 16.2, 0, 1.0), ("Sack", 16.8, 16.4, 30, 1.0)],
    },
    "dawnspire": {
        "scene": "DawnspireBastion", "map_id": "eastern_dawnspire", "location": "eastern_dawnspire",
        "entry_spawns": ["from_world"],
        "facilities": [(0, "inn"), (1, "item_shop"), (2, "armor_shop"), (4, "rune_shop")],
        "landmark": (3, "VillageHall", 0.0),
        "homes": ["clerk", "veteran", "seamstress", "courier", "glazier"],
        "land": "res://assets/textures/mat_grass.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 4.0, ["Pine"]),
        "sun": ("Color(1, 0.82, 0.62, 1)", 1.45), "ambient": "Color(0.78, 0.74, 0.78, 1)",
        "background": "Color(0.86, 0.76, 0.68, 1)", "fog": "Color(0.92, 0.82, 0.72, 1)",
        "decor": [("FortKeep", -6.0, 18.8, 0, 1.0), ("FortTower", -24.0, 18.6, 0, 1.0), ("FortTower", 15.0, 18.6, 0, 1.0),
                  ("FortTower", 24.0, -9.0, 0, 0.9), ("Lamp", -9.0, 0.4, 0, 1.0), ("Lamp", 9.0, 0.4, 0, 1.0),
                  ("Lamp", -9.0, 5.0, 0, 1.0), ("Lamp", 9.0, 5.0, 0, 1.0), ("Well", 6.0, 16.4, 0, 1.0)],
    },
}

# Perabot interior per jenis (prop, x, z, yaw).
INTERIOR_FURNITURE = {
    "inn": [("Shelf", -2.4, -2.7, 0), ("Hearth", 0.4, -2.6, 0), ("Bed", 3.8, 0.5, 0), ("Bed", 2.4, 0.5, 0)],
    "item_shop": [("Shelf", -3.0, -2.7, 0), ("Shelf", -1.3, -2.7, 0), ("Sack", 1.7, -2.5, 0), ("Barrel", -4.0, 0.5, 0)],
    "armor_shop": [("ArmorStand", -3.2, -2.4, 0), ("ArmorStand", 2.6, -2.4, 0), ("Shelf", -1.4, -2.7, 0),
                   ("Crate", -4.0, 1.8, 0)],
    "rune_shop": [("RuneStand", -3.0, -2.3, 0), ("RuneStand", 2.8, -2.3, 0), ("Shelf", -1.3, -2.7, 0),
                  ("Crystal", -4.0, 1.6, 0)],
    "smithy": [("Furnace", -2.4, -2.2, 0), ("Anvil", 1.6, -1.4, 0), ("OrePile", 3.6, 1.9, 40), ("Barrel", -4.0, -2.4, 0)],
    "home": [("Hearth", -2.1, -2.6, 0), ("Bed", -3.8, -1.7, 0), ("Table", -2.8, 1.2, 0), ("Stool", -1.6, 1.2, 0),
             ("Barrel", 4.0, 0.9, 0)],
}
# Inn dengan meja tamu: pengunjung duduk di kursi menghadap kamera (lihat towns.{map_id}_inn di ambient_npcs.json).
INN_TABLE = (-2.6, 1.7)
INN_CHAIRS = [(-3.2, 0.96), (-2.0, 0.96)]


def land_with_holes(s, x, z, w, d, holes, material):
    """Tanah berupa beberapa kotak yang menyisakan lubang air (kotak tanah menutupi permukaan air)."""
    xs = sorted({x - w / 2, x + w / 2, *[hx - hw / 2 for hx, _, hw, _ in holes], *[hx + hw / 2 for hx, _, hw, _ in holes]})
    zs = sorted({z - d / 2, z + d / 2, *[hz - hd / 2 for _, hz, _, hd in holes], *[hz + hd / 2 for _, hz, _, hd in holes]})
    count = 0
    for x0, x1 in zip(xs, xs[1:]):
        for z0, z1 in zip(zs, zs[1:]):
            cx, cz = (x0 + x1) / 2, (z0 + z1) / 2
            if any(abs(cx - hx) < hw / 2 and abs(cz - hz) < hd / 2 for hx, hz, hw, hd in holes):
                continue
            count += 1
            land(s, f"Land{count}", round(cx, 3), round(cz, 3), round(x1 - x0, 3), round(z1 - z0, 3), material=material)


def facility_door(kind, slot):
    building, (dx, dz) = BUILDINGS[kind]
    return FACILITY_SLOTS[slot] + dx, NORTH_ROW_Z + dz


def home_door(index):
    return HOME_SLOTS[index] + HOME_DOOR[0], HOME_ROW_Z + HOME_DOOR[1]


def spawns_for(town):
    """Titik kembali tiap pintu (1 unit di depan pintunya), sama dengan `spawns` di maps.json."""
    data = TOWNS[town]
    spawns = {spawn: [WORLD_SPAWN[0], 0, WORLD_SPAWN[2]] for spawn in data["entry_spawns"]}
    if data.get("harbor"):
        spawns["from_harbor"] = [-4.0, 0, 14.6]
    for slot, kind in data["facilities"]:
        x, z = facility_door(kind, slot)
        spawns[f"from_{kind}"] = [round(x, 2), 0, round(z + 1.0, 2)]
    for index, home in enumerate(data["homes"]):
        x, z = home_door(index)
        spawns[f"from_{home}_home"] = [round(x, 2), 0, round(z + 1.0, 2)]
    return spawns


def interior_path(town, kind, home=""):
    name = TOWNS[town]["scene"] + (home.title() + "Home" if kind == "home" else SUFFIX[kind])
    return f"res://scenes/world/chapter4/interiors/{name}.tscn", name


def interior_map_id(town, kind, home=""):
    base = TOWNS[town]["map_id"]
    return f"{base}_{home}_home" if kind == "home" else f"{base}_{kind}"


def build_town(town):
    data = TOWNS[town]
    s = Scene()
    rng = random.Random(hash(town) & 0xFFFF)
    s.node(f'[node name="{data["scene"]}" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id=f'"{data["map_id"]}"')
    sun_color, sun_energy = data["sun"]
    s.node('[node name="WorldEnvironment" type="WorldEnvironment" parent="."]',
           script=s.res("Script", "res://scripts/world/HD2DWorldEnvironment.gd"),
           background_color=data["background"], ambient_color=data["ambient"],
           ambient_energy=0.7 if data.get("night") or town == "burrowdeep" else 0.46, fog_color=data["fog"],
           fog_density=data.get("fog_density", 0.008), glow_intensity=0.6)
    s.node('[node name="Sun" type="DirectionalLight3D" parent="."]',
           transform="Transform3D(0.6428, 0.5693, -0.5126, 0, 0.6691, 0.7431, 0.766, -0.4777, 0.4301, 0, 12, 0)",
           light_color=sun_color, light_energy=sun_energy, shadow_enabled="true", shadow_blur=1.5,
           directional_shadow_mode=2, directional_shadow_max_distance="60.0")
    s.node('[node name="Ground" type="StaticBody3D" parent="."]')
    for name in ("Props", "Actors", "Story"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    s.node('[node name="Walls" type="StaticBody3D" parent="."]')
    s.node('[node name="Boundary" type="Node3D" parent="."]')
    s.node('[node name="Player" parent="."]', transform=xf(*WORLD_SPAWN))

    floor = s.sub("BoxShape3D", "FloorShape", size="Vector3(160, 1, 120)")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground"]',
           transform=xf(0, -0.5, 4), shape=floor)
    holes = list(data.get("ponds", []))
    if data.get("harbor"):
        holes.append((-1.0, 22.5 + 25.0, 66.0, 59.0))
    land_with_holes(s, -1, 4, 120, 90, holes, data["land"])
    street = data["street"]
    patch(s, "MainStreet", street, -0.5, MAIN_STREET_Z, 63, 3.4)
    patch(s, "NorthStreet", street, -2.0, NORTH_STREET_Z, 54, 2.4, 0.014)
    patch(s, "SouthStreet", street, -2.0, SOUTH_STREET_Z, 54, 2.4, 0.014)
    for n, x in enumerate(CONNECTORS):
        mid, length = (NORTH_STREET_Z + SOUTH_STREET_Z) / 2, SOUTH_STREET_Z - NORTH_STREET_Z
        patch(s, f"Connector{n + 1}", street, x, mid, 2.0, length, 0.018)

    # Air: dermaga di selatan (pelabuhan) atau kolam (rawa, teras garam). Tidak bisa diinjak.
    if data.get("harbor"):
        water(s, "Harbor", -1, 22.5 + 25.0, 66, 59.0, shores="Vector4(1, 0, 0, 0)")
        patch(s, "Quay", "res://assets/textures/mat_planks.tres", -1.0, 16.6, 58, 1.6, 0.02)
        patch(s, "Pier", "res://assets/textures/mat_planks.tres", -4.0, 17.6, 2.2, 2.0, 0.022)
        shape = s.sub("BoxShape3D", "HarborWall", size="Vector3(66, 3, 8)")
        s.node('[node name="HarborWater" type="CollisionShape3D" parent="Walls"]', transform=xf(-1, 1.5, 22.6),
               shape=shape)
        for n, (x, z, yaw) in enumerate(((-12, 19.2, 85), (6, 19.4, 95), (16, 19.0, 80))):
            prop(s, f"Boat{n + 1}", P + "Rowboat.tscn", x, z, yaw, y=-0.3)
    for n, (x, z, w, d) in enumerate(data.get("ponds", [])):
        water(s, f"Pond{n + 1}", x, z, w, d, shores="Vector4(1, 1, 1, 1)")
        shape = s.sub("BoxShape3D", f"PondShape{n + 1}", size=f"Vector3({w - 0.4}, 3, {d - 0.4})")
        s.node(f'[node name="Pond{n + 1}" type="CollisionShape3D" parent="Walls"]', transform=xf(x, 1.5, z),
               shape=shape)

    # Tepi kota: tertutup kecuali gerbang timur di Jalan Utama.
    boundary = s.res("Script", "res://scripts/world/TownBoundary.gd")
    piece_name, piece_length, tree_names = data["boundary"]
    piece = s.res("PackedScene", P + piece_name + ".tscn")
    trees = "Array[PackedScene]([" + ", ".join(s.res("PackedScene", P + n + ".tscn") for n in tree_names) + "])"
    hedge = s.res("PackedScene", P + "Bush.tscn")
    gate_low, gate_high = MAIN_STREET_Z - 2.0, MAIN_STREET_Z + 2.0
    south = SOUTH if not data.get("harbor") else 17.6
    sides = [("West", f"{WEST}, {south}, {WEST}, {NORTH}", piece, piece_length, 2.4),
             ("North", f"{WEST}, {NORTH}, {EAST}, {NORTH}", piece, piece_length, 2.4),
             ("EastNorth", f"{EAST}, {NORTH}, {EAST}, {gate_low}", piece, piece_length, 2.4),
             ("EastSouth", f"{EAST}, {gate_high}, {EAST}, {south}", piece, piece_length, 2.4)]
    if data.get("harbor"):
        # Pagar dermaga dengan celah di ujung jembatan kapal (x -4).
        fence = s.res("PackedScene", P + "Fence.tscn")
        sides += [("QuayEast", f"{EAST}, {south}, -2.6, {south}", fence, 2.0, 0),
                  ("QuayWest", f"-5.4, {south}, {WEST}, {south}", fence, 2.0, 0)]
    else:
        sides.append(("South", f"{EAST}, {south}, {WEST}, {south}", hedge, 1.3, 6.2))
    for name, points, part, length, distance in sides:
        props = dict(points=f"PackedVector2Array({points})", piece=part, piece_length=length)
        if distance:
            props.update(trees=trees, tree_rows=2, tree_distance=distance, tree_spacing=2.6)
        else:
            props["tree_rows"] = 0
        s.node(f'[node name="{name}" type="Node3D" parent="Boundary"]', script=boundary, **props)
    if data.get("harbor"):
        # Ujung jembatan kapal: kapal ke kota pelabuhan lain lewat dialog (`field_ch4_{kota}_ferry`).
        for n, x in enumerate((-5.25, -2.75)):
            rail = s.sub("BoxShape3D", f"PierRail{n}", size="Vector3(0.3, 3, 1.4)")
            s.node(f'[node name="PierRail{n + 1}" type="CollisionShape3D" parent="Walls"]',
                   transform=xf(x, 1.5, 18.0), shape=rail)

    # Bangunan dan pintu.
    door = s.res("PackedScene", "res://scenes/world/DoorPortal3D.tscn")
    for slot, kind in data["facilities"]:
        building = BUILDINGS[kind][0]
        prop(s, f"{building}{slot}", P + building + ".tscn", FACILITY_SLOTS[slot], NORTH_ROW_Z)
        x, z = facility_door(kind, slot)
        path, _ = interior_path(town, kind)
        s.node(f'[node name="Door{SUFFIX[kind]}" parent="Story" instance={door}]', transform=xf(x, 0, z),
               target_scene_path=f'"{path}"')
    if "landmark" in data:
        slot, building, yaw = data["landmark"]
        prop(s, "Landmark", P + building + ".tscn", FACILITY_SLOTS[slot], NORTH_ROW_Z - (0.6 if building == "Warehouse" else 0), yaw)
    for index, home in enumerate(data["homes"]):
        building = "House" if index % 2 == 0 else "HouseSlate"
        prop(s, f"Home{index + 1}", P + building + ".tscn", HOME_SLOTS[index], HOME_ROW_Z)
        x, z = home_door(index)
        path, _ = interior_path(town, "home", home)
        s.node(f'[node name="Door{home.title()}Home" parent="Story" instance={door}]', transform=xf(x, 0, z),
               target_scene_path=f'"{path}"')
    for n, (name, x, z, yaw, scale) in enumerate(data["decor"]):
        prop(s, f"Decor{n + 1}", P + name + ".tscn", x, z, yaw, scale)
    # Lampu jalan biasa di siang hari, tidak di peta malam (lampunya sudah di dekor).
    if not data.get("night") and town != "burrowdeep" and town != "dawnspire":
        for n, x in enumerate((-16.0, 0.6, 16.0)):
            prop(s, f"StreetLamp{n + 1}", P + "Lamp.tscn", x, MAIN_STREET_Z - 2.2)

    # Gerbang timur ke Peta Benua Timur.
    exit_shape = s.sub("BoxShape3D", "ExitShape", size="Vector3(1, 2, 4)")
    s.node('[node name="WorldExit" type="Area3D" parent="Story"]', transform=xf(EAST + 1.6, 0, MAIN_STREET_Z),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
           target_scene_path=f'"{data.get("exit", ("res://scenes/world/chapter4/EasternMap.tscn", ""))[0]}"',
           spawn_id=f'"{data.get("exit", ("", data["location"]))[1]}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/WorldExit"]',
           transform=xf(0, 1, 0), shape=exit_shape)
    if data.get("harbor"):
        inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
        s.node(f'[node name="Ferry" parent="Story" instance={inspect}]', transform=xf(-4.0, 0, 18.0),
               dialogue_id=f'"field_ch4_{town}_ferry"')
    if data.get("night"):
        light = s.res("Script", "res://scripts/world/LightTransition.gd")
        s.node('[node name="FullMoon" type="Node" parent="." node_paths=PackedStringArray("sun", "world_environment")]',
               script=light, trigger_flag='"ch4_howlfen_full_moon"', sun='NodePath("../Sun")',
               world_environment='NodePath("../WorldEnvironment")', duration_seconds=3.0,
               sun_color="Color(0.82, 0.86, 1, 1)", sun_energy=0.85, background_color="Color(0.1, 0.12, 0.24, 1)",
               ambient_color="Color(0.5, 0.56, 0.8, 1)", ambient_energy=0.56, fog_color="Color(0.34, 0.4, 0.58, 1)",
               fog_density=0.012)
        s.node('[node name="ActorFill" type="OmniLight3D" parent="."]', transform=xf(0, 4, 6),
               light_color="Color(0.75, 0.8, 1, 1)", light_energy=0.8, omni_range=30.0, light_cull_mask=2)
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")')
    del rng
    return s


def build_interior(town, kind, home=""):
    data = TOWNS[town]
    s = Scene()
    path, name = interior_path(town, kind, home)
    town_scene = f"res://scenes/world/chapter4/{data['scene']}.tscn"
    if kind == "inn":
        template = "res://scenes/world/InnInterior.tscn"
    elif kind in ("item_shop", "armor_shop", "rune_shop"):
        template = "res://scenes/world/ShopInterior.tscn"
    else:
        template = "res://scenes/world/HouseInterior.tscn"
    s.node(f'[node name="{name}" instance={s.res("PackedScene", template)}]',
           map_id=f'"{interior_map_id(town, kind, home)}"')
    for n, (furniture, x, z, yaw) in enumerate(INTERIOR_FURNITURE[kind if kind != "home" else "home"]):
        prop(s, f"Furniture{n + 1}", P + furniture + ".tscn", x, z, yaw)
    if kind == "inn":
        s.node('[node name="Innkeeper" parent="."]', town_id=f'"{data["map_id"]}"')
        prop(s, "GuestTable", P + "TavernTable.tscn", *INN_TABLE)
        for n, (x, z) in enumerate(INN_CHAIRS):
            prop(s, f"GuestChair{n + 1}", P + "Chair.tscn", x, z)
    elif kind in ("item_shop", "armor_shop", "rune_shop"):
        s.node('[node name="Shopkeeper" parent="."]', town_id=f'"{data["map_id"]}"', facility_id=f'"{kind}"')
    else:
        s.node('[node name="LootChest" parent="."]', chest_id=f'"{interior_map_id(town, kind, home)}"')
    s.node('[node name="ResidentSpawn" parent="."]', transform=xf(0.6 if kind == "smithy" else 0.0, 0,
                                                                     -1.2 if kind == "home" else -1.1))
    spawn = f"from_{home}_home" if kind == "home" else f"from_{kind}"
    s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"{town_scene}"', spawn_id=f'"{spawn}"')
    return path, s


def all_interiors(town):
    data = TOWNS[town]
    result = [(kind, "") for _, kind in data["facilities"]]
    result += [("home", home) for home in data["homes"]]
    return result


if __name__ == "__main__":
    INTERIORS.mkdir(parents=True, exist_ok=True)
    for town, data in TOWNS.items():
        (OUT / f"{data['scene']}.tscn").write_text(build_town(town).text(), encoding="utf-8", newline="\n")
        print("TULIS", OUT / f"{data['scene']}.tscn")
        for kind, home in all_interiors(town):
            path, scene = build_interior(town, kind, home)
            (ROOT / path.replace("res://", "")).write_text(scene.text(), encoding="utf-8", newline="\n")
    print("OK")
