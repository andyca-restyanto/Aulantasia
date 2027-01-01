"""Membuat dungeon Chapter 5, semuanya enam layar berjalan ke timur ditambah dua cabang tiga layar, memakai kerangka
`build_ch4_dungeons.py`:
- Bendungan Kayu Hanyut (`DriftwoodDam1-6.tscn`): `A1`-`A3` Gubuk Penebang, `B1`-`B3` Terowongan Arus.
- Lumbung Bawah Tanah (`SealedGranary1-6.tscn`): `A1`-`A3` Gudang Upeti, `B1`-`B3` Lorong Tikus.
- Akar Willow Tua (`WillowRoots1-6.tscn`): `A1`-`A3` Pondok Penjaga Danau, `B1`-`B3` Sumur Akar.
- Reruntuhan Batu Jalan (`WaystoneRuins1-6.tscn`): `A1`-`A3` Ruang Para Penjaga, `B1`-`B3` Lorong Angin.
- Tungku Purba (`FirstFurnace1-6.tscn`): `A1`-`A3` Gudang Cetakan, `B1`-`B3` Lorong Pendingin.
- Lorong Seribu Palu (`ThousandHammers1-6.tscn`): `A1`-`A3` Makam Para Penepat, `B1`-`B3` Sumur Rantai.
- Galangan Karang (`CoralShipyard1-6.tscn`): `A1`-`A3` Gudang Layar, `B1`-`B3` Kanal Penyelundup.
- Benteng Gagak (`RavenFortress1-6.tscn`): `A1`-`A3` Kandang Gagak, `B1`-`B3` Lumbung Rampasan.
Ditambah layar tanpa pertarungan: hulu Willowmere (`WillowmereUpstream.tscn`), bukit pasir Dustmarch
(`DustmarchDunes.tscn`), jembatan lava Cinderhold (`CinderholdBridge.tscn`), mulut gunung (`DeepanvilLift.tscn`)
dan Lorong Kosong (`DeepanvilTunnel.tscn`) Deepanvil, pantai Palmreach (`PalmreachCoast.tscn`, `PalmreachReef.tscn`), serta
jalan gandum dan bukit Ravenholt (`RavenholtRoad.tscn`, `RavenholtHill.tscn`).

Jalankan dari root proyek, sesudah data petanya ada: python tools/build_ch5_dungeons.py
`spawns` pintu cabang dan data peta cabangnya ikut ditulis ke maps.json.
"""
import json
import random

import build_ch4_dungeons as dungeon
import ch4_branch_layout as branch
import prop_spacing
from build_ch4_dungeons import P, ROAD_Z, boss_room, chest, cliff_path, decorate, prop, tidy, xf

ROOT = dungeon.ROOT
TABLE = "ch5_driftwood_dam"
TOWN = "res://scenes/world/chapter4/MeridianGate.tscn"  # `chapter4` diganti `chapter5` saat ditulis

LAYOUT = {
    "level": (24, 25), "encounter": "random_ch5_driftwood_dam", "table": TABLE,
    "titles": {"a": "Gubuk Penebang", "b": "Terowongan Arus"},
    "links": [
        ((2, -4.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 8.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_dam_winch", "inspect": "inspect_ch5_dam_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 3.0, "flag": "ch5_dam_exit_open", "bar": "field_ch5_dam_exit_bar",
             "scene": "MeridianGate", "map": "southern_gate", "spawn": "from_dam_hatch", "position": (0.3, 12.2)},
    "rooms": {
        "a1": {"half": 16, "channels": [4.0],
               "props": [("LogPile", -9.0, -3.2, 0), ("Stump", -3.0, 3.2, 0), ("LogPile", 10.0, -3.2, 0)]},
        "a2": {"half": 17, "north": 6.0, "partitions": [(-5.0, -6.0, 0.8)], "chest": (11.0, -4.4),
               "note": (3.0, -4.4, "inspect_ch5_dam_pay_ledger", "DocumentDesk"),
               "props": [("Tent", -10.0, -4.4, 0), ("Stump", 7.0, 3.2, 0), ("LogPile", -1.0, 3.4, 0)]},
        "a3": {"half": 13, "north": 6.6, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.8, "field_ch5_dam_winch", "Barrel"),
               "props": [("LogPile", -8.0, -5.2, 0), ("Barrel", 9.0, -5.0, 0)]},
        "b1": {"half": 16, "north": 6.0, "channels": [-5.0, 9.0],
               "props": [("Barrel", -10.0, -4.4, 0), ("Rock", 0.0, 3.2, 30)]},
        "b2": {"half": 17, "north": 6.0, "channels": [2.0], "partitions": [(-7.0, 4.6, -1.4)], "chest": (12.0, -4.4),
               "note": (-2.6, -4.4, "inspect_ch5_dam_carving", ""),
               "props": [("Rock", 7.0, 3.2, 60), ("Crate", -11.0, 3.2, 0)]},
        "b3": {"half": 12, "north": 5.4, "east": None, "encounter": False, "chest": (8.4, 2.4),
               "props": [("Barrel", -4.0, -3.8, 0), ("Crate", 8.4, -3.8, 10)]},
    },
}
dungeon.THEMES["dam"] = {
    "scene": "DriftwoodDam", "map": "southern_driftwood_dam", "land": "res://assets/textures/mat_grass_dark.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_planks.tres",
    "north": "Cliff.tscn", "south": "Fence.tscn", "trees": "Tree.tscn", "cliff_offset": dungeon.CLIFF_OFFSET,
    "env": ("Color(1, 0.84, 0.62, 1)", 1.4, "Color(0.74, 0.7, 0.7, 1)", "Color(0.84, 0.74, 0.62, 1)",
            "Color(0.92, 0.82, 0.68, 1)")}
# Tumpukan kayunya sedalam 1,1 dan sepanjang 1,6: dijajarkan rapat, dan tabrakannya selebar gambarnya.
dungeon.PARTITIONS["dam"] = ("LogPile", 1.1)
dungeon.PARTITION_THICKNESS["dam"] = 1.6
dungeon.LAMPS["dam"] = "Lamp.tscn"
branch.BRANCHES["dam"] = LAYOUT

GRANARY_TABLE = "ch5_sealed_granary"
SOUTH_MAP = "res://scenes/world/chapter4/SouthernMap.tscn"  # dungeon di luar kota dimasuki dari Peta Benua
GRANARY = {
    "level": (25, 26), "encounter": "random_ch5_sealed_granary", "table": GRANARY_TABLE,
    "titles": {"a": "Gudang Upeti", "b": "Lorong Tikus"},
    "links": [
        ((2, 6.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, -6.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_granary_winch", "inspect": "inspect_ch5_granary_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.0, "flag": "ch5_granary_exit_open", "bar": "field_ch5_granary_exit_bar",
             "scene": "SouthernMap", "spawn": "southern_sealed_granary"},
    "rooms": {
        "a1": {"half": 15, "north": 6.0, "partitions": [(-3.0, -6.0, 0.6)],
               "props": [("Crate", -8.0, -4.4, 0), ("Crate", -6.8, -4.6, 20), ("Sack", 1.0, 3.2, 0), ("Barrel", 9.0, -4.4, 0)]},
        "a2": {"half": 18, "north": 6.6, "partitions": [(-6.0, 4.6, -1.6), (5.0, -6.6, 0.6)], "chest": (12.0, -5.0),
               "note": (0.0, -5.0, "inspect_ch5_granary_tax_book", "DocumentDesk"),
               "props": [("Sack", -11.0, -5.0, 0), ("Sack", -10.0, -5.2, 40), ("Crate", 9.0, 3.2, 0)]},
        "a3": {"half": 12, "north": 6.0, "east": None, "encounter": False, "chest": (8.0, 2.4),
               "lever": (-4.0, -4.2, "field_ch5_granary_winch", "Barrel"),
               "props": [("Crate", 7.6, -4.4, 0), ("Crate", 8.6, -4.6, 15)]},
        "b1": {"half": 17, "north": 5.4, "channels": [-4.0],
               "props": [("Barrel", -11.0, 3.2, 0), ("Rock", 11.0, 3.2, 40)]},
        "b2": {"half": 16, "north": 6.4, "channels": [-6.0, 6.0], "chest": (11.0, -4.8),
               "note": (0.0, -4.8, "inspect_ch5_granary_wall", ""),
               "props": [("Sack", -11.0, -4.8, 0), ("Rock", 1.4, 3.2, 10)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Sack", -4.4, -3.8, 0), ("Barrel", 7.6, -3.8, 0)]},
    },
}
# Gudang di bawah desa: lantai papan dan batu, obor hangat, karung di mana-mana.
dungeon.THEMES["granary"] = {
    "scene": "SealedGranary", "map": "southern_sealed_granary", "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_planks.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(1, 0.82, 0.56, 1)", 0.8, "Color(0.6, 0.53, 0.46, 1)", "Color(0.07, 0.05, 0.04, 1)",
            "Color(0.24, 0.18, 0.13, 1)")}
dungeon.PARTITIONS["granary"] = ("HarvestBale", 1.3)
dungeon.PARTITION_THICKNESS["granary"] = 0.84
dungeon.LAMPS["granary"] = "Torch.tscn"
branch.BRANCHES["granary"] = GRANARY


ROOTS_TABLE = "ch5_willow_roots"
WILLOWMERE = "res://scenes/world/chapter4/Willowmere.tscn"
ROOTS = {
    "level": (26, 27), "encounter": "random_ch5_willow_roots", "table": ROOTS_TABLE,
    "titles": {"a": "Pondok Penjaga Danau", "b": "Sumur Akar"},
    "links": [
        ((2, -6.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 6.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_roots_winch", "inspect": "inspect_ch5_roots_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_roots_exit_open", "bar": "field_ch5_roots_exit_bar",
             "scene": "SouthernMap", "spawn": "southern_willow_roots"},
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "channels": [3.0],
               "props": [("FishingNet", -9.0, -4.4, 0), ("Stump", -4.0, 3.2, 0), ("Barrel", 10.0, -4.4, 0)]},
        "a2": {"half": 15, "north": 6.4, "partitions": [(4.0, -6.4, 0.6)], "chest": (10.0, -4.8),
               "note": (-2.0, -4.8, "inspect_ch5_roots_nest", ""),
               "props": [("Stump", -9.0, 3.2, 0), ("Crate", 7.4, 3.2, 0), ("FishingNet", 0.6, 3.4, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_roots_winch", "Stump"),
               "props": [("Shelf", -8.6, -5.0, 0), ("Barrel", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 6.0],
               "props": [("Rock", -1.4, 3.2, 40), ("Stump", 12.0, -4.0, 0)]},
        "b2": {"half": 18, "north": 6.4, "channels": [0.0], "partitions": [(-8.0, 4.6, -1.4), (8.0, -6.4, 0.6)],
               "chest": (13.0, -4.8), "note": (-3.4, -4.8, "inspect_ch5_roots_carving", ""),
               "props": [("Rock", 4.6, 3.2, 70), ("Stump", -12.0, -4.6, 0)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Barrel", -4.6, -3.8, 0), ("Stump", 7.6, -3.8, 0)]},
    },
}
# Gua akar di bawah danau: tanah lembap, dinding batu, lentera, dan cahaya hijau.
dungeon.THEMES["roots"] = {
    "scene": "WillowRoots", "map": "southern_willow_roots", "land": "res://assets/textures/mat_grass_dark.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(0.72, 0.94, 0.66, 1)", 0.85, "Color(0.46, 0.6, 0.5, 1)", "Color(0.04, 0.08, 0.06, 1)",
            "Color(0.16, 0.26, 0.18, 1)")}
dungeon.PARTITIONS["roots"] = ("FallenLog", 3.2)
dungeon.PARTITION_THICKNESS["roots"] = 0.8
dungeon.LAMPS["roots"] = "Lamp.tscn"
branch.BRANCHES["roots"] = ROOTS
RUINS_TABLE = "ch5_waystone_ruins"
DUSTMARCH = "res://scenes/world/chapter4/Dustmarch.tscn"
RUINS = {
    "level": (26, 27), "encounter": "random_ch5_waystone_ruins", "table": RUINS_TABLE,
    "titles": {"a": "Ruang Para Penjaga", "b": "Lorong Angin"},
    "links": [
        ((2, 6.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, -6.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_ruins_winch", "inspect": "inspect_ch5_ruins_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_ruins_exit_open", "bar": "field_ch5_ruins_exit_bar",
             "scene": "SouthernMap", "spawn": "southern_waystone_ruins"},
    "rooms": {
        "a1": {"half": 15, "north": 6.2, "partitions": [(3.0, -1.2, 4.6)],
               "props": [("Waystone", -8.0, -4.6, 0), ("Rock", -3.0, 3.2, 40), ("Waystone", 9.0, -4.6, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-5.0, -6.4, 0.4), (6.0, -1.2, 4.6)], "chest": (12.0, -4.8),
               "note": (0.0, -4.8, "inspect_ch5_ruins_mural", ""),
               "props": [("Crate", -11.0, 3.2, 0), ("Rock", 2.4, 3.2, 70), ("Waystone", -8.6, -4.8, 0)]},
        "a3": {"half": 12, "north": 6.0, "east": None, "encounter": False, "chest": (8.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_ruins_winch", "RuneStand"),
               "props": [("Shelf", -7.6, -5.0, 0), ("Waystone", 8.6, -4.4, 0)]},
        "b1": {"half": 16, "north": 5.6, "partitions": [(-5.0, -5.6, 0.4)],
               "props": [("Rock", -9.0, 3.2, 40), ("Rock", 5.0, 3.2, 110), ("Barrel", 11.0, -4.0, 0)]},
        "b2": {"half": 18, "north": 6.4, "partitions": [(-8.0, -1.2, 4.6), (0.0, -6.4, 0.4), (8.0, -1.2, 4.6)],
               "chest": (13.0, -4.8), "note": (-3.4, -4.8, "inspect_ch5_ruins_ledger", "DocumentDesk"),
               "props": [("Rock", 4.0, 3.2, 70), ("Crate", -12.0, -4.6, 0)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Barrel", -4.6, -3.8, 0), ("Sack", 7.6, -3.8, 0)]},
    },
}
# Reruntuhan terkubur pasir: dinding batu, cahaya biru Batu Jalan, tanpa sungai (`dry`).
dungeon.THEMES["waystone"] = {
    "scene": "WaystoneRuins", "map": "southern_waystone_ruins", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0, "dry": True,
    "env": ("Color(0.94, 0.84, 0.7, 1)", 0.8, "Color(0.54, 0.54, 0.68, 1)", "Color(0.06, 0.06, 0.1, 1)",
            "Color(0.24, 0.22, 0.3, 1)")}
dungeon.PARTITIONS["waystone"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["waystone"] = 0.7
dungeon.LAMPS["waystone"] = "Lamp.tscn"
branch.BRANCHES["waystone"] = RUINS
FURNACE_TABLE = "ch5_first_furnace"
CINDERHOLD = "res://scenes/world/chapter4/Cinderhold.tscn"
FURNACE = {
    "level": (28, 29), "encounter": "random_ch5_first_furnace", "table": FURNACE_TABLE,
    "titles": {"a": "Gudang Cetakan", "b": "Lorong Pendingin"},
    "links": [
        ((2, -5.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 5.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_furnace_winch", "inspect": "inspect_ch5_furnace_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_furnace_exit_open", "bar": "field_ch5_furnace_exit_bar",
             "scene": "SouthernMap", "spawn": "southern_first_furnace"},
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "channels": [4.0],
               "props": [("OrePile", -9.0, -4.4, 0), ("Minecart", -3.4, 3.0, 90), ("Anvil", 10.0, -4.4, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-5.0, -6.4, 0.4), (6.0, -1.2, 4.6)], "chest": (12.0, -4.8),
               "note": (0.0, -4.8, "inspect_ch5_furnace_moulds", "Shelf"),
               "props": [("Crate", -11.0, 3.2, 0), ("Anvil", 2.4, 3.2, 0), ("Barrel", -8.6, -4.8, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_furnace_winch", "Minecart"),
               "props": [("Furnace", -8.4, -4.6, 0), ("OrePile", 9.0, -4.4, 0)]},
        "b1": {"half": 16, "north": 5.6, "channels": [-5.0, 8.0],
               "props": [("Barrel", -10.0, -4.0, 0), ("OrePile", 0.0, 3.0, 40)]},
        "b2": {"half": 18, "north": 6.4, "channels": [0.0], "partitions": [(-8.0, 4.6, -1.4)], "chest": (13.0, -4.8),
               "note": (-3.4, -4.8, "inspect_ch5_furnace_drawing", "DocumentDesk"),
               "props": [("Minecart", 5.0, 3.0, 90), ("Crate", -12.0, -4.6, 0)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Barrel", -4.6, -3.8, 0), ("Crate", 7.6, -3.8, 0)]},
    },
}
# Bengkel tertua di dalam gunung: batu gelap dan lava di semua saluran (bahannya diganti di `write()`).
dungeon.THEMES["furnace"] = {
    "scene": "FirstFurnace", "map": "southern_first_furnace", "land": "res://assets/textures/mat_cave.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(1, 0.72, 0.5, 1)", 0.8, "Color(0.62, 0.46, 0.44, 1)", "Color(0.1, 0.04, 0.03, 1)",
            "Color(0.36, 0.17, 0.12, 1)")}
dungeon.PARTITIONS["furnace"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["furnace"] = 0.7
dungeon.LAMPS["furnace"] = "Torch.tscn"
branch.BRANCHES["furnace"] = FURNACE
HALLS_TABLE = "ch5_thousand_hammers"
TUNNEL = "res://scenes/world/chapter4/DeepanvilTunnel.tscn"
DEEPANVIL = "res://scenes/world/chapter4/Deepanvil.tscn"
HALLS = {
    "level": (29, 30), "encounter": "random_ch5_thousand_hammers", "table": HALLS_TABLE,
    "titles": {"a": "Makam Para Penepat", "b": "Sumur Rantai"},
    "links": [
        ((2, -5.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 5.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_halls_winch", "inspect": "inspect_ch5_halls_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_halls_exit_open", "bar": "field_ch5_halls_exit_bar",
             "scene": "Deepanvil", "map": "southern_deepanvil", "spawn": "from_halls_hatch", "position": (0.3, 12.2)},
    "rooms": {
        "a1": {"half": 15, "north": 6.0, "partitions": [(-3.0, -6.0, 0.2)],
               "props": [("SongStone", -9.0, -4.8, 0), ("SongStone", 6.0, -4.8, 0), ("Barrel", 10.6, 3.0, 0)]},
        "a2": {"half": 18, "north": 6.4, "partitions": [(-7.0, -1.4, 4.6), (5.0, -6.4, 0.2)], "chest": (13.0, -4.8),
               "note": (0.0, -4.8, "inspect_ch5_halls_tomb", "SongStone"),
               "props": [("SongStone", -11.0, -5.0, 0), ("SongStone", 9.0, -5.0, 0), ("Crate", 11.6, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_halls_winch", "ChainLift"),
               "props": [("SongStone", -8.4, -4.8, 0), ("OrePile", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 9.0],
               "props": [("Minecart", -11.0, 3.0, 90), ("OrePile", 0.0, 3.0, 40)]},
        "b2": {"half": 16, "north": 6.4, "channels": [3.0], "partitions": [(-6.0, -6.4, -0.2)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.8, "inspect_ch5_halls_ledger", "DocumentDesk"),
               "props": [("Crate", 8.0, -4.8, 0), ("Barrel", -11.0, 3.2, 0)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Barrel", -4.6, -3.8, 0), ("Crate", 7.6, -3.8, 0)]},
    },
}
# Aula leluhur di bawah Deepanvil: batu biru gelap, lampu, dan sungai bawah tanah.
dungeon.THEMES["halls"] = {
    "scene": "ThousandHammers", "map": "southern_thousand_hammers", "land": "res://assets/textures/mat_cave.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(0.72, 0.8, 1, 1)", 0.75, "Color(0.52, 0.52, 0.7, 1)", "Color(0.04, 0.04, 0.08, 1)",
            "Color(0.16, 0.16, 0.27, 1)")}
dungeon.PARTITIONS["halls"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["halls"] = 0.7
dungeon.LAMPS["halls"] = "Lamp.tscn"
branch.BRANCHES["halls"] = HALLS
SHIPYARD_TABLE = "ch5_coral_shipyard"
PALM_REEF = "res://scenes/world/chapter4/PalmreachReef.tscn"
PALMREACH = "res://scenes/world/chapter4/Palmreach.tscn"
SHIPYARD = {
    "level": (30, 31), "encounter": "random_ch5_coral_shipyard", "table": SHIPYARD_TABLE,
    "titles": {"a": "Gudang Layar", "b": "Kanal Penyelundup"},
    "links": [
        ((2, -5.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 5.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_shipyard_winch", "inspect": "inspect_ch5_shipyard_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_shipyard_exit_open", "bar": "field_ch5_shipyard_exit_bar",
             "scene": "Palmreach", "map": "southern_palmreach", "spawn": "from_shipyard_hatch", "position": (0.3, 12.2)},
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "partitions": [(-4.0, -6.0, 0.2)],
               "props": [("Crate", -9.6, -4.6, 0), ("Sack", 5.0, -4.6, 0), ("Barrel", 11.0, 3.0, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -1.4, 4.6), (4.0, -6.4, 0.2)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.8, "inspect_ch5_shipyard_sails", "Crate"),
               "props": [("Sack", -11.0, -4.8, 0), ("Crate", 8.6, -4.8, 20), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_shipyard_winch", "ChainLift"),
               "props": [("Crate", -8.4, -4.6, 0), ("Sack", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 9.0],
               "props": [("Coral", -11.4, 3.0, 40), ("Barrel", 0.0, 3.2, 0)]},
        "b2": {"half": 16, "north": 6.4, "channels": [3.0], "partitions": [(-6.0, -6.4, -0.2)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.8, "inspect_ch5_shipyard_manifest", "DocumentDesk"),
               "props": [("Crate", 8.0, -4.8, 0), ("Coral", -11.0, 3.2, 80)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Barrel", -4.6, -3.8, 0), ("Crate", 7.6, -3.8, 0)]},
    },
}
# Gua laut di balik tebing barat Palmreach: pasir basah, papan dok, dan cahaya hijau toska.
dungeon.THEMES["shipyard"] = {
    "scene": "CoralShipyard", "map": "southern_coral_shipyard", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_planks.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(0.72, 0.96, 0.98, 1)", 0.7, "Color(0.42, 0.62, 0.66, 1)", "Color(0.03, 0.08, 0.1, 1)",
            "Color(0.12, 0.3, 0.34, 1)")}
dungeon.PARTITIONS["shipyard"] = ("Crate", 0.8)
dungeon.PARTITION_THICKNESS["shipyard"] = 0.8
dungeon.LAMPS["shipyard"] = "Lamp.tscn"
branch.BRANCHES["shipyard"] = SHIPYARD
FORT_TABLE = "ch5_raven_fortress"
RAVEN_HILL = "res://scenes/world/chapter4/RavenholtHill.tscn"
RAVENHOLT = "res://scenes/world/chapter4/Ravenholt.tscn"
FORTRESS = {
    "level": (31, 32), "encounter": "random_ch5_raven_fortress", "table": FORT_TABLE,
    "titles": {"a": "Kandang Gagak", "b": "Lumbung Rampasan"},
    "links": [
        ((2, -5.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((3, 5.0), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch5_fort_winch", "inspect": "inspect_ch5_fort_shortcut_locked"}),
    ],
    "town": {"room": "b3", "x": 2.4, "flag": "ch5_fort_exit_open", "bar": "field_ch5_fort_exit_bar",
             "scene": "Ravenholt", "map": "southern_ravenholt", "spawn": "from_fort_hatch", "position": (0.3, 12.2)},
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "partitions": [(-3.0, -6.0, 0.2)],
               "props": [("RavenCage", -9.6, -4.6, 0), ("RavenCage", -8.0, -4.6, 0), ("Crate", 8.0, -4.6, 10), ("Barrel", 11.0, 3.0, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -6.4, 0.2), (4.0, -1.4, 4.6)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.8, "inspect_ch5_fort_letters", "Sack"),
               "props": [("RavenCage", -11.0, -4.8, 0), ("RavenCage", 8.6, -4.8, 0), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch5_fort_winch", "ChainLift"),
               "props": [("RavenCage", -8.4, -4.6, 0), ("Crate", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "partitions": [(-6.0, -1.8, 4.6)],
               "props": [("HarvestBale", -11.4, 3.0, 40), ("Sack", 8.0, 3.2, 0), ("Sack", 9.2, 3.3, 30)]},
        "b2": {"half": 16, "north": 6.4, "partitions": [(-6.0, -6.4, -0.2), (4.6, -1.4, 4.6)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.8, "inspect_ch5_fort_ledger", "DocumentDesk"),
               "props": [("HarvestSheaf", 8.0, -4.8, 0), ("Sack", -11.0, 3.2, 80)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Sack", -4.6, -3.8, 0), ("Barrel", 7.6, -3.8, 0)]},
    },
}
# Benteng di puncak bukit: lantai bata, tembok batu, obor, dan malam di luar jendelanya.
dungeon.THEMES["fortress"] = {
    "scene": "RavenFortress", "map": "southern_raven_fortress", "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "StoneWall.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "dry": True,
    "env": ("Color(0.72, 0.76, 0.98, 1)", 0.75, "Color(0.54, 0.54, 0.7, 1)", "Color(0.06, 0.06, 0.12, 1)",
            "Color(0.2, 0.2, 0.32, 1)")}
dungeon.PARTITIONS["fortress"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["fortress"] = 0.7
dungeon.LAMPS["fortress"] = "Torch.tscn"
branch.BRANCHES["fortress"] = FORTRESS
# Dua layar di luar kota: jalan gandum dari peta benua, dan jalan naik ke benteng.
for theme_name, scene_name, map_name in (("grainroad", "RavenholtRoad", "southern_ravenholt_road"), ("ravenhill", "RavenholtHill", "southern_ravenholt_hill")):
    dungeon.THEMES[theme_name] = {
        "scene": scene_name, "map": map_name, "land": "res://assets/textures/mat_grass_dark.tres",
        "base": "res://assets/textures/mat_mound_grass.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
        "north": "Fence.tscn" if theme_name == "grainroad" else "StoneWall.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "dry": True,
        "env": ("Color(0.82, 0.78, 0.92, 1)", 0.95, "Color(0.56, 0.56, 0.74, 1)", "Color(0.2, 0.18, 0.3, 1)", "Color(0.36, 0.34, 0.48, 1)")
        if theme_name == "grainroad" else
        ("Color(0.6, 0.68, 0.94, 1)", 0.85, "Color(0.5, 0.54, 0.78, 1)", "Color(0.1, 0.11, 0.2, 1)", "Color(0.26, 0.28, 0.42, 1)")}
# Pantai di luar Palmreach: jalan pasir di antara laut utara dan selatan.
dungeon.THEMES["coast"] = {
    "scene": "PalmreachCoast", "map": "southern_palmreach_coast", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_sand.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "Fence.tscn", "south": "Fence.tscn", "trees": "Rock.tscn", "cliff_offset": 0.0,
    "env": ("Color(1, 0.94, 0.8, 1)", 1.4, "Color(0.72, 0.8, 0.88, 1)", "Color(0.6, 0.82, 0.92, 1)",
            "Color(0.72, 0.88, 0.94, 1)")}
dungeon.THEMES["reef"] = {
    "scene": "PalmreachReef", "map": "southern_palmreach_reef", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "Cliff.tscn", "south": "Rock.tscn", "trees": "Cliff.tscn", "cliff_offset": dungeon.CLIFF_OFFSET,
    "env": ("Color(1, 0.94, 0.8, 1)", 1.35, "Color(0.72, 0.8, 0.86, 1)", "Color(0.58, 0.8, 0.9, 1)",
            "Color(0.7, 0.86, 0.92, 1)")}
dungeon.THEMES["bridge"] = {
    "scene": "CinderholdBridge", "map": "southern_cinderhold_bridge", "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "Fence.tscn", "south": "Fence.tscn", "trees": "Rock.tscn", "cliff_offset": 0.0,
    "env": ("Color(1, 0.74, 0.52, 1)", 1.15, "Color(0.7, 0.58, 0.58, 1)", "Color(0.34, 0.22, 0.2, 1)",
            "Color(0.52, 0.32, 0.26, 1)")}
dungeon.THEMES["dunes"] = {
    "scene": "DustmarchDunes", "map": "southern_dustmarch_dunes", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_sand.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "Cliff.tscn", "south": "Rock.tscn", "trees": "Rock.tscn", "cliff_offset": dungeon.CLIFF_OFFSET, "dry": True,
    "env": ("Color(1, 0.88, 0.66, 1)", 1.5, "Color(0.78, 0.7, 0.66, 1)", "Color(0.9, 0.78, 0.58, 1)",
            "Color(0.94, 0.8, 0.58, 1)")}
dungeon.THEMES["upstream"] = {
    "scene": "WillowmereUpstream", "map": "southern_willowmere_upstream", "land": "res://assets/textures/mat_grass_dark.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "Cliff.tscn", "south": "Fence.tscn", "trees": "Tree.tscn", "cliff_offset": dungeon.CLIFF_OFFSET,
    "env": ("Color(0.86, 0.94, 0.7, 1)", 1.15, "Color(0.6, 0.7, 0.6, 1)", "Color(0.5, 0.6, 0.48, 1)",
            "Color(0.56, 0.68, 0.5, 1)")}


def screen(n, theme="dam"):
    return f"res://scenes/world/chapter4/{dungeon.THEMES[theme]['scene']}{n}.tscn"


def path_screen(n, encounters=True, theme="dam", entrance=(TOWN, "from_dam")):
    west = None if n == 1 else (screen(n - 1, theme), "from_east")
    east = (screen(n + 1, theme), "from_west") if n < 6 else None
    # Semua dungeon Chapter 5 dan 6 dimasuki dengan berjalan ke atas, jadi layar pertamanya dimulai dari bawah.
    return cliff_path(n, west, east, encounters, theme, south_entry=entrance if n == 1 else None)


def build_1():
    s = path_screen(1)
    decorate(s, random.Random(91), [("LogPile.tscn", -9.0, 3.5, 0), ("Stump.tscn", 4.0, -3.0, 0),
                                    ("Stump.tscn", 6.4, -3.3, 40), ("LogPile.tscn", 12.0, -3.2, 0)])
    return s


def build_2():
    s = path_screen(2)
    decorate(s, random.Random(92), [("LogPile.tscn", 4.0, 3.5, 0), ("Tent.tscn", 9.6, -3.2, 0), ("Stump.tscn", -10.0, 3.4, 0)])
    chest(s, 2, 14.0, -3.0, TABLE)
    return s


def build_3():
    s = path_screen(3)
    decorate(s, random.Random(93), [("Barricade.tscn", -8.0, 3.5, 0), ("LogPile.tscn", -4.0, -3.2, 0), ("Barrel.tscn", 13.0, 3.4, 0)])
    chest(s, 3, -12.0, -3.0, TABLE)
    return s


def build_4():
    s = path_screen(4, False)
    decorate(s, random.Random(94), [("Tent.tscn", -7.0, -3.2, 0), ("Tent.tscn", 7.0, -3.2, 0), ("LogPile.tscn", 2.0, 3.5, 0)])
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(0.0, 0, -2.6), dialogue_ids='Array[String](["field_ch5_dam_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


def build_5():
    """Tiga kerekan dilepas berurutan (`ch5_dam_log_1`, `_2`, `ch5_dam_logs_open`); salah urutan mengulang dari awal."""
    s = path_screen(5)
    opened = "ch5_dam_logs_open"
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    # Letaknya sengaja tidak berurutan supaya petunjuk papannya berguna: bengkok, besar, lalu pendek.
    for k, x, yaw, scale in ((2, -8.0, 35, 0.8), (3, -1.0, 0, 1.25), (1, 6.0, 0, 0.6)):
        prop(s, f"Winch{k}", P + "LogPile.tscn", x, -3.5, yaw, scale)
        s.node(f'[node name="LogWinch{k}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.5),
               dialogue_id=f'"field_ch5_dam_log_{k}"', blocked_by_flag=f'"{opened}"')
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-12.6, 0, -2.6),
           dialogue_id='"field_ch5_dam_note"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -12.6, -3.5)
    shape = s.sub("BoxShape3D", "LogGateShape", size="Vector3(1.6, 3, 9.2)")
    s.node('[node name="LogGate" type="StaticBody3D" parent="Story"]', transform=xf(11.0, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{opened}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/LogGate"]',
           transform=xf(0, 1.5, 0), shape=shape)
    for n, (z, yaw) in enumerate(((-3.9, 90), (-2.6, 87), (-1.3, 93), (0.0, 88), (1.3, 92), (2.6, 88), (3.9, 90)), start=1):
        prop(s, f"Log{n}", P + "LogPile.tscn", 0, z, yaw, 1.15, parent="Story/LogGate")
    s.node(f'[node name="LogGateInspect" parent="Story" instance={inspect}]', transform=xf(8.6, 0, ROAD_Z),
           dialogue_id='"inspect_ch5_dam_gate"', blocked_by_flag=f'"{opened}"')
    decorate(s, random.Random(95), [("Stump.tscn", -4.4, 3.4, 0), ("Barrel.tscn", 3.0, 3.4, 0)])
    chest(s, 5, 15.4, 3.0, TABLE)
    return s


def build_6():
    s = path_screen(6, False)
    decorate(s, random.Random(96), [("LogPile.tscn", 12.0, -3.2, 0), ("LogPile.tscn", 14.4, 3.4, 0), ("LogPile.tscn", -6.0, 3.5, 0)])
    boss_room(s, "boss_ch5_brusk", 8.0, 2, "ch5_s1_boss_won", "ch5_s1_07_driftwood_dam", "ch5_s1_07_driftwood_dam")
    # Setelah kalah, `boss_room` menghilangkan NPC-nya, jadi ucapan terakhirnya memakai pemeran sendiri.
    s.node(f'[node name="BruskBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_brusk"', dialogue_id='"ch5_s1_07b_river_free"',
           enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, -3.0, TABLE)
    return s


def granary_screen(n, encounters=True):
    s = path_screen(n, encounters, "granary", (SOUTH_MAP, "southern_sealed_granary"))
    dungeon.lamps(s, "Light", "Torch.tscn")
    return s


def build_granary_1():
    s = granary_screen(1)
    decorate(s, random.Random(191), [("Sack.tscn", -10.0, -3.2, 0), ("Sack.tscn", -9.0, -3.4, 30), ("Crate.tscn", 5.0, 3.4, 0),
                                     ("Crate.tscn", 6.2, 3.5, 20), ("Barrel.tscn", 9.0, -3.2, 0)])
    return s


def build_granary_2():
    s = granary_screen(2)
    decorate(s, random.Random(192), [("HarvestBale.tscn", -6.0, 3.4, 0), ("HarvestSheaf.tscn", -4.2, 3.4, 0), ("Sack.tscn", 1.6, -3.2, 0),
                                     ("Crate.tscn", 11.0, 3.4, 0)])
    chest(s, 2, -14.0, -3.0, GRANARY_TABLE)
    return s


def build_granary_3():
    s = granary_screen(3)
    decorate(s, random.Random(193), [("FarmCart.tscn", 4.0, -3.0, 0), ("Sack.tscn", 7.4, -3.2, 0), ("Sack.tscn", 8.4, -3.3, 50),
                                     ("HarvestBale.tscn", 0.0, 3.4, 0)])
    chest(s, 3, 15.0, 3.0, GRANARY_TABLE)
    return s


def build_granary_4():
    s = granary_screen(4, False)
    decorate(s, random.Random(194), [("Barrel.tscn", -8.0, -3.2, 0), ("Crate.tscn", 7.4, -3.2, 0), ("Sack.tscn", 8.8, -3.2, 0)])
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(2.6, 0, -2.0), dialogue_ids='Array[String](["field_ch5_granary_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


def build_granary_5():
    """Tiga ban berjalan (2, 4, dan 5 karung) mengisi timbangan pintu; hanya kiri dan kanan yang pas tujuh."""
    s = granary_screen(5)
    opened = "ch5_granary_scale_open"
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    bed = s.sub("BoxMesh", "BeltMesh", material=s.res("Material", "res://assets/textures/mat_wood.tres"), size="Vector3(4.4, 0.34, 0.9)")
    top = s.sub("BoxMesh", "BeltTop", material=s.res("Material", "res://assets/textures/mat_black_hull.tres"), size="Vector3(4.2, 0.06, 0.74)")
    shape = s.sub("BoxShape3D", "BeltShape", size="Vector3(4.4, 1.2, 0.9)")
    sack = s.res("PackedScene", P + "Sack.tscn")
    for k, x in ((1, -9.0), (2, -3.2), (3, 2.6)):
        flag = f"ch5_granary_belt_{k}"
        s.node(f'[node name="Belt{k}" type="StaticBody3D" parent="Props"]', transform=xf(x, 0, -3.3))
        s.node(f'[node name="Shape" type="CollisionShape3D" parent="Props/Belt{k}"]', transform=xf(0, 0.6, 0), shape=shape)
        s.node(f'[node name="Bed" type="MeshInstance3D" parent="Props/Belt{k}"]', transform=xf(0, 0.2, 0), mesh=bed)
        s.node(f'[node name="Top" type="MeshInstance3D" parent="Props/Belt{k}"]', transform=xf(0, 0.41, 0), mesh=top)
        s.node(f'[node name="Load" type="Node3D" parent="Props/Belt{k}"]', transform=xf(0, 0.44, 0),
               script=s.res("Script", "res://scripts/world/ConveyorBelt.gd"), running_flag=f'"{flag}"', length=3.8)
        for n in range(3):
            s.node(f'[node name="Sack{n + 1}" parent="Props/Belt{k}/Load" instance={sack}]',
                   transform=xf(-1.27 + n * 1.27, 0, 0, n * 35, 0.7), collision_layer=0)
        s.node(f'[node name="BeltLever{k}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.2),
               dialogue_id=f'"field_ch5_granary_belt_{k}"', blocked_by_flag=f'"{opened}"')
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.6, 0, -2.6), dialogue_id='"field_ch5_granary_note"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.6, -3.5)
    # Timbangan: tiang, palang, dan dua piring berisi karung.
    wood = s.res("Material", "res://assets/textures/mat_wood.tres")
    s.node('[node name="Scale" type="StaticBody3D" parent="Props"]', transform=xf(8.2, 0, -3.4))
    s.node('[node name="Shape" type="CollisionShape3D" parent="Props/Scale"]', transform=xf(0, 0.6, 0),
           shape=s.sub("BoxShape3D", "ScaleShape", size="Vector3(2.6, 1.2, 0.8)"))
    for name, size, x, y in (("Post", "0.2, 1.7, 0.2", 0, 0.85), ("Beam", "2.2, 0.14, 0.16", 0, 1.63),
                             ("ChainLeft", "0.06, 1.2, 0.06", -1.0, 1.0), ("ChainRight", "0.06, 1.2, 0.06", 1.0, 1.0),
                             ("PanLeft", "0.9, 0.1, 0.7", -1.0, 0.38), ("PanRight", "0.9, 0.1, 0.7", 1.0, 0.38)):
        s.node(f'[node name="{name}" type="MeshInstance3D" parent="Props/Scale"]', transform=xf(x, y, 0.0 if name in ("Post", "Beam") else 0.02),
               mesh=s.sub("BoxMesh", f"Scale{name}", material=wood, size=f"Vector3({size})"))
    s.node(f'[node name="Load" parent="Props/Scale" instance={sack}]', transform=xf(-1.0, 0.43, 0.1, 0, 0.7), collision_layer=0)
    s.node(f'[node name="ScaleLever" parent="Story" instance={inspect}]', transform=xf(8.2, 0, -2.2),
           dialogue_id='"field_ch5_granary_scale"', blocked_by_flag=f'"{opened}"')
    gate = s.sub("BoxShape3D", "ScaleGateShape", size="Vector3(0.4, 3, 9.2)")
    door = s.sub("BoxMesh", "ScaleGateMesh", material=s.res("Material", "res://assets/textures/mat_iron.tres"), size="Vector3(0.3, 2.2, 9.2)")
    s.node('[node name="ScaleGate" type="StaticBody3D" parent="Story"]', transform=xf(12.6, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{opened}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/ScaleGate"]', transform=xf(0, 1.5, 0), shape=gate)
    s.node('[node name="Door" type="MeshInstance3D" parent="Story/ScaleGate"]', transform=xf(0, 1.1, 0), mesh=door)
    s.node(f'[node name="ScaleGateInspect" parent="Story" instance={inspect}]', transform=xf(11.2, 0, ROAD_Z),
           dialogue_id='"inspect_ch5_granary_gate"', blocked_by_flag=f'"{opened}"')
    # Tanpa batu acak `decorate()`, supaya tidak menimpa ban berjalan.
    prop(s, "Prop1", P + "Sack.tscn", -6.0, 3.4)
    prop(s, "Prop2", P + "Crate.tscn", 5.0, 3.4)
    chest(s, 5, 15.6, 3.0, GRANARY_TABLE)
    return s


def build_granary_6():
    s = granary_screen(6, False)
    decorate(s, random.Random(196), [("Sack.tscn", 12.0, -3.2, 0), ("Sack.tscn", 13.0, -3.3, 40), ("HarvestBale.tscn", 14.4, 3.4, 0),
                                     ("HarvestBale.tscn", -6.0, 3.5, 0), ("Crate.tscn", 0.0, 3.4, 10)])
    boss_room(s, "boss_ch5_iron_reaper", 8.0, 2, "ch5_s2_boss_won", "ch5_s2_07_sealed_granary", "ch5_s2_07_sealed_granary")
    s.node(f'[node name="Crane" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(7.4, 0, -1.7), npc_id='"npc_ch5_baron_crane"', facing=2, blocked_by_flag='"ch5_s2_boss_won"')
    # Setelah mesinnya jatuh, Crane berdiri sendirian di tempatnya.
    s.node(f'[node name="CraneBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(7.4, 0, ROAD_Z), npc_id='"npc_ch5_baron_crane"', dialogue_id='"ch5_s2_07b_harvest_stops"',
           enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, -3.0, GRANARY_TABLE)
    return s


def roots_screen(n, encounters=True):
    s = path_screen(n, encounters, "roots", (SOUTH_MAP, "southern_willow_roots"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    return s


def murk(s, name, x, z, w, d, required="", blocked="", y=-0.02):
    """Lapisan hijau di atas air, tampil menurut flag."""
    flags = {key: f'"{value}"' for key, value in (("required_flag", required), ("blocked_by_flag", blocked)) if value}
    green = s.sub("StandardMaterial3D", "MurkMaterial", albedo_color="Color(0.34, 0.5, 0.1, 0.8)", roughness=0.35, transparency=1)
    mesh = s.sub("PlaneMesh", f"{name}Mesh", material=green, size=f"Vector2({w}, {d})")
    s.node(f'[node name="{name}" type="Node3D" parent="Story"]', transform=xf(x, y, z),
           script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), **flags)
    s.node(f'[node name="Surface" type="MeshInstance3D" parent="Story/{name}"]', cast_shadow=0, mesh=mesh)


def build_roots_1():
    s = roots_screen(1)
    decorate(s, random.Random(291), [("FallenLog.tscn", -8.0, -3.3, 8), ("Stump.tscn", 5.0, 3.4, 0), ("FallenLog.tscn", 9.0, -3.3, -10)])
    return s


def build_roots_2():
    s = roots_screen(2)
    decorate(s, random.Random(292), [("FallenLog.tscn", 5.0, -3.3, 12), ("FishingNet.tscn", 10.0, 3.4, 0), ("Stump.tscn", -10.0, 3.4, 0)])
    chest(s, 2, 14.0, -3.0, ROOTS_TABLE)
    return s


def build_roots_3():
    s = roots_screen(3)
    decorate(s, random.Random(293), [("FallenLog.tscn", -7.0, 3.5, -6), ("Stump.tscn", -2.0, -3.2, 0), ("Barrel.tscn", 13.0, 3.4, 0)])
    chest(s, 3, -13.0, -3.0, ROOTS_TABLE)
    return s


def build_roots_4():
    s = roots_screen(4, False)
    decorate(s, random.Random(294), [("FallenLog.tscn", -7.0, -3.3, 6), ("Stump.tscn", 4.4, -3.0, 0), ("FallenLog.tscn", 9.6, -3.3, -8)])
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(0.0, 0, -2.4), dialogue_ids='Array[String](["field_ch5_roots_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


def build_roots_5():
    """Tiga kolam (kiri, tengah, kanan) dijernihkan tiga keran: kiri mengubah kolam tengah saja, tengah mengubah
    kiri dan tengah, kanan mengubah tengah dan kanan. Awalnya hanya kolam tengah yang bening; jawabannya keran
    tengah lalu kanan."""
    s = roots_screen(5)
    opened = "ch5_roots_open"
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    rim = s.sub("CylinderMesh", "PoolRim", material=s.res("Material", "res://assets/textures/mat_stone_brick.tres"),
                top_radius=1.5, bottom_radius=1.6, height=0.4, radial_segments=20)
    pool = s.sub("CylinderMesh", "PoolWater", top_radius=1.28, bottom_radius=1.28, height=0.04, radial_segments=20,
                 material=s.sub("StandardMaterial3D", "PoolClear", albedo_color="Color(0.42, 0.74, 0.86, 1)", roughness=0.15))
    sick = s.sub("CylinderMesh", "PoolMurk", top_radius=1.3, bottom_radius=1.3, height=0.05, radial_segments=20,
                 material=s.sub("StandardMaterial3D", "PoolSick", albedo_color="Color(0.34, 0.5, 0.08, 1)", roughness=0.4))
    shape = s.sub("CylinderShape3D", "PoolShape", radius=1.6, height=1.2)
    for k, x, flags in ((1, -9.0, {"blocked_by_flag": '"ch5_roots_pool_a"'}), (2, -2.6, {"required_flag": '"ch5_roots_pool_b_murky"'}),
                        (3, 3.8, {"blocked_by_flag": '"ch5_roots_pool_c"'})):
        s.node(f'[node name="Pool{k}" type="StaticBody3D" parent="Props"]', transform=xf(x, 0, -3.5))
        s.node(f'[node name="Shape" type="CollisionShape3D" parent="Props/Pool{k}"]', transform=xf(0, 0.6, 0), shape=shape)
        s.node(f'[node name="Rim" type="MeshInstance3D" parent="Props/Pool{k}"]', transform=xf(0, 0.2, 0), mesh=rim)
        s.node(f'[node name="Water" type="MeshInstance3D" parent="Props/Pool{k}"]', transform=xf(0, 0.41, 0), mesh=pool)
        s.node(f'[node name="PoolMurk{k}" type="Node3D" parent="Story"]', transform=xf(x, 0.44, -3.5),
               script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), **flags)
        s.node(f'[node name="Surface" type="MeshInstance3D" parent="Story/PoolMurk{k}"]', mesh=sick)
        wheel(s, f"ValvePost{k}", x, -1.72)
        s.node(f'[node name="Valve{k}" parent="Story" instance={inspect}]', transform=xf(x, 0, -0.9),
               dialogue_id=f'"field_ch5_roots_valve_{k}"', blocked_by_flag=f'"{opened}"')
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.6, 0, -2.6), dialogue_id='"field_ch5_roots_note"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.6, -3.5)
    gate = s.sub("BoxShape3D", "RootGateShape", size="Vector3(1.1, 3, 9.2)")
    s.node('[node name="RootGate" type="StaticBody3D" parent="Story"]', transform=xf(11.0, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{opened}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/RootGate"]', transform=xf(0, 1.5, 0), shape=gate)
    for n, (z, yaw, y) in enumerate(((-2.4, 96, 0), (0.4, 84, 0), (3.0, 92, 0), (-1.0, 90, 0.7), (1.8, 88, 0.7)), start=1):
        prop(s, f"Root{n}", P + "FallenLog.tscn", 0, z, yaw, 1.1, y=y, parent="Story/RootGate")
    s.node(f'[node name="RootGateInspect" parent="Story" instance={inspect}]', transform=xf(9.2, 0, ROAD_Z),
           dialogue_id='"inspect_ch5_roots_gate"', blocked_by_flag=f'"{opened}"')
    prop(s, "Prop1", P + "Stump.tscn", -6.0, 3.4)
    prop(s, "Prop2", P + "FallenLog.tscn", 2.0, 3.6, 4)
    chest(s, 5, 15.4, 3.0, ROOTS_TABLE)
    return s


def build_roots_6():
    s = roots_screen(6, False)
    decorate(s, random.Random(296), [("FallenLog.tscn", 13.0, -3.2, 20), ("FallenLog.tscn", -6.0, 3.6, 0), ("Stump.tscn", 1.0, 3.4, 0)])
    # Pipa dari hulu menembus dinding dan berakhir di badan bosnya.
    pipe = s.sub("CylinderMesh", "PipeMesh", material=s.res("Material", "res://assets/textures/mat_iron.tres"),
                 top_radius=0.24, bottom_radius=0.24, height=3.6)
    s.node('[node name="Pipe" type="MeshInstance3D" parent="Props"]',
           transform="Transform3D(1, 0, 0, 0, 0.5, -0.866, 0, 0.866, 0.5, 10.2, 1.5, -3.2)", mesh=pipe)
    prop(s, "Leak", P + "GreenSmoke.tscn", 10.2, -2.2)
    boss_room(s, "boss_ch5_rotroot", 8.0, 2, "ch5_s3_boss_won", "ch5_s3_07_willow_roots", "ch5_s3_07_willow_roots")
    chest(s, 6, -11.0, -3.0, ROOTS_TABLE)
    return s


def build_upstream():
    """Tepi hulu danau: tong racun Zepharion (5.3.4). Buntu, tanpa pertarungan."""
    s = cliff_path(1, None, (WILLOWMERE, "from_upstream"), False, "upstream", "WillowmereUpstream", "southern_willowmere_upstream")
    decorate(s, random.Random(297), [("FallenLog.tscn", 11.0, -3.2, 10), ("Stump.tscn", 4.0, 3.4, 0), ("Bush.tscn", 8.0, 3.6, 0)])
    done, inspect = "ch5_s3_07_done", s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for n, (x, z, yaw) in enumerate(((-13.0, -2.8, 0), (-12.0, -3.0, 40), (-11.0, -2.7, 10), (-9.9, -3.0, 70), (-12.5, -1.8, 20),
                                     (-10.5, -1.9, 0), (-9.2, 3.2, 0), (-8.2, 3.4, 30), (-7.0, 3.2, 60)), start=1):
        prop(s, f"Barrel{n}", P + "Barrel.tscn", x, z, yaw)
    s.node('[node name="Leaking" type="Node3D" parent="Story"]',
           script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), blocked_by_flag=f'"{done}"')
    for n, (x, z) in enumerate(((-12.4, -2.2), (-8.4, 3.9)), start=1):
        prop(s, f"Fumes{n}", P + "GreenSmoke.tscn", x, z, parent="Story/Leaking")
    murk(s, "RiverMurk", 0, 9.0, 52, 8.0, blocked=done, y=-0.36)
    s.node(f'[node name="Barrels" parent="Story" instance={inspect}]', transform=xf(-10.8, 0, -0.9),
           dialogue_id='"inspect_ch5_willow_upstream_done"', required_flag=f'"{done}"')
    trigger = s.sub("BoxShape3D", "BarrelTriggerShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="BarrelTrigger" type="Area3D" parent="Story"]', transform=xf(-5.6, 0, 0),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch5_s3_04_upstream_barrels"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/BarrelTrigger"]',
           transform=xf(0, 1, 0), shape=trigger)
    chest(s, 1, -14.6, 2.6, "ch5_willowmere_upstream")
    return s


def ruins_screen(n, encounters=True):
    s = path_screen(n, encounters, "waystone", (SOUTH_MAP, "southern_waystone_ruins"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    return s


def waystones(s, spots):
    """Batu Jalan hiasan yang menyala."""
    for n, (x, z) in enumerate(spots, start=1):
        prop(s, f"Waystone{n}", P + "Waystone.tscn", x, z)
        prop(s, f"WaystoneGlow{n}", P + "WaystoneGlow.tscn", x, z)


def build_ruins_1():
    s = ruins_screen(1)
    decorate(s, random.Random(391), [("Rock.tscn", -8.0, 3.4, 40), ("Crate.tscn", 9.0, 3.4, 0)])
    waystones(s, [(-4.0, -3.4), (4.0, -3.4)])
    return s


def build_ruins_2():
    s = ruins_screen(2)
    decorate(s, random.Random(392), [("Barricade.tscn", -6.0, 3.4, 0), ("Crate.tscn", 11.0, 3.4, 15), ("Barrel.tscn", 12.2, 3.5, 0)])
    chest(s, 2, -14.0, -3.0, RUINS_TABLE)
    return s


def build_ruins_3():
    s = ruins_screen(3)
    decorate(s, random.Random(393), [("Rock.tscn", 4.0, 3.4, 80), ("Barrel.tscn", -13.0, 3.4, 0)])
    waystones(s, [(5.0, -3.4)])
    chest(s, 3, 13.0, -3.0, RUINS_TABLE)
    return s


def build_ruins_4():
    s = ruins_screen(4, False)
    decorate(s, random.Random(394), [("TentOchre.tscn", -7.0, -2.8, 0), ("Sack.tscn", 5.0, -3.2, 0), ("Crate.tscn", 6.2, -3.3, 10)])
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(0.0, 0, -2.0), dialogue_ids='Array[String](["field_ch5_ruins_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


# Batu berpasangan di layar 5: nama, X, kembarannya, dan flag yang membangunkannya.
PADS = (("A1", -16.0, "B1", ""), ("A2", -12.6, "B3", ""), ("A3", -9.2, "D1", "ch5_ruins_heart_lit"),
        ("B1", -5.4, "A1", ""), ("B2", -2.8, "C1", ""), ("B3", -0.2, "A2", ""),
        ("C1", 3.6, "B2", ""), ("D1", 10.0, "A3", "ch5_ruins_heart_lit"))


def build_ruins_5():
    """Empat ruang tertutup dinding penuh, hanya terhubung Batu Jalan berpasangan (`PADS`). Pasangan terakhir
    (A3 dan D1) baru menyala setelah inti kristal di ruang ketiga disentuh (`ch5_ruins_heart_lit`)."""
    s = path_screen(5, True, "waystone")
    lit, inspect = "ch5_ruins_heart_lit", s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for n, x in enumerate((-7.4, 1.6, 7.8), start=1):
        s.node(f'[node name="Partition{n}" type="Node3D" parent="Boundary"]', script=s.res("Script", "res://scripts/world/TownBoundary.gd"),
               points=f"PackedVector2Array({x}, -4.6, {x}, 4.6)", piece=s.res("PackedScene", P + "StoneWall.tscn"), piece_length=4.0, tree_rows=0)
    pad = s.res("PackedScene", "res://scenes/world/WaystonePad.tscn")
    for name, x, twin, flag in PADS:
        s.node(f'[node name="Pad{name}" parent="Story" node_paths=PackedStringArray("twin", "camera_rig") instance={pad}]',
               transform=xf(x, 0, -2.2), twin=f'NodePath("../Pad{twin}")', camera_rig='NodePath("../../CameraRig")',
               **({"lit_flag": f'"{flag}"', "dim_dialogue_id": '"inspect_ch5_ruins_dim_stone"'} if flag else {}))
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-14.3, 0, 2.6), dialogue_id='"field_ch5_ruins_note"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -14.3, 3.5)
    prop(s, "Heart", P + "Crystal.tscn", 5.6, 2.6, 0, 1.3)
    s.node(f'[node name="HeartInspect" parent="Story" instance={inspect}]', transform=xf(5.2, 0, 1.3),
           dialogue_id='"field_ch5_ruins_heart"', blocked_by_flag=f'"{lit}"')
    s.node(f'[node name="HeartDone" parent="Story" instance={inspect}]', transform=xf(5.2, 0, 1.3),
           dialogue_id='"inspect_ch5_ruins_heart_done"', required_flag=f'"{lit}"')
    chest(s, 5, -4.2, 2.8, RUINS_TABLE)
    return s


def build_ruins_6():
    s = ruins_screen(6, False)
    decorate(s, random.Random(396), [("Rock.tscn", -6.0, 3.4, 30), ("Crate.tscn", 1.0, 3.4, 0)])
    # Batu induk selatan yang ditarik rantai sampai Malakor kalah.
    prop(s, "GreatStone", P + "Waystone.tscn", 5.8, -4.0, 0, 1.8)
    prop(s, "GreatGlow", P + "WaystoneGlow.tscn", 5.8, -4.0, 0, 1.8)
    chain = s.sub("CylinderMesh", "ChainMesh", top_radius=0.07, bottom_radius=0.07, height=6.0, radial_segments=6,
                  material=s.sub("StandardMaterial3D", "ChainIron", albedo_color="Color(0.24, 0.24, 0.28, 1)", metallic=0.5, roughness=0.5))
    s.node('[node name="Chains" type="Node3D" parent="Story"]', transform=xf(5.8, 2.6, -4.0),
           script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), blocked_by_flag='"ch5_s4_boss_won"')
    for n, (sign, z) in enumerate(((1, -1.2), (-1, -1.2), (1, 1.2), (-1, 1.2)), start=1):
        s.node(f'[node name="Chain{n}" type="MeshInstance3D" parent="Story/Chains"]',
               transform=f"Transform3D(0.5, {0.866 * sign}, 0, {-0.866 * sign}, 0.5, 0, 0, 0, 1, {2.5 * sign}, 0.6, {z})", mesh=chain)
    boss_room(s, "boss_ch5_malakor", 8.0, 2, "ch5_s4_boss_won", "ch5_s4_07_waystone_ruins", "ch5_s4_07_waystone_ruins")
    s.node(f'[node name="MalakorBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_malakor"', dialogue_id='"ch5_s4_07b_count_stops"', enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, -3.0, RUINS_TABLE)
    return s


def build_dunes():
    """Bukit pasir di balik gerbang barat: tiga unta (5.4.2) dan tiga batu bintang (5.4.3). Buntu, tanpa pertarungan."""
    s = cliff_path(1, None, (DUSTMARCH, "from_dunes"), False, "dunes", "DustmarchDunes", "southern_dustmarch_dunes")
    sand = s.sub("StandardMaterial3D", "MoundSand", albedo_color="Color(0.84, 0.68, 0.44, 1)", roughness=0.95)
    dune = s.sub("SphereMesh", "DuneMesh", material=sand, radius=2.4, height=1.1, is_hemisphere="true")
    for n, (x, z) in enumerate(((-15.0, 7.4), (-6.0, 7.8), (3.6, 7.5), (12.0, 7.9)), start=1):
        s.node(f'[node name="Dune{n}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0, z), mesh=dune)
    for n in range(11):
        # Sebelas makam: enam di belakang, lima di depannya mengisi sela-selanya.
        x, z = (tidy(2.6 + n * 0.98), -4.1) if n < 6 else (tidy(3.09 + (n - 6) * 0.98), -2.5)
        prop(s, f"Grave{n + 1}", P + f"Grave{'ABCBACACBAB'[n]}.tscn", x, z)
    prop(s, "BurntCamp", P + "BurntCamp.tscn", 0.4, -3.6)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="BurntCamp" parent="Story" instance={inspect}]', transform=xf(1.9, 0, -1.6), dialogue_id='"inspect_ch5_dust_burnt_camp"')
    # Tiga unta: betina tua, muda (terjebak), dan si gemuk.
    for n, (x, z, scale) in enumerate(((11.0, 2.8, 1.0), (0.4, 2.9, 0.82), (-9.6, 2.9, 1.12)), start=1):
        s.node(f'[node name="Camel{n}" parent="Story" instance={inspect}]', transform=xf(x, 0, z - 0.7), prompt_key='"camel"',
               dialogue_id=f'"ch5_s4_02_camel_{n}"', required_flag='"ch5_s4_01_done"', blocked_by_flag=f'"ch5_s4_02_camel_{n}"')
        prop(s, "Prop", P + "Camel.tscn", 0, 0.7, 0, scale, parent=f"Story/Camel{n}")
    prop(s, "BurntPost", P + "RedMarker.tscn", 1.8, 3.4)
    prop(s, "FatRock", P + "Rock.tscn", -11.6, 3.6)
    # Batu bintang; letaknya sengaja tidak berurutan.
    for k, x in ((2, 9.4), (3, -3.0), (1, -7.4)):
        prop(s, f"StarStone{k}", P + "Waystone.tscn", x, -3.5, 0, 0.6)
        s.node(f'[node name="Star{k}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.5), dialogue_id=f'"ch5_s4_03_stone_{k}"',
               required_flag='"ch5_s4_03_started"', blocked_by_flag=f'"ch5_s4_03_star_{k}"')
        s.node(f'[node name="StarLight{k}" type="Node3D" parent="Story"]', transform=xf(x, 0, -3.5, 0, 0.6),
               script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), required_flag=f'"ch5_s4_03_star_{k}"')
        prop(s, "Glow", P + "WaystoneGlow.tscn", 0, 0, parent=f"Story/StarLight{k}")
    opened = "ch5_s4_03_star_3"
    s.node('[node name="WellMound" type="StaticBody3D" parent="Story"]', transform=xf(-14.6, 0, -2.8),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{opened}"')
    s.node('[node name="Mound" type="MeshInstance3D" parent="Story/WellMound"]', transform=xf(0, 0, 0, 0, 0.7), mesh=dune)
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/WellMound"]', transform=xf(0, 0.5, 0),
           shape=s.sub("CylinderShape3D", "MoundShape", radius=1.5, height=1.0))
    s.node('[node name="OldWell" type="StaticBody3D" parent="Story"]', transform=xf(-14.6, 0, -2.8),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), required_flag=f'"{opened}"')
    prop(s, "Well", P + "Well.tscn", 0, 0, parent="Story/OldWell")
    for name, dialogue, after, until in (("MoundInspect", "inspect_ch5_dust_sand_mound", "", opened),
                                         ("OldWellFound", "ch5_s4_03_old_well", opened, "ch5_s4_03_found"),
                                         ("OldWellInspect", "inspect_ch5_dust_old_well", "ch5_s4_03_found", "")):
        flags = {key: f'"{value}"' for key, value in (("required_flag", after), ("blocked_by_flag", until)) if value}
        s.node(f'[node name="{name}" parent="Story" instance={inspect}]', transform=xf(-14.6, 0, -0.8), dialogue_id=f'"{dialogue}"', **flags)
    chest(s, 1, 14.8, -3.0, "ch5_dustmarch_dunes")
    return s


def furnace_screen(n, encounters=True):
    s = path_screen(n, encounters, "furnace", (SOUTH_MAP, "southern_first_furnace"))
    dungeon.lamps(s, "Light", "Torch.tscn")
    lava_glow(s, [(x, 5.6) for x in (-14.0, 0.0, 14.0)])
    return s


def lava_glow(s, spots, reach=7.0):
    for n, (x, z) in enumerate(spots, start=1):
        s.node(f'[node name="LavaGlow{n}" type="OmniLight3D" parent="Props"]', transform=xf(x, 0.8, z),
               light_color="Color(1, 0.46, 0.18, 1)", light_energy=1.3, omni_range=reach)


def wheel(s, name, x, z):
    """Roda besi di tiang batu, beserta tabrakannya. Letakkan `Inspectable`-nya minimal 0,8 unit di depannya."""
    post = s.sub("CylinderMesh", f"{name}PostMesh", top_radius=0.09, bottom_radius=0.14, height=0.8,
                 material=s.sub("StandardMaterial3D", f"{name}Stone", albedo_color="Color(0.42, 0.4, 0.42, 1)"))
    ring = s.sub("TorusMesh", f"{name}RingMesh", inner_radius=0.2, outer_radius=0.3, rings=16, ring_segments=8,
                 material=s.sub("StandardMaterial3D", f"{name}Iron", albedo_color="Color(0.6, 0.34, 0.2, 1)", metallic=0.4, roughness=0.6))
    s.node(f'[node name="{name}" type="StaticBody3D" parent="Props"]', transform=xf(x, 0, z))
    s.node(f'[node name="Post" type="MeshInstance3D" parent="Props/{name}"]', transform=xf(0, 0.4, 0), mesh=post)
    s.node(f'[node name="Ring" type="MeshInstance3D" parent="Props/{name}"]',
           transform="Transform3D(1, 0, 0, 0, 0, -1, 0, 1, 0, 0, 0.82, 0.1)", mesh=ring)
    s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Props/{name}"]', transform=xf(0, 0.6, 0.02),
           shape=s.sub("BoxShape3D", f"{name}Shape", size="Vector3(0.64, 1.2, 0.36)"))


def rest_fire(s, x, dialogue):
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(x, 0, -2.0), dialogue_ids=f'Array[String](["{dialogue}"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')


def build_furnace_1():
    s = furnace_screen(1)
    decorate(s, random.Random(491), [("Anvil.tscn", -8.0, -3.2, 0), ("OrePile.tscn", 5.0, 3.2, 0), ("Minecart.tscn", 10.0, -3.0, 90)])
    return s


def build_furnace_2():
    s = furnace_screen(2)
    decorate(s, random.Random(492), [("Furnace.tscn", 5.0, -3.6, 0), ("Crate.tscn", 11.0, 3.4, 15), ("OrePile.tscn", -10.0, 3.2, 30)])
    chest(s, 2, 14.0, -3.0, FURNACE_TABLE)
    return s


def build_furnace_3():
    s = furnace_screen(3)
    decorate(s, random.Random(493), [("Furnace.tscn", -6.0, -3.6, 0), ("Barrel.tscn", 11.0, 3.4, 0), ("Minecart.tscn", 0.0, 3.0, 90)])
    chest(s, 3, -13.0, -3.0, FURNACE_TABLE)
    return s


def build_furnace_4():
    s = furnace_screen(4, False)
    decorate(s, random.Random(494), [("Anvil.tscn", -7.0, -3.0, 0), ("Crate.tscn", 5.4, -3.2, 0), ("Barrel.tscn", 6.6, -3.3, 0)])
    rest_fire(s, 0.0, "field_ch5_furnace_campfire")
    return s


# Saluran di layar 5: nomor, X, dan syarat lavanya menyala. Awalnya lava mengalir di saluran pertama.
CHANNELS = ((1, -7.0, {"blocked_by_flag": '"ch5_furnace_1_cold"'}), (2, 1.5, {"required_flag": '"ch5_furnace_2_hot"'}),
            (3, 9.5, {"required_flag": '"ch5_furnace_3_hot"'}))


def build_furnace_5():
    """Lava selalu mengisi satu dari tiga saluran yang memotong jalan. Roda di ruang pertama dan kedua memindahkannya,
    roda di ruang ketiga macet: pemain harus mengirim lavanya kembali ke saluran pertama, di belakangnya."""
    s = furnace_screen(5)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    bed = s.sub("StandardMaterial3D", "BedStone", albedo_color="Color(0.13, 0.1, 0.1, 1)", roughness=0.95)
    rim = s.sub("StandardMaterial3D", "RimStone", albedo_color="Color(0.4, 0.35, 0.36, 1)", roughness=0.9)
    bed_mesh = s.sub("BoxMesh", "BedMesh", material=bed, size="Vector3(2.2, 0.02, 9.6)")
    rim_mesh = s.sub("BoxMesh", "RimMesh", material=rim, size="Vector3(0.16, 0.06, 9.6)")
    lava = s.sub("PlaneMesh", "LavaStrip", material=s.res("Material", "res://assets/textures/mat_lava.tres"), size="Vector2(2.2, 9.6)")
    shape = s.sub("BoxShape3D", "LavaShape", size="Vector3(2.0, 3, 9.8)")
    for n, x, flags in CHANNELS:
        s.node(f'[node name="Bed{n}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.02, 0), mesh=bed_mesh)
        for side in (-1, 1):
            s.node(f'[node name="Rim{n}{"L" if side < 0 else "R"}" type="MeshInstance3D" parent="Props"]',
                   transform=xf(tidy(x + 1.18 * side), 0.03, 0), mesh=rim_mesh)
        s.node(f'[node name="Lava{n}" type="StaticBody3D" parent="Story"]', transform=xf(x, 0, 0),
               script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), **flags)
        s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Lava{n}"]', transform=xf(0, 1.5, 0), shape=shape)
        s.node(f'[node name="Surface" type="MeshInstance3D" parent="Story/Lava{n}"]', transform=xf(0, 0.05, 0), cast_shadow=0, mesh=lava,
               **{"instance_shader_parameters/half_size": "Vector2(1.1, 4.8)", "instance_shader_parameters/shore_sides": "Vector4(1, 1, 0, 0)"})
        s.node(f'[node name="Glow" type="OmniLight3D" parent="Story/Lava{n}"]', transform=xf(0, 0.9, 0),
               light_color="Color(1, 0.46, 0.18, 1)", light_energy=1.8, omni_range=6.0)
    for n, x, dialogue in ((1, -11.4, "field_ch5_furnace_wheel_1"), (2, -2.8, "field_ch5_furnace_wheel_2"), (3, 5.4, "field_ch5_furnace_wheel_3")):
        wheel(s, f"WheelPost{n}", x, -2.9)
        s.node(f'[node name="Wheel{n}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.0), dialogue_id=f'"{dialogue}"')
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-14.6, 0, -2.4), dialogue_id='"field_ch5_furnace_note"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -14.6, -3.3)
    prop(s, "Prop1", P + "Anvil.tscn", -4.4, 3.2)
    prop(s, "Prop2", P + "OrePile.tscn", 13.4, -3.0, 20)
    chest(s, 5, 6.2, 2.9, FURNACE_TABLE)
    return s


def build_furnace_6():
    s = furnace_screen(6, False)
    decorate(s, random.Random(496), [("Anvil.tscn", -6.0, 3.2, 0), ("OrePile.tscn", 1.0, 3.2, 0)])
    # Tungku raksasa di belakang bosnya, dan cetakan ruang isi yang masih utuh sampai bosnya kalah.
    for n, x in enumerate((2.0, 13.2), start=1):
        prop(s, f"GreatFurnace{n}", P + "Furnace.tscn", x, -3.8, 0, 1.3)
    s.node('[node name="Mould" type="StaticBody3D" parent="Story"]', transform=xf(7.4, 0, -3.8),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch5_s5_boss_won"')
    iron = s.sub("StandardMaterial3D", "MouldIron", albedo_color="Color(0.3, 0.28, 0.32, 1)", metallic=0.5, roughness=0.5)
    ember = s.sub("StandardMaterial3D", "MouldEmber", albedo_color="Color(1, 0.5, 0.16, 1)", emission_enabled="true",
                  emission="Color(1, 0.36, 0.08, 1)", emission_energy_multiplier=1.6)
    for name, material, radius, height, y in (("Shell", iron, 1.25, 1.9, 0.95), ("Band", ember, 1.29, 0.12, 0.6), ("Band2", ember, 1.29, 0.12, 1.35),
                                              ("Mouth", ember, 0.9, 0.06, 1.92)):
        mesh = s.sub("CylinderMesh", f"Mould{name}", material=material, top_radius=radius, bottom_radius=radius, height=height, radial_segments=20)
        s.node(f'[node name="{name}" type="MeshInstance3D" parent="Story/Mould"]', transform=xf(0, y, 0), mesh=mesh)
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Mould"]', transform=xf(0, 1, 0),
           shape=s.sub("CylinderShape3D", "MouldShape", radius=1.3, height=2.0))
    boss_room(s, "boss_ch5_ember_warden", 8.0, 2, "ch5_s5_boss_won", "ch5_s5_07_first_furnace", "ch5_s5_07_first_furnace")
    s.node(f'[node name="WardenBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_ember_warden"', dialogue_id='"ch5_s5_07b_mould_broken"', enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, -3.0, FURNACE_TABLE)
    return s


def halls_screen(n, encounters=True):
    s = path_screen(n, encounters, "halls", (TUNNEL, "from_halls"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    return s


def hammer_wall(s, spots):
    """Palu-palu penepat janji yang berdiri di rak sepanjang dinding utara."""
    haft = s.sub("StandardMaterial3D", "HaftWood", albedo_color="Color(0.42, 0.29, 0.19, 1)", roughness=0.9)
    head = s.sub("StandardMaterial3D", "HeadIron", albedo_color="Color(0.5, 0.52, 0.6, 1)", metallic=0.5, roughness=0.45)
    haft_mesh = s.sub("BoxMesh", "HaftMesh", material=haft, size="Vector3(0.09, 1.2, 0.09)")
    head_mesh = s.sub("BoxMesh", "HeadMesh", material=head, size="Vector3(0.52, 0.3, 0.26)")
    rail_mesh = s.sub("BoxMesh", "RackMesh", material=haft, size="Vector3(3.4, 0.14, 0.5)")
    for n, (x, z) in enumerate(spots, start=1):
        s.node(f'[node name="HammerRack{n}" type="StaticBody3D" parent="Props"]', transform=xf(x, 0, z))
        s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Props/HammerRack{n}"]', transform=xf(0, 0.9, 0),
               shape=s.sub("BoxShape3D", "RackShape", size="Vector3(3.4, 1.8, 0.5)") if n == 1 else 'SubResource("RackShape")')
        s.node(f'[node name="Rail" type="MeshInstance3D" parent="Props/HammerRack{n}"]', transform=xf(0, 0.1, 0), mesh=rail_mesh)
        for k in range(5):
            dx = tidy(-1.32 + k * 0.66)
            s.node(f'[node name="Haft{k + 1}" type="MeshInstance3D" parent="Props/HammerRack{n}"]', transform=xf(dx, 0.76, 0), mesh=haft_mesh)
            s.node(f'[node name="Head{k + 1}" type="MeshInstance3D" parent="Props/HammerRack{n}"]', transform=xf(dx, 1.42, 0), mesh=head_mesh)


def build_halls_1():
    s = halls_screen(1)
    hammer_wall(s, [(-9.0, -3.7), (3.0, -3.7)])
    decorate(s, random.Random(591), [("Barrel.tscn", 9.6, 3.2, 0), ("OrePile.tscn", -4.0, 3.2, 0)])
    return s


def build_halls_2():
    s = halls_screen(2)
    hammer_wall(s, [(6.0, -3.7)])
    decorate(s, random.Random(592), [("Crate.tscn", 1.0, 3.4, 15), ("SongStone.tscn", -12.0, -3.6, 0)])
    chest(s, 2, 14.0, -3.0, HALLS_TABLE)
    return s


def build_halls_3():
    s = halls_screen(3)
    hammer_wall(s, [(-7.0, -3.7)])
    decorate(s, random.Random(593), [("Minecart.tscn", 0.0, 3.0, 90), ("Barrel.tscn", 11.0, 3.4, 0)])
    chest(s, 3, -13.0, -3.0, HALLS_TABLE)
    return s


def build_halls_4():
    s = halls_screen(4, False)
    hammer_wall(s, [(-7.0, -3.7), (7.0, -3.7)])
    rest_fire(s, 0.0, "field_ch5_halls_campfire")
    return s


# Lift di layar 5: X jurangnya. Keranjangnya 2,8 unit di sebelah barat.
LIFTS = (-6.0, 1.6, 9.2)


def build_halls_5():
    """Tiga jurang dengan lift rantai (`CounterweightLifts.gd`): lift rata bila keranjangnya seberat yang dibawa pemain,
    jadi pemberatnya dibagi dua tiga kali (8, 4, 2, 1). Raknya berisi sembilan, supaya mengambil semuanya gagal. Tanpa
    pertarungan acak, karena kembali dari arena mengulang isinya."""
    s = halls_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    solved = "ch5_halls_lifts_locked"
    dark = s.sub("StandardMaterial3D", "PitDark", albedo_color="Color(0.015, 0.015, 0.03, 1)", roughness=1.0, metallic_specular=0.0)
    rim = s.sub("StandardMaterial3D", "RimStone", albedo_color="Color(0.4, 0.4, 0.48, 1)", roughness=0.9)
    wood = s.sub("StandardMaterial3D", "DeckWood", albedo_color="Color(0.46, 0.31, 0.2, 1)", roughness=0.9)
    iron = s.sub("StandardMaterial3D", "LiftIron", albedo_color="Color(0.42, 0.43, 0.5, 1)", metallic=0.5, roughness=0.5)
    brass = s.sub("StandardMaterial3D", "LiftBrass", albedo_color="Color(0.84, 0.63, 0.3, 1)", metallic=0.4, roughness=0.45)
    pit_mesh = s.sub("BoxMesh", "PitMesh", material=dark, size="Vector3(2.6, 0.02, 9.6)")
    rim_mesh = s.sub("BoxMesh", "RimMesh", material=rim, size="Vector3(0.16, 0.08, 9.6)")
    deck_mesh = s.sub("BoxMesh", "DeckMesh", material=wood, size="Vector3(2.5, 0.1, 3.0)")
    edge_mesh = s.sub("BoxMesh", "EdgeMesh", material=iron, size="Vector3(2.52, 0.14, 0.14)")
    chain_mesh = s.sub("CylinderMesh", "ChainMesh", material=brass, top_radius=0.04, bottom_radius=0.04, height=7.0, radial_segments=6)
    post_mesh = s.sub("BoxMesh", "PostMesh", material=iron, size="Vector3(0.14, 2.6, 0.14)")
    arm_mesh = s.sub("BoxMesh", "ArmMesh", material=iron, size="Vector3(1.2, 0.12, 0.12)")
    rope_mesh = s.sub("CylinderMesh", "RopeMesh", material=brass, top_radius=0.03, bottom_radius=0.03, height=1.4, radial_segments=6)
    basket_mesh = s.sub("CylinderMesh", "BasketMesh", material=wood, top_radius=0.5, bottom_radius=0.38, height=0.6, radial_segments=12)
    hoop_mesh = s.sub("TorusMesh", "HoopMesh", material=iron, inner_radius=0.46, outer_radius=0.54, rings=16, ring_segments=6)
    side_shape = s.sub("BoxShape3D", "PitSide", size="Vector3(2.4, 3, 3.6)")
    gate_shape = s.sub("BoxShape3D", "PitGate", size="Vector3(2.4, 3, 3.0)")
    basket_shape = s.sub("CylinderShape3D", "BasketShape", radius=0.55, height=2.0)
    lift_post_shape = s.sub("BoxShape3D", "LiftPostShape", size="Vector3(0.3, 2, 0.3)")
    s.node('[node name="Lifts" type="Node3D" parent="Story"]', script=s.res("Script", "res://scripts/world/CounterweightLifts.gd"),
           solved_flag=f'"{solved}"', rack_weights=9)
    for n, x in enumerate(LIFTS, start=1):
        s.node(f'[node name="Pit{n}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.02, 0), mesh=pit_mesh, cast_shadow=0)
        for side in (-1, 1):
            s.node(f'[node name="PitRim{n}{"L" if side < 0 else "R"}" type="MeshInstance3D" parent="Props"]',
                   transform=xf(tidy(x + 1.38 * side), 0.03, 0), mesh=rim_mesh)
        for name, z in (("North", -2.8), ("South", 3.8)):
            s.node(f'[node name="Pit{n}{name}" type="CollisionShape3D" parent="Walls"]', transform=xf(x, 1.5, z), shape=side_shape)
        lift = f"Story/Lifts/Lift{n}"
        s.node(f'[node name="Lift{n}" type="StaticBody3D" parent="Story/Lifts"]', transform=xf(x, 0, ROAD_Z))
        s.node(f'[node name="Gate" type="CollisionShape3D" parent="{lift}"]', transform=xf(0, 1.5, 0), shape=gate_shape)
        s.node(f'[node name="Platform" type="Node3D" parent="{lift}"]')
        s.node(f'[node name="Deck" type="MeshInstance3D" parent="{lift}/Platform"]', transform=xf(0, 0.0, 0), mesh=deck_mesh)
        for side, z in (("N", -1.5), ("S", 1.5)):
            s.node(f'[node name="Edge{side}" type="MeshInstance3D" parent="{lift}/Platform"]', transform=xf(0, 0.03, z), mesh=edge_mesh)
            for k, dx in enumerate((-1.14, 1.14), start=1):
                s.node(f'[node name="Chain{side}{k}" type="MeshInstance3D" parent="{lift}/Platform"]', transform=xf(dx, 3.5, z), mesh=chain_mesh)
        # Keranjang penyeimbang di tiang, di sisi barat jurangnya.
        bx, bz = tidy(x - 2.8), -2.9
        s.node(f'[node name="Post{n}" type="MeshInstance3D" parent="Props"]', transform=xf(tidy(bx - 0.9), 1.3, bz), mesh=post_mesh)
        s.node(f'[node name="PostShape{n}" type="CollisionShape3D" parent="Walls"]', transform=xf(tidy(bx - 0.9), 1, bz), shape=lift_post_shape)
        s.node(f'[node name="Arm{n}" type="MeshInstance3D" parent="Props"]', transform=xf(tidy(bx - 0.4), 2.54, bz), mesh=arm_mesh)
        s.node(f'[node name="Rope{n}" type="MeshInstance3D" parent="Props"]', transform=xf(bx, 1.8, bz), mesh=rope_mesh)
        s.node(f'[node name="Basket{n}" type="MeshInstance3D" parent="Props"]', transform=xf(bx, 0.8, bz), mesh=basket_mesh)
        s.node(f'[node name="Hoop{n}" type="MeshInstance3D" parent="Props"]', transform=xf(bx, 1.08, bz), mesh=hoop_mesh)
        s.node(f'[node name="Basket{n}" type="CollisionShape3D" parent="Walls"]', transform=xf(bx, 1, bz), shape=basket_shape)
        s.node(f'[node name="Count" type="Label3D" parent="{lift}"]', transform=xf(-2.8, 1.62, tidy(bz - ROAD_Z + 0.56)), text='"0"',
               font_size=72, outline_size=20, pixel_size=0.006, modulate="Color(1, 0.9, 0.6, 1)", billboard=1)
        s.node(f'[node name="BasketUse{n}" parent="Story" instance={inspect}]', transform=xf(bx, 0, -1.9), dialogue_id=f'"field_ch5_halls_basket_{n}"',
               blocked_by_flag=f'"{solved}"')
    # Rak pemberat dan papan petunjuk di ruang pertama.
    prop(s, "WeightRack", P + "OrePile.tscn", -12.6, -3.2, 0, 1.0)
    s.node(f'[node name="Rack" parent="Story" instance={inspect}]', transform=xf(-12.6, 0, -1.7), dialogue_id='"field_ch5_halls_rack"',
           blocked_by_flag=f'"{solved}"')
    prop(s, "NoteStone", P + "SongStone.tscn", -15.4, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-15.4, 0, -2.3), dialogue_id='"field_ch5_halls_note"')
    lock = s.sub("BoxShape3D", "LockShape", size="Vector3(1.0, 2, 9.2)")
    s.node('[node name="LockTrigger" type="Area3D" parent="Story"]', transform=xf(12.4, 0, 0), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"), dialogue_id='"ch5_halls_lifts_lock"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/LockTrigger"]', transform=xf(0, 1, 0), shape=lock)
    wheel(s, "LockWheel", 14.0, -2.6)
    chest(s, 5, 4.6, 2.9, HALLS_TABLE)
    return s


def build_halls_6():
    s = halls_screen(6, False)
    hammer_wall(s, [(-8.0, -3.7), (-3.0, -3.7), (2.6, -3.7), (12.6, -3.7)])
    decorate(s, random.Random(596), [])
    # Dudukan ruang isi yang sudah kosong.
    iron = s.sub("StandardMaterial3D", "CradleIron", albedo_color="Color(0.3, 0.3, 0.36, 1)", metallic=0.5, roughness=0.5)
    for n, dx in enumerate((-0.8, 0.8), start=1):
        s.node(f'[node name="Cradle{n}" type="MeshInstance3D" parent="Props"]', transform=xf(tidy(7.6 + dx), 0.3, -3.6),
               mesh=s.sub("BoxMesh", f"CradleMesh{n}", material=iron, size="Vector3(0.24, 0.6, 1.6)"))
    s.node('[node name="CradleShape" type="CollisionShape3D" parent="Walls"]', transform=xf(7.6, 1, -3.6),
           shape=s.sub("BoxShape3D", "CradleBox", size="Vector3(1.9, 2, 1.6)"))
    s.node(f'[node name="CradleInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(7.6, 0, -2.2), dialogue_id='"inspect_ch5_halls_cradle"', required_flag='"ch5_s6_boss_won"')
    boss_room(s, "boss_ch5_morgrund", 8.0, 2, "ch5_s6_boss_won", "ch5_s6_07_thousand_hammers", "ch5_s6_07_thousand_hammers")
    s.node(f'[node name="MorgrundBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_morgrund"', dialogue_id='"ch5_s6_07b_empty_cradle"', enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, 2.9, HALLS_TABLE)
    return s


def story_area(s, name, x, dialogue):
    s.node(f'[node name="{name}" type="Area3D" parent="Story"]', transform=xf(x, 0, 0), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"), dialogue_id=f'"{dialogue}"')
    s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}"]', transform=xf(0, 1, 0),
           shape=s.sub("BoxShape3D", f"{name}Shape", size="Vector3(1.2, 2, 9.2)"))


def shipyard_screen(n, encounters=True):
    s = path_screen(n, encounters, "shipyard", (PALM_REEF, "from_shipyard"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    return s


def build_shipyard_1():
    s = shipyard_screen(1)
    decorate(s, random.Random(701), [("Crate.tscn", -9.0, -3.4, 10), ("Coral.tscn", 4.0, -3.5, 0), ("Barrel.tscn", 9.6, 3.2, 0), ("Coral.tscn", -3.6, 3.3, 70)])
    return s


def build_shipyard_2():
    s = shipyard_screen(2)
    decorate(s, random.Random(702), [("Sack.tscn", 1.0, 3.4, 0), ("Crate.tscn", 2.2, 3.4, 20), ("Coral.tscn", -12.0, -3.4, 40)])
    chest(s, 2, 14.0, -3.0, SHIPYARD_TABLE)
    return s


def build_shipyard_3():
    s = shipyard_screen(3)
    decorate(s, random.Random(703), [("Rowboat.tscn", -2.0, 3.2, 90), ("Barrel.tscn", 11.0, 3.4, 0), ("Coral.tscn", -7.0, -3.5, 10)])
    chest(s, 3, -13.0, -3.0, SHIPYARD_TABLE)
    return s


def build_shipyard_4():
    s = shipyard_screen(4, False)
    decorate(s, random.Random(704), [("Crate.tscn", -7.0, -3.4, 0), ("Barrel.tscn", -5.8, -3.5, 0), ("Coral.tscn", 7.0, -3.5, 30)])
    rest_fire(s, 0.0, "field_ch5_shipyard_campfire")
    return s


# Saluran laut di layar 5: X-nya, dan apakah ada rakit (hanya bisa dilewati saat pasang).
TIDES = ((1, -7.0, False), (2, 0.5, True), (3, 8.0, False))


def build_shipyard_5():
    """Tiga saluran pasang surut (`TideGates.gd`): dua jalan pasir yang terbuka saat surut, dan satu rakit yang rata saat
    pasang. Tuas di ujung timur menghentikan laut. Tanpa pertarungan acak, supaya airnya tidak diulang dari awal."""
    s = shipyard_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    wet = s.sub("StandardMaterial3D", "WetSand", albedo_color="Color(0.38, 0.32, 0.24, 1)", roughness=0.6)
    rim = s.sub("StandardMaterial3D", "RimStone", albedo_color="Color(0.42, 0.44, 0.48, 1)", roughness=0.9)
    wood = s.sub("StandardMaterial3D", "RaftWood", albedo_color="Color(0.5, 0.35, 0.22, 1)", roughness=0.9)
    rope = s.sub("StandardMaterial3D", "RaftRope", albedo_color="Color(0.76, 0.64, 0.42, 1)", roughness=0.95)
    red = s.sub("StandardMaterial3D", "GaugeRed", albedo_color="Color(0.86, 0.3, 0.24, 1)", emission_enabled="true",
                emission="Color(0.7, 0.16, 0.1, 1)", emission_energy_multiplier=0.8)
    pale = s.sub("StandardMaterial3D", "GaugePale", albedo_color="Color(0.86, 0.84, 0.76, 1)", roughness=0.8)
    bed_mesh = s.sub("BoxMesh", "BedMesh", material=wet, size="Vector3(2.4, 0.02, 9.6)")
    rim_mesh = s.sub("BoxMesh", "RimMesh", material=rim, size="Vector3(0.18, 0.06, 9.6)")
    water_mesh = s.sub("PlaneMesh", "TideStrip", material=s.res("Material", "res://assets/textures/mat_water.tres"), size="Vector2(2.4, 9.6)")
    log_mesh = s.sub("BoxMesh", "LogMesh", material=wood, size="Vector3(2.5, 0.16, 0.44)")
    rope_mesh = s.sub("BoxMesh", "RopeMesh", material=rope, size="Vector3(0.12, 0.19, 3.0)")
    gate_shape = s.sub("BoxShape3D", "TideGate", size="Vector3(2.4, 3, 9.8)")
    raft_gate = s.sub("BoxShape3D", "RaftGate", size="Vector3(2.4, 3, 3.0)")
    side_shape = s.sub("BoxShape3D", "RaftSide", size="Vector3(2.4, 3, 3.6)")
    s.node('[node name="Tides" type="Node3D" parent="Story" node_paths=PackedStringArray("player", "gauge")]',
           script=s.res("Script", "res://scripts/world/TideGates.gd"), solved_flag='"ch5_shipyard_sluice_set"',
           player='NodePath("../../Player")', gauge='NodePath("../../Props/GaugeBob")')
    for n, x, has_raft in TIDES:
        s.node(f'[node name="Bed{n}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.02, 0), mesh=bed_mesh)
        for side in (-1, 1):
            s.node(f'[node name="Rim{n}{"L" if side < 0 else "R"}" type="MeshInstance3D" parent="Props"]',
                   transform=xf(tidy(x + 1.29 * side), 0.03, 0), mesh=rim_mesh)
        channel = f"Story/Tides/Channel{n}"
        s.node(f'[node name="Channel{n}" type="StaticBody3D" parent="Story/Tides"]', transform=xf(x, 0, 0))
        s.node(f'[node name="Gate" type="CollisionShape3D" parent="{channel}"]', transform=xf(0, 1.5, ROAD_Z if has_raft else 0),
               shape=raft_gate if has_raft else gate_shape)
        s.node(f'[node name="Water" type="MeshInstance3D" parent="{channel}"]', transform=xf(0, 0.05, 0), cast_shadow=0, mesh=water_mesh,
               **{"instance_shader_parameters/half_size": "Vector2(1.2, 4.8)", "instance_shader_parameters/shore_sides": "Vector4(1, 1, 0, 0)"})
        if has_raft:
            s.node(f'[node name="Raft" type="Node3D" parent="{channel}"]')
            for k in range(6):
                s.node(f'[node name="Log{k + 1}" type="MeshInstance3D" parent="{channel}/Raft"]',
                       transform=xf(0, 0.02, tidy(ROAD_Z - 1.25 + k * 0.5)), mesh=log_mesh)
            for k, dx in enumerate((-0.9, 0.9), start=1):
                s.node(f'[node name="Rope{k}" type="MeshInstance3D" parent="{channel}/Raft"]', transform=xf(dx, 0.02, ROAD_Z), mesh=rope_mesh)
            for name, z in (("North", -2.8), ("South", 3.8)):
                s.node(f'[node name="Raft{name}" type="CollisionShape3D" parent="Walls"]', transform=xf(x, 1.5, z), shape=side_shape)
    # Tiang ukur dengan bandul merah: di bawah berarti surut, di atas berarti pasang.
    gx, gz = -11.6, -3.0
    s.node('[node name="GaugePost" type="MeshInstance3D" parent="Props"]', transform=xf(gx, 1.2, gz),
           mesh=s.sub("BoxMesh", "GaugePostMesh", material=pale, size="Vector3(0.34, 2.4, 0.14)"))
    for n, y in enumerate((0.6, 1.25, 1.9), start=1):
        s.node(f'[node name="GaugeMark{n}" type="MeshInstance3D" parent="Props"]', transform=xf(gx, y, tidy(gz + 0.08)),
               mesh=s.sub("BoxMesh", f"GaugeMarkMesh{n}", material=rim, size=f"Vector3({0.34 if n != 2 else 0.2}, 0.05, 0.04)"))
    s.node('[node name="GaugeBob" type="MeshInstance3D" parent="Props"]', transform=xf(gx, 0.6, tidy(gz + 0.2)),
           mesh=s.sub("SphereMesh", "GaugeBobMesh", material=red, radius=0.17, height=0.34, radial_segments=14, rings=8))
    s.node('[node name="GaugeShape" type="CollisionShape3D" parent="Walls"]', transform=xf(gx, 1, gz),
           shape=s.sub("BoxShape3D", "GaugeBox", size="Vector3(0.6, 2, 0.4)"))
    prop(s, "NoteBoard", P + "RedMarker.tscn", -14.6, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-14.6, 0, -2.4), dialogue_id='"field_ch5_shipyard_note"')
    story_area(s, "SluiceTrigger", 12.4, "ch5_shipyard_sluice")
    wheel(s, "SluiceWheel", 14.0, -2.6)
    prop(s, "Prop1", P + "Coral.tscn", -3.4, -3.5, 20)
    prop(s, "Prop2", P + "Crate.tscn", 4.6, -3.4, 10)
    chest(s, 5, 4.4, 2.9, SHIPYARD_TABLE)
    return s


def build_shipyard_6():
    s = shipyard_screen(6, False)
    prop(s, "Hull", P + "ShipFrame.tscn", 0.6, -3.5, 0, 0.9)
    decorate(s, random.Random(706), [("Crate.tscn", -7.0, -3.4, 0), ("Barrel.tscn", -5.8, -3.5, 0), ("Crate.tscn", 12.6, -3.2, 15)])
    boss_room(s, "boss_ch5_drusk", 8.0, 2, "ch5_s7_boss_won", "ch5_s7_07_coral_shipyard", "ch5_s7_07_coral_shipyard")
    s.node(f'[node name="DruskBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_drusk"', dialogue_id='"ch5_s7_07b_sand_ship"', enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, 2.9, SHIPYARD_TABLE)
    return s


def fortress_screen(n, encounters=True):
    s = path_screen(n, encounters, "fortress", (RAVEN_HILL, "from_fortress"))
    dungeon.lamps(s, "Light", "Torch.tscn")
    actor_fill(s)
    return s


def actor_fill(s):
    """Cahaya tanpa bayangan yang hanya mengenai tokoh, supaya wajahnya terbaca di malam hari."""
    for n, x in enumerate((-9.0, 9.0), start=1):
        s.node(f'[node name="ActorFill{n}" type="OmniLight3D" parent="."]', transform=xf(x, 4.0, 5.0), light_color="Color(0.8, 0.84, 1, 1)",
               light_energy=0.7, omni_range=14.0, light_cull_mask=2)


def build_fortress_1():
    s = fortress_screen(1)
    decorate(s, random.Random(801), [("Crate.tscn", -9.0, -3.4, 10), ("ArmorStand.tscn", 3.0, -3.5, 0), ("ArmorStand.tscn", 6.0, -3.5, 0), ("Barrel.tscn", 9.6, 3.2, 0)])
    return s


def build_fortress_2():
    s = fortress_screen(2)
    decorate(s, random.Random(802), [("Sack.tscn", 1.0, 3.4, 0), ("Sack.tscn", 2.2, 3.4, 20), ("RavenCage.tscn", -11.0, -3.4, 0)])
    chest(s, 2, 14.0, -3.0, FORT_TABLE)
    return s


def build_fortress_3():
    s = fortress_screen(3)
    decorate(s, random.Random(803), [("Sack.tscn", -2.0, 3.3, 0), ("HarvestSheaf.tscn", 11.0, 3.4, 0), ("ArmorStand.tscn", -7.0, -3.5, 0)])
    chest(s, 3, -13.0, -3.0, FORT_TABLE)
    return s


def build_fortress_4():
    s = fortress_screen(4, False)
    decorate(s, random.Random(804), [("Table.tscn", -6.4, -3.2, 0), ("Barrel.tscn", -4.4, -3.5, 0), ("Shelf.tscn", 7.0, -3.6, 0)])
    rest_fire(s, 0.0, "field_ch5_fort_campfire")
    return s


# Pintu ruang jaga berdiri di depan tembok utara, jadi temboknya tidak perlu dilubangi; sama dengan `DOOR_Z` di `WatchBells.gd`.
WATCH_DOOR_Z = -4.25
# Pos jaga di layar 5 dan loncengnya: X, ukuran, dan urutan pos yang dikosongkan (0 = paling barat).
WATCH_POSTS = (-5.0, 1.0, 7.0)
WATCH_BELLS = (("small", -13.0, 0.4, (2, 1, 0)), ("medium", -11.0, 0.55, (1, 2, 0)), ("large", -9.0, 0.72, (0, 1, 2)))


def build_fortress_5():
    """Tiga pos penjaga (`WatchBells.gd`): lonceng besar mengosongkannya dari barat ke timur, searah jalan pemain. Lonceng
    bubar di ujung timur membuka semuanya. Tanpa pertarungan acak, supaya pergantiannya tidak diulang."""
    s = fortress_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    sprite, shadow = s.res("Script", "res://scripts/utils/CharacterSprite3D.gd"), s.res("PackedScene", "res://scenes/world/BlobShadow.tscn")
    wood = s.sub("StandardMaterial3D", "BellWood", albedo_color="Color(0.38, 0.27, 0.18, 1)", roughness=0.9)
    cloth = s.sub("StandardMaterial3D", "PostCloth", albedo_color="Color(0.44, 0.12, 0.16, 1)", roughness=0.95)
    orders = ", ".join(f'"ch5_fort_bell_{key}": PackedInt32Array({", ".join(map(str, order))})' for key, _, _, order in WATCH_BELLS)
    s.node('[node name="Watch" type="Node3D" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/WatchBells.gd"), solved_flag='"ch5_fort_posts_dismissed"',
           caught_dialogue_id='"field_ch5_fort_caught"', guard_id='"npc_ch5_raven_soldier"', player='NodePath("../../Player")',
           bell_orders="Dictionary[String, PackedInt32Array]({" + orders + "})")
    gate = s.sub("BoxShape3D", "PostGate", size="Vector3(0.7, 3, 10)")
    doorway = s.res("PackedScene", P + "StoneDoorway.tscn")
    black = s.sub("StandardMaterial3D", "DoorBlack", shading_mode=0, albedo_color="Color(0.015, 0.015, 0.025, 1)")
    shade = s.sub("QuadMesh", "DoorShade", material=black, size="Vector2(1.6, 2.42)")
    carpet = s.sub("BoxMesh", "PostCarpet", material=cloth, size="Vector3(1.5, 0.02, 9.2)")
    for n, x in enumerate(WATCH_POSTS, start=1):
        post = f"Story/Watch/Post{n}"
        s.node(f'[node name="Post{n}" type="StaticBody3D" parent="Story/Watch"]', transform=xf(x, 0, 0))
        s.node(f'[node name="Gate" type="CollisionShape3D" parent="{post}"]', transform=xf(0, 1.5, 0), shape=gate)
        # Pintu ruang jaga: penjaga yang selesai masuk ke sini, dan penggantinya keluar dari sini.
        s.node(f'[node name="Door" parent="{post}" instance={doorway}]', transform=xf(0, 0, WATCH_DOOR_Z))
        s.node(f'[node name="Shade" type="MeshInstance3D" parent="{post}"]', transform=xf(0, 1.21, tidy(WATCH_DOOR_Z - 0.13)),
               visible="false", mesh=shade)
        s.node(f'[node name="Carpet{n}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.02, 0), mesh=carpet)
        for k, z in enumerate((-2.4, 0.0, 2.4), start=1):
            s.node(f'[node name="Guard{k}" type="Sprite3D" parent="{post}"]', transform=xf(0, 0.5, z), pixel_size=0.0078125,
                   billboard=2, shaded="true", alpha_cut=1, texture_filter=0, script=sprite)
            s.node(f'[node name="Shadow" parent="{post}/Guard{k}" node_paths=PackedStringArray("sprite") instance={shadow}]',
                   transform=xf(0, -0.5, 0), sprite='NodePath("..")')
    for key, x, size, _ in WATCH_BELLS:
        for side in (-1, 1):
            s.node(f'[node name="BellPost{key}{"L" if side < 0 else "R"}" type="MeshInstance3D" parent="Props"]', transform=xf(tidy(x + side * 0.55), 0.85, -3.4),
                   mesh=s.sub("BoxMesh", "BellPostMesh", material=wood, size="Vector3(0.12, 1.7, 0.12)"))
        s.node(f'[node name="BellBeam{key}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 1.74, -3.4),
               mesh=s.sub("BoxMesh", "BellBeamMesh", material=wood, size="Vector3(1.4, 0.14, 0.16)"))
        s.node(f'[node name="Bell{key}" type="MeshInstance3D" parent="Props"]', transform=xf(x, 1.7, -3.4, 0, tidy(size * 1.12)),
               mesh=s.res("ArrayMesh", "res://assets/meshes/prop_bell.res"))
        s.node(f'[node name="BellShape{key}" type="CollisionShape3D" parent="Walls"]', transform=xf(x, 1, -3.4),
               shape=s.sub("BoxShape3D", "BellShape", size="Vector3(1.3, 2, 0.4)"))
        s.node(f'[node name="Ring{key}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.4), dialogue_id=f'"field_ch5_fort_bell_{key}"',
               blocked_by_flag='"ch5_fort_posts_dismissed"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -14.8, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-14.8, 0, -2.4), dialogue_id='"field_ch5_fort_note"')
    story_area(s, "MasterBell", 12.2, "ch5_fort_master_bell")
    prop(s, "MasterBellProp", P + "FogBell.tscn", 14.0, -2.8)
    chest(s, 5, 4.0, 3.0, FORT_TABLE)
    return s


def build_fortress_6():
    s = fortress_screen(6, False)
    # Ruang isi: silinder besi hitam di tengah ruangan paling atas.
    iron = s.sub("StandardMaterial3D", "ChamberIron", albedo_color="Color(0.17, 0.17, 0.21, 1)", roughness=0.45, metallic=0.5)
    band = s.sub("StandardMaterial3D", "ChamberBand", albedo_color="Color(0.5, 0.38, 0.24, 1)", roughness=0.4, metallic=0.5)
    s.node('[node name="Chamber" type="MeshInstance3D" parent="Props"]', transform=xf(11.0, 1.5, -2.7),
           mesh=s.sub("CylinderMesh", "ChamberMesh", material=iron, top_radius=1.05, bottom_radius=1.15, height=3.0, radial_segments=20))
    for n, y in enumerate((0.4, 1.5, 2.6), start=1):
        s.node(f'[node name="ChamberBand{n}" type="MeshInstance3D" parent="Props"]', transform=xf(11.0, y, -2.7),
               mesh=s.sub("CylinderMesh", "ChamberBandMesh", material=band, top_radius=1.2, bottom_radius=1.2, height=0.2, radial_segments=20))
    s.node('[node name="ChamberShape" type="CollisionShape3D" parent="Walls"]', transform=xf(11.0, 1.5, -2.7),
           shape=s.sub("CylinderShape3D", "ChamberBox", radius=1.2, height=3.0))
    decorate(s, random.Random(806), [("ArmorStand.tscn", -8.0, -3.5, 0), ("ArmorStand.tscn", -4.0, -3.5, 0), ("ArmorStand.tscn", 0.0, -3.5, 0)])
    boss_room(s, "boss_ch5_drace", 8.0, 2, "ch5_s8_boss_won", "ch5_s8_07_raven_fortress", "ch5_s8_07_raven_fortress")
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    for n, z in enumerate((-1.6, 2.4), start=1):
        s.node(f'[node name="Guard{n}" parent="Actors" instance={npc}]', transform=xf(8.7, 0, z), npc_id='"mon_ch5_keep_guard"', facing=2,
               blocked_by_flag='"ch5_s8_boss_won"')
    s.node(f'[node name="DraceBeaten" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch5_drace"', dialogue_id='"ch5_s8_07b_hollow_iron"', enter_node_id='"start"', facing=2)
    chest(s, 6, -11.0, 2.9, FORT_TABLE)
    return s


def build_grain_road():
    """Jalan gandum di bawah tembok Ravenholt (5.8.1): Kees dan kereta gandumnya. Hanya dimasuki sekali."""
    s = cliff_path(1, None, (dungeon_map(), "southern_ravenholt"), False, "grainroad", "RavenholtRoad", "southern_ravenholt_road", {"half": 15})
    actor_fill(s)
    prop(s, "Wagon", P + "FarmCart.tscn", -7.4, -1.6, 90)
    decorate(s, random.Random(811), [("Sack.tscn", -5.2, -2.6, 0), ("Sack.tscn", -4.4, -3.0, 40), ("Sack.tscn", -9.6, -2.8, 80), ("HarvestSheaf.tscn", 4.0, -3.3, 0),
                                     ("HarvestBale.tscn", 7.0, 3.3, 10)])
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    s.node(f'[node name="Kees" parent="Actors" instance={npc}]', transform=xf(-3.4, 0, -0.9), npc_id='"npc_ch5_amber_kees"', facing=6,
           dialogue_ids='Array[String](["ch5_s8_01a_wheat_caravan"])')
    story_area(s, "CaravanTrigger", 0.2, "ch5_s8_01a_wheat_caravan")
    return s


def build_raven_hill():
    """Jalan naik di balik gerbang barat, dan pintu Benteng Gagak (5.8.7)."""
    s = cliff_path(1, None, (RAVENHOLT, "from_hill"), False, "ravenhill", "RavenholtHill", "southern_ravenholt_hill", {"half": 15})
    actor_fill(s)
    dungeon.north_door(s, "DoorFortress", -6.0, branch.DEFAULT_NORTH, "stone", "res://scenes/world/chapter4/RavenFortress1.tscn", "from_south",
                       "ch5_s8_fort_entered", "inspect_ch5_raven_fort_door")
    prop(s, "Lamp1", P + "Torch.tscn", -8.0, -3.4)
    prop(s, "Lamp2", P + "Torch.tscn", -4.0, -3.4)
    decorate(s, random.Random(812), [("Rock.tscn", -12.0, -3.0, 0), ("Crate.tscn", 2.0, -3.3, 50), ("Barrel.tscn", 9.6, 3.2, 90), ("RavenCage.tscn", 5.0, -3.4, 0)])
    # Benteng di belakang pintunya, hanya tampilan jauh.
    s.node('[node name="Fortress" type="Node3D" parent="."]')
    prop(s, "Keep", P + "FortKeep.tscn", -6.0, -14.0, 0, 1.0, parent="Fortress")
    for n, x in enumerate((-15.0, 3.0), start=1):
        prop(s, f"Tower{n}", P + "FortTower.tscn", x, -12.0, 0, 1.0, parent="Fortress")
    story_area(s, "CloaksTrigger", -1.6, "ch5_s8_07a_borrowed_cloaks")
    return s


def build_coast():
    """Pantai di luar Palmreach (5.7.1): enam kapal hitam di teluk, dihitung Lucan. Hanya dimasuki sekali."""
    s = cliff_path(1, (PALMREACH, "from_world"), (dungeon_map(), "southern_palmreach"), False, "coast", "PalmreachCoast", "southern_palmreach_coast",
                   {"bridge": True, "half": 15})
    s.nodes = [node for node in s.nodes if '[node name="FarTower' not in node]
    s.node('[node name="Ships" type="Node3D" parent="."]')
    # Kapal ketiga dari kiri duduk lebih rendah: muatannya terlalu berat.
    for n, (x, z, low) in enumerate(((-13.6, -9.4, 0.0), (-8.8, -8.4, 0.0), (-4.0, -7.6, 0.16), (0.8, -8.6, 0.0), (5.6, -7.8, 0.0), (10.4, -9.0, 0.0)), start=1):
        prop(s, f"BlackShip{n}", P + "BlackShip.tscn", x, z, 180, 0.2, y=tidy(-0.02 - low), parent="Ships")
    decorate(s, random.Random(711), [])
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    s.node(f'[node name="Lucan" parent="Actors" instance={npc}]', transform=xf(-4.6, 0, -0.9), npc_id='"npc_ch5_palm_lucan"', facing=4,
           dialogue_ids='Array[String](["ch5_s7_01_black_sails"])')
    story_area(s, "BayTrigger", -1.0, "ch5_s7_01_black_sails")
    return s


def build_reef():
    """Pantai Karang di balik gerbang barat: Rafe, Camar Buta, dan pintu besi Galangan Karang (5.7.7)."""
    s = cliff_path(1, None, (PALMREACH, "from_reef"), False, "reef", "PalmreachReef", "southern_palmreach_reef", {"half": 15})
    dungeon.north_door(s, "DoorShipyard", -6.0, branch.DEFAULT_NORTH, "stone", "res://scenes/world/chapter4/CoralShipyard1.tscn", "from_south",
                       "ch5_s7_gate_open", "inspect_ch5_palm_iron_door")
    decorate(s, random.Random(712), [("Coral.tscn", -12.0, -3.0, 0), ("Coral.tscn", 2.0, -3.3, 50), ("Coral.tscn", 9.6, 3.2, 90), ("Crate.tscn", -9.4, -3.3, 10)])
    s.node('[node name="Boats" type="Node3D" parent="."]')
    prop(s, "Gull", P + "Rowboat.tscn", -9.0, 6.6, 90, parent="Boats")
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    s.node(f'[node name="Rafe" parent="Actors" instance={npc}]', transform=xf(-7.6, 0, -0.6), npc_id='"char_ch5_rafe"', facing=6,
           blocked_by_flag='"ch5_s7_07_done"', dialogue_ids='Array[String](["ch5_s7_07a_royal_password", "field_ch5_rafe_reef"])')
    story_area(s, "PasswordTrigger", -1.6, "ch5_s7_07a_royal_password")
    return s


# Lubang lift di mulut gunung: pusat lantainya (X, Z), ukuran liftnya, dan ukuran lubangnya.
LIFT_X, LIFT_Z, LIFT_SCALE = -10.4, 0.4, 1.5
SHAFT_WIDTH, SHAFT_LENGTH = 3.2, 2.8
# Tinggi rangka tempat rantainya bergantung.
LIFT_FRAME = 5.2


def build_lift():
    """Mulut gunung Deepanvil (5.6.1): Gimble dan lift rantainya. Selalu dilewati untuk masuk dan keluar kota.
    Setelah 5.6.1 liftnya dijalankan sendiri lewat `field_ch5_deep_lift_down`."""
    s = cliff_path(1, None, (dungeon_map(), "southern_deepanvil"), False, "halls", "DeepanvilLift", "southern_deepanvil_lift", {"half": 15})
    dungeon.lamps(s, "Light", "Lamp.tscn", half=14.0)
    decorate(s, random.Random(601), [("Crate.tscn", -5.0, -3.2, 10), ("Barrel.tscn", -3.8, -3.3, 0), ("Minecart.tscn", 4.0, 3.0, 90)])
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    # Di samping pintu lift, supaya rombongan lewat di depannya.
    s.node(f'[node name="Gimble" parent="Actors" instance={npc}]', transform=xf(-7.6, 0, -1.3), npc_id='"char_ch5_gimble"', facing=6,
           dialogue_ids='Array[String](["ch5_s6_01_under_mountain"])', blocked_by_flag='"ch5_s6_lift_ridden"')
    s.node(f'[node name="LiftDown" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(LIFT_X + 2.4, 0, 0.5),
           dialogue_id='"field_ch5_deep_lift_down"')
    story_area(s, "LiftTrigger", -4.6, "ch5_s6_01_under_mountain")
    lift_shaft(s)
    # Di luar `Props`, supaya OcclusionFader tidak membuatnya tembus pandang selama Raiden di dalamnya.
    s.node('[node name="Ride" type="Node3D" parent="."]')
    # Lantainya hampir rata dengan tanah, jadi rombongan tidak perlu melangkah naik.
    prop(s, "Lift", P + "ChainLift.tscn", LIFT_X, LIFT_Z, 0, LIFT_SCALE, parent="Ride", y=0.02 - 0.18 * LIFT_SCALE)
    # Lampu lift hanya mengenai sprite, supaya wajah penumpangnya terlihat; ikut turun bersama liftnya.
    s.node('[node name="ActorFill" type="OmniLight3D" parent="Ride/Lift"]', transform=xf(0, 1.3, 1.4), light_color="Color(1, 0.86, 0.66, 1)",
           light_energy=0.9, light_cull_mask=2, omni_range=2.6)
    script = s.res("Script", "res://scripts/world/LiftRideCutscene.gd")
    shared = {"transform": xf(LIFT_X, 0, LIFT_Z), "script": script, "lift": 'NodePath("../Lift")',
              "player": 'NodePath("../../Player")', "camera_rig": 'NodePath("../../CameraRig")'}
    s.node('[node name="Board" type="Node3D" parent="Ride" node_paths=PackedStringArray("lift", "player", "camera_rig", "operator")]',
           **shared, cutscene_id='"deepanvil_lift_board"', dialogue_id='"ch5_s6_01_under_mountain"', operator='NodePath("../../Actors/Gimble")')
    chains = ", ".join(f'NodePath("../Lift/Chain{n}")' for n in range(1, 5))
    s.node('[node name="Descend" type="Node3D" parent="Ride" node_paths=PackedStringArray("lift", "player", "camera_rig", "chains")]',
           **shared, cutscene_id='"deepanvil_lift_descend"', act=1, chains=f"[{chains}]", chain_top=LIFT_FRAME,
           sound_id='"sfx_chain_lift"', dust_scene=s.res("PackedScene", P + "StepDust.tscn"))
    return s


def lift_shaft(s):
    """Melubangi tanah untuk lift, lalu memasang dinding lubang, bingkai kayu, dan rangka gantungannya."""
    x0, x1 = tidy(LIFT_X - SHAFT_WIDTH / 2), tidy(LIFT_X + SHAFT_WIDTH / 2)
    z0, z1 = tidy(LIFT_Z - SHAFT_LENGTH / 2), tidy(LIFT_Z + SHAFT_LENGTH / 2)
    # Tanah dan jalan dari `cliff_path()` diganti potongan di sekeliling lubangnya.
    s.nodes = [n for n in s.nodes if not n.startswith(('[node name="LandMain"', '[node name="Road"'))]
    s.subs = [sub for sub in s.subs if 'id="Land_LandMain"' not in sub and 'id="Patch_Road"' not in sub]
    land, road = dungeon.THEMES["halls"]["land"], dungeon.THEMES["halls"]["road"]
    for n, (a, b, c, d) in enumerate(((-26, x0, -8, 5), (x1, 26, -8, 5), (x0, x1, -8, z0), (x0, x1, z1, 5)), start=1):
        dungeon.land(s, f"LandMain{n}", tidy((a + b) / 2), tidy((c + d) / 2), tidy(b - a), tidy(d - c), land)
    dungeon.patch(s, "Road", road, tidy((x1 + 16) / 2), ROAD_Z, tidy(16 - x1), 3.0)

    s.node('[node name="Shaft" type="Node3D" parent="Ground"]')
    rock = s.res("Material", "res://assets/textures/mat_cave_rock.tres")
    wood = s.res("Material", "res://assets/textures/mat_prop_wood.tres")
    iron = s.res("Material", "res://assets/textures/mat_prop_iron.tres")

    def box(name, material, x, y, z, w, h, d):
        mesh = s.sub("BoxMesh", f"Shaft_{name}", material=material, size=f"Vector3({tidy(w)}, {tidy(h)}, {tidy(d)})")
        s.node(f'[node name="{name}" type="MeshInstance3D" parent="Ground/Shaft"]', transform=xf(x, y, z), mesh=mesh)

    middle, wide, deep = LIFT_Z, SHAFT_WIDTH, SHAFT_LENGTH
    # Dindingnya menjorok 0,05 ke dalam lubang, supaya tidak sebidang dengan sisi potongan tanah.
    for name, x, z, w, d in (("WallN", LIFT_X, z0 - 0.15, wide + 0.8, 0.4), ("WallS", LIFT_X, z1 + 0.15, wide + 0.8, 0.4),
                             ("WallW", x0 - 0.15, middle, 0.4, deep - 0.1), ("WallE", x1 + 0.15, middle, 0.4, deep - 0.1)):
        box(name, rock, x, -3.55, z, w, 7.0, d)
    box("Bottom", rock, LIFT_X, -7.2, middle, wide + 0.8, 0.4, deep + 0.8)
    for name, x, z, w, d in (("CurbN", LIFT_X, z0 - 0.06, wide + 0.5, 0.24), ("CurbS", LIFT_X, z1 + 0.06, wide + 0.5, 0.24),
                             ("CurbW", x0 - 0.06, middle, 0.24, deep - 0.12), ("CurbE", x1 + 0.06, middle, 0.24, deep - 0.12)):
        box(name, wood, x, -0.03, z, w, 0.14 if name in ("CurbN", "CurbS") else 0.12, d)
    # Rangka gantungan: dua tiang di belakang lubang, dua lengan, dan satu palang.
    post = s.sub("BoxShape3D", "ShaftPostShape", size="Vector3(0.3, 3, 0.3)")
    for side in (-1, 1):
        x = LIFT_X + side * (wide / 2 + 0.28)
        s.node(f'[node name="Post{"W" if side < 0 else "E"}" type="CollisionShape3D" parent="Walls"]', transform=xf(x, 1.5, z0 - 0.4), shape=post)
        box("PostW" if side < 0 else "PostE", wood, x, LIFT_FRAME / 2, z0 - 0.4, 0.24, LIFT_FRAME, 0.24)
        box("ArmW" if side < 0 else "ArmE", wood, x, LIFT_FRAME + 0.12, middle - 0.2, 0.22, 0.24, deep + 0.8)
    for name, z in (("BeamN", middle - 0.89), ("BeamS", middle + 0.89)):
        box(name, iron, LIFT_X, LIFT_FRAME + 0.05, z, wide + 0.9, 0.16, 0.16)
    # Cahaya kota di dasar lubang.
    s.node('[node name="Glow" type="OmniLight3D" parent="Ground/Shaft"]', transform=xf(LIFT_X, -3.6, middle),
           light_color="Color(1, 0.72, 0.38, 1)", light_energy=2.4, omni_range=5.0)


def dungeon_map():
    return "res://scenes/world/chapter4/SouthernMap.tscn"


def build_tunnel():
    """Lorong Kosong di balik gerbang barat Deepanvil: Hargrim (5.6.4) dan pintu Lorong Seribu Palu."""
    s = cliff_path(1, None, (DEEPANVIL, "from_tunnel"), False, "halls", "DeepanvilTunnel", "southern_deepanvil_tunnel", {"half": 17})
    dungeon.lamps(s, "Light", "Lamp.tscn", half=16.0)
    dungeon.north_door(s, "DoorHalls", 7.0, branch.DEFAULT_NORTH, "stone", "res://scenes/world/chapter4/ThousandHammers1.tscn", "from_south",
                       "ch5_s6_06_done", "inspect_ch5_deep_halls_locked")
    for n, (x, z, yaw, scale) in enumerate(((-12.4, -2.0, 0, 1.6), (-12.8, 0.4, 70, 1.9), (-12.2, 2.8, 140, 1.5), (-11.2, -3.4, 200, 1.2)), start=1):
        prop(s, f"Rubble{n}", P + "Rock.tscn", x, z, yaw, scale)
    prop(s, "GuardLamp", P + "PaperLantern.tscn", -10.4, 2.4)
    decorate(s, random.Random(602), [("Stool.tscn", -8.6, -2.8, 0), ("Barrel.tscn", 1.0, -3.3, 0), ("OrePile.tscn", 3.0, 3.2, 0)])
    npc, inspect = s.res("PackedScene", "res://scenes/world/NPC.tscn"), s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="Hargrim" parent="Actors" instance={npc}]', transform=xf(-8.4, 0, 0.4), npc_id='"char_ch5_hargrim"', facing=6,
           script=s.res("Script", "res://scripts/world/RecruitableNPC.gd"),
           dialogue_ids='Array[String](["ch5_s6_04b_names_on_wall", "ch5_s6_04_hargrim_exile"])')
    # Sejak Meja Palu memutuskan, Morgrund yang menjaga lampu di sini.
    s.node(f'[node name="Morgrund" parent="Actors" instance={npc}]', transform=xf(-8.6, 0, 1.2), npc_id='"npc_ch5_deep_morgrund"', facing=2,
           required_flag='"ch5_s6_09_done"', dialogue_ids='Array[String](["field_ch5_morgrund_tunnel"])')
    for name, dialogue, flags in (("RubbleBefore", "inspect_ch5_deep_rubble_before", {"blocked_by_flag": '"ch5_s6_04_done"'}),
                                  ("Names", "inspect_ch5_deep_rubble", {"required_flag": '"ch5_s6_04_done"'})):
        s.node(f'[node name="{name}" parent="Story" instance={inspect}]', transform=xf(-10.6, 0, -0.8), dialogue_id=f'"{dialogue}"', **flags)
    story_area(s, "ExileTrigger", -4.6, "ch5_s6_04_hargrim_exile")
    # Kerikil acak tidak boleh menghalangi pintu tempat Morgrund masuk.
    s.nodes = [node for node in s.nodes if not node.startswith(('[node name="Pebble4"', '[node name="Pebble6"'))]
    tunnel_escape(s)
    return s


def tunnel_escape(s):
    """Sesudah sidang (5.6.6): Morgrund terkejar di depan pintu Lorong Seribu Palu, lalu membanting pintunya."""
    dialogue = '"ch5_s6_06b_tunnel_chase"'
    s.node('[node name="Escape" type="Node3D" parent="."]')
    s.node(f'[node name="Fugitive" parent="Escape" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
           transform=xf(9.0, 0, -0.5), npc_id='"npc_ch5_deep_morgrund"', dialogue_id=dialogue, enter_node_id='"start"',
           enter_offset="Vector3(2.4, 0, 0.7)", move_speed=4.6, facing=2)
    s.node('[node name="Route" type="Node3D" parent="Escape"]')
    # Titik terakhir di balik daun pintu yang tertutup.
    for n, (x, z) in enumerate(((7.6, -1.4), (7.0, -2.9), (7.0, -4.7)), start=1):
        s.node(f'[node name="P{n}" type="Marker3D" parent="Escape/Route"]', transform=xf(x, 0, z))
    black = s.sub("StandardMaterial3D", "DoorBlack", shading_mode=0, albedo_color="Color(0.015, 0.015, 0.025, 1)")
    s.node('[node name="Shade" type="MeshInstance3D" parent="Escape"]', transform=xf(7.0, 1.21, -4.73), visible="false",
           mesh=s.sub("QuadMesh", "DoorShade", material=black, size="Vector2(1.6, 2.42)"))
    parts = ", ".join(f'NodePath("../../Props/DoorHallsFrame/{name}")' for name in ("Leaf", "BandLow", "BandHigh"))
    s.node('[node name="Slam" type="Node3D" parent="Escape" node_paths=PackedStringArray("runner", "route", "camera_rig", "door_parts", "door_shade")]',
           script=s.res("Script", "res://scripts/world/EscapeCutscene.gd"), act=1, cutscene_id='"morgrund_door_escape"', dialogue_id=dialogue,
           runner='NodePath("../Fugitive")', route='NodePath("../Route")', camera_rig='NodePath("../../CameraRig")',
           camera_shift="Vector3(-2.2, 0, -0.6)", dust_scene=s.res("PackedScene", P + "StepDust.tscn"), chaser_id='"char_ch5_hargrim"',
           chaser_stop="Vector3(8.1, 0, -2.2)", chaser_delay=0.35, door_parts=f"[{parts}]", door_shade='NodePath("../Shade")')
    # Mengelilingi titik masuk dari kota: adegannya bersambung begitu peta dimuat.
    s.node('[node name="ChaseTrigger" type="Area3D" parent="Story"]', transform=xf(12.6, 0, 0), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"), dialogue_id=dialogue, blocked_by_flag='"ch5_s6_07_done"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/ChaseTrigger"]', transform=xf(0, 1, 0),
           shape=s.sub("BoxShape3D", "ChaseTriggerShape", size="Vector3(2, 2, 9.2)"))


def build_bridge():
    """Jembatan lava di balik gerbang barat: tiga pintu lava untuk lonceng (5.5.8) dan pertempuran 5.5.9. Ujung baratnya
    dipalang, jadi buntu dan tanpa pertarungan acak."""
    s = cliff_path(1, None, (CINDERHOLD, "from_bridge"), False, "bridge", "CinderholdBridge", "southern_cinderhold_bridge", {"bridge": True})
    # Menara jauh milik Tujuh Menara tidak dipakai di sini.
    s.nodes = [node for node in s.nodes if '[node name="FarTower' not in node]
    lava_glow(s, [(x, z) for x in (-15.0, -5.0, 5.0, 15.0) for z in (-5.4, 5.0)], 7.5)
    for n, (x, z) in enumerate(((-13.0, -11.0), (-2.0, -13.0), (10.0, -11.6)), start=1):
        prop(s, f"Crag{n}", P + "Cliff.tscn", x, z, n * 50, 1.2, y=-0.8)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for n, x in ((1, -8.0), (2, 0.0), (3, 8.0)):
        wheel(s, f"GatePost{n}", x, -1.95)
        s.node(f'[node name="LavaGate{n}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.1), dialogue_id=f'"field_ch5_cinder_gate_{n}"',
               required_flag='"ch5_s5_08_started"', blocked_by_flag='"ch5_s5_08_done"')
        # Sebelum Hilda meminta tolong dan setelah loncengnya berbunyi, rodanya tetap menjelaskan dirinya.
        for name, dialogue, flags in (("Idle", "before", {"blocked_by_flag": '"ch5_s5_08_started"'}), ("Set", "done", {"required_flag": '"ch5_s5_08_done"'})):
            s.node(f'[node name="LavaGate{n}{name}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.1),
                   dialogue_id=f'"inspect_ch5_cinder_gate_{dialogue}"', **flags)
    for n, z in enumerate((-1.0, 0.6, 2.0), start=1):
        prop(s, f"WestBar{n}", P + "Barricade.tscn", -15.4, z, 90)
    trigger = s.sub("BoxShape3D", "SiegeShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="SiegeTrigger" type="Area3D" parent="Story"]', transform=xf(-11.6, 0, 0), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"), dialogue_id='"ch5_s5_09_forge_siege"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/SiegeTrigger"]', transform=xf(0, 1, 0), shape=trigger)
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    for name, npc_id, x, z in (("Brokk", "npc_ch5_cinder_brokk", -13.4, 0.2), ("Dagna", "char_ch5_dagna", -13.2, 1.5)):
        s.node(f'[node name="{name}" parent="Actors" instance={npc}]', transform=xf(x, 0, z), npc_id=f'"{npc_id}"', facing=6,
               required_flag='"ch5_s5_07_done"', blocked_by_flag='"ch5_s5_09_done"', dialogue_ids='Array[String](["ch5_s5_09b_dagna_joins", "ch5_s5_09_forge_siege"])')
    return s


def write(name, scene):
    text = prop_spacing.clear(scene).text().replace("scenes/world/chapter4/", "scenes/world/chapter5/")
    if name.startswith(("FirstFurnace", "CinderholdBridge")):
        text = text.replace("mat_water.tres", "mat_lava.tres")
    path = ROOT / f"scenes/world/chapter5/{name}.tscn"
    path.write_text(text, encoding="utf-8", newline="\n")
    print("TULIS", path)


def write_maps():
    path = ROOT / "data/json/maps.json"
    table = json.loads(path.read_text(encoding="utf-8"))
    maps = table.get("maps", table)
    for theme in ("dam", "granary", "roots", "waystone", "furnace", "halls", "shipyard", "fortress"):
        data, prefix = branch.BRANCHES[theme], dungeon.THEMES[theme]["map"]
        for room in (2, 3):
            maps[f"{prefix}_{room}"]["spawns"].update(branch.door_spawns(theme, room))
        for room, spec in data["rooms"].items():
            edge = tidy(spec["half"] - 4)
            sides = {side for side, *_ in branch.ends(theme, room)}
            points = {name: [x, 0, ROAD_Z] for side, name, x in (("S", "from_south", 0), ("W", "from_west", -edge), ("E", "from_east", edge)) if side in sides}
            points.update(branch.door_spawns(theme, room))
            entry = {"display_name": f"{data['titles'][room[0]]} ({room[1]}/3)", "bgm": "bgm_dungeon_tension",
                     "player_spawn": next(iter(points.values())), "spawns": points, "objectives_of": "southern_map"}
            if spec.get("encounter", True):
                low, high = data["level"]
                entry["random_encounters"] = {"encounter_id": data["encounter"], "min_distance": 26, "max_distance": 44,
                                              "level_range": {"min": low, "max": high}}
            maps[f"{prefix}_{room}"] = entry
    dungeon.write_spawns(maps)
    path.write_text(json.dumps(table, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    for theme_id, builders in (("dam", (build_1, build_2, build_3, build_4, build_5, build_6)),
                               ("granary", (build_granary_1, build_granary_2, build_granary_3, build_granary_4,
                                            build_granary_5, build_granary_6)),
                               ("roots", (build_roots_1, build_roots_2, build_roots_3, build_roots_4, build_roots_5,
                                          build_roots_6)),
                               ("waystone", (build_ruins_1, build_ruins_2, build_ruins_3, build_ruins_4, build_ruins_5,
                                             build_ruins_6)),
                               ("furnace", (build_furnace_1, build_furnace_2, build_furnace_3, build_furnace_4, build_furnace_5,
                                            build_furnace_6)),
                               ("halls", (build_halls_1, build_halls_2, build_halls_3, build_halls_4, build_halls_5,
                                          build_halls_6)),
                               ("shipyard", (build_shipyard_1, build_shipyard_2, build_shipyard_3, build_shipyard_4,
                                             build_shipyard_5, build_shipyard_6)),
                               ("fortress", (build_fortress_1, build_fortress_2, build_fortress_3, build_fortress_4,
                                             build_fortress_5, build_fortress_6))):
        prefix_name = dungeon.THEMES[theme_id]["scene"]
        for number, build in enumerate(builders, start=1):
            write(f"{prefix_name}{number}", dungeon.bend_screen(build()))
        for room_id in branch.BRANCHES[theme_id]["rooms"]:
            write(f"{prefix_name}{room_id.upper()}", dungeon.bend_screen(dungeon.build_branch(theme_id, room_id)))
    write("WillowmereUpstream", build_upstream())
    write("DustmarchDunes", build_dunes())
    write("CinderholdBridge", build_bridge())
    write("DeepanvilLift", build_lift())
    write("DeepanvilTunnel", build_tunnel())
    write("PalmreachCoast", build_coast())
    write("PalmreachReef", build_reef())
    write("RavenholtRoad", build_grain_road())
    write("RavenholtHill", build_raven_hill())
    write_maps()
