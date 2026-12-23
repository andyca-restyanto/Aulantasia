"""Membuat kota Chapter 5: Meridian Gate (`MeridianGate.tscn`), Amberfield (`Amberfield.tscn`), Willowmere
(`Willowmere.tscn`), Dustmarch (`Dustmarch.tscn`), Cinderhold (`Cinderhold.tscn`), dan Deepanvil (`Deepanvil.tscn`) beserta interiornya, dengan standar dan fungsi yang sama seperti kota Timur (`build_ch4_towns.py`).

Jalankan dari root proyek: python tools/build_ch5_towns.py
Data warga, toko, dan dialognya di data/json; `spawns()` di sini harus sama dengan `spawns` kota itu di maps.json.
Kota Selatan berikutnya cukup ditambahkan di `TOWNS`.
"""
import random

import build_ch4_towns as towns
from build_ch4_scenes import P, Scene, patch, prop, xf

ROOT = towns.ROOT
MAPS = "res://scenes/world/"
CENTRAL = MAPS + "chapter3/CentralMap.tscn"
SOUTH_MAP = MAPS + "chapter4/SouthernMap.tscn"  # `chapter4` diganti `chapter5` saat ditulis
DAM = MAPS + "chapter4/DriftwoodDam{}.tscn"

HOMES = ["tollkeeper", "seamster", "drover", "teacher", "brewer"]


def flagged(kind, name, position, after="", until="", **extra):
    entry = {"kind": kind, "name": name, "position": position, **extra}
    if after:
        entry["required_flag"] = after
    if until:
        entry["blocked_by_flag"] = until
    return entry


def actor(name, npc_id, dialogue, position, node, offset, facing="left", leaves=True, **extra):
    """Pemeran yang masuk dari `offset` pada baris `node` dan keluar ke arah yang sama."""
    return {"kind": "actor", "name": name, "npc_id": npc_id, "dialogue_id": dialogue, "position": position,
            "enter_node_id": node, "enter_offset": (offset[0], 0.0, offset[1]), "leaves": leaves,
            "exit_offset": (offset[0], 0.0, offset[1]), "facing": facing, **extra}


GATE_OPENS = "ch5_s1_09_gate_opens"
# Deepanvil: titik periksa patok batas Kobold dan batu lagu, masing-masing di depan bendanya.
MARKS = ((0.2, -4.6), (26.4, 9.4), (-7.6, 15.2))
VERSES = ((-17.4, -4.6), (9.4, -4.6), (-27.4, 11.4), (15.0, 15.2))
TOWNS = {
    "gate": {
        "scene": "MeridianGate", "map_id": "southern_gate", "location": "southern_gate",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (3, "item_shop"), (4, "smithy")],
        # Balai di ujung timur jalan utara menjadi pos jaga tempat Ines ditahan.
        "landmark": (5, "VillageHall", 0.0),
        "homes": HOMES,
        "land": "res://assets/textures/mat_grass_dark.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 2.0, ["Tree", "Pine"]),
        "sun": ("Color(1, 0.86, 0.66, 1)", 1.4), "ambient": "Color(0.74, 0.72, 0.74, 1)",
        "background": "Color(0.82, 0.76, 0.68, 1)", "fog": "Color(0.9, 0.82, 0.7, 1)", "fog_density": 0.007,
        "harbor": True,
        # Gerbang timur ke Central, gerbang barat (dipalang) ke Benua Selatan.
        "exit": (CENTRAL, "central_meridian"),
        "west_exit": {"target": SOUTH_MAP, "spawn": "southern_gate", "flag": "ch5_south_gate_open",
                      "inspect": "inspect_ch5_gate_south_barred", "barricade": True},
        "decor": [("NorthGate", -4.0, -12.3, 0, 1.0), ("NorthGate", -30.6, 2.6, 90, 1.0), ("NorthGate", 28.6, 2.6, 90, 1.0),
                  ("FortTower", -26.6, -10.4, 0, 0.9), ("Tent", -20.6, -9.4, 0, 1.0), ("Tent", -17.6, -10.2, 20, 0.9),
                  ("Campfire", -22.6, -7.6, 0, 0.8),
                  ("Stall", -10.6, -1.2, 0, 1.0), ("Stall", 9.0, -1.2, 0, 1.0), ("Stall", 13.0, -1.2, 0, 1.0),
                  ("Well", -5.4, 7.6, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Barrel", -1.6, 9.2, 0, 0.9),
                  ("FarmCart", -21.4, 5.9, 100, 1.0), ("Sack", -7.8, -1.0, 20, 1.0), ("Crate", -13.0, -1.0, 10, 1.0),
                  ("Crate", 17.4, 16.1, 0, 1.0), ("Crate", 18.6, 16.2, 25, 1.0), ("Barrel", 13.2, 16.2, 0, 1.0),
                  ("FishingNet", 5.0, 16.2, 0, 1.0), ("LogPile", -16.6, 16.4, 0, 1.0), ("LogPile", -11.6, 16.4, 0, 0.9)],
        "extra_spawns": {"from_south": [-27.0, 0, 2.6], "from_dam": [-4.0, 0, -9.2], "from_guardhouse": [23.0, 0, -5.9],
                         "river_dock_meridian": [-4.0, 0, 14.6], "from_dam_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["guardhouse"],
        "story": [
            {"kind": "door", "name": "DoorGuardhouse", "position": (23.0, -6.9),
             "target": MAPS + "chapter4/interiors/MeridianGateGuardhouse.tscn"},
            # Gerbang utara ke bendungan; terbuka sejak Brusk kabur lewat sana.
            {"kind": "door", "name": "DoorDam", "position": (-4.0, -10.4), "target": DAM.format(1), "spawn": "from_west",
             "required_flag": "ch5_s1_06_done"},
            flagged("inspect", "DamLocked", (-4.0, -10.4), until="ch5_s1_06_done", dialogue_id="inspect_ch5_gate_north_locked"),
            # Palka cabang dungeon, dipalang dari dalam.
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": DAM.format("B3"), "spawn": "from_town",
             "required_flag": "ch5_dam_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_dam_exit_open", dialogue_id="inspect_ch5_gate_hatch_locked"),
            # 5.1.1 di gerbang barat.
            flagged("npc", "BruskGate", (-26.0, 1.4), until="ch5_s1_06_done", npc_id="boss_ch5_brusk", facing="right",
                    dialogue_ids=["ch5_s1_01_two_gates", "field_ch5_brusk_gate"]),
            {"kind": "area", "name": "TwoGatesTrigger", "dialogue_id": "ch5_s1_01_two_gates", "position": (-22.8, 2.6), "size": (1.2, 5.0)},
            # 5.1.2 Pippa di pasar.
            {"kind": "recruit", "name": "Pippa", "npc_id": "char_ch5_pippa", "position": (-8.8, 0.2),
             "dialogue_ids": ["ch5_s1_02_market_between"]},
            # 5.1.3 tiga tas di sekitar sumur.
            *[flagged("inspect", f"LostBag{n}", position, "ch5_s1_03_started", f"ch5_s1_03_bag_{n}",
                      dialogue_id=f"ch5_s1_03_bag_{n}", prop=("Sack", 0.0, -0.8, n * 40, 1.0))
              for n, position in enumerate(((-3.0, 6.6), (-6.6, 10.4), (-3.4, 10.6)), start=1)],
            # 5.1.6 kayu di dermaga, sebelum, saat, dan sesudah diperiksa.
            flagged("inspect", "Logs", (-14.1, 15.2), until="ch5_ines_joined", dialogue_id="inspect_ch5_gate_logs"),
            flagged("inspect", "LogsFreshCut", (-14.1, 15.2), "ch5_ines_joined", "ch5_s1_06_done", dialogue_id="ch5_s1_06_fresh_cut"),
            flagged("inspect", "LogsAfter", (-14.1, 15.2), "ch5_s1_06_done", dialogue_id="inspect_ch5_gate_logs_done"),
            actor("WilRuns", "npc_ch5_gate_wil", "ch5_s1_06_fresh_cut", (-15.0, 13.8), "wil", (-7.0, -0.4), "right"),
            # 5.1.8 juru mudi perahu pertama.
            actor("TobyHelm", "char_ch3_toby", "ch5_s1_08_first_boat", (-8.6, 14.6), "helm", (-7.0, -0.4), "right", False),
            actor("EddaHelm", "char_ch4_edda", "ch5_s1_08_first_boat_edda", (-8.6, 14.6), "helm", (-7.0, -0.4), "right", False),
            # 5.1.9 gerbang dibuka; pengungsi masuk dari luar tembok.
            {"kind": "area", "name": "GateOpensTrigger", "dialogue_id": GATE_OPENS, "position": (-24.6, 2.6), "size": (1.2, 5.0)},
            actor("TessaEnters", "npc_ch5_southern_mother", GATE_OPENS, (-27.2, 1.5), "mother", (-5.0, 0.4), "right", False),
            actor("RefugeeEnters", "npc_ch5_southern_refugee", GATE_OPENS, (-28.2, 3.2), "mother", (-5.0, 0.0), "right", False),
            actor("RufusRuns", "npc_ch5_gate_rufus", GATE_OPENS, (-22.6, 0.8), "rufus", (8.0, 0.4), "left"),
            actor("PippaRuns", "char_ch5_pippa", GATE_OPENS, (-21.8, 3.9), "pippa", (8.0, 0.2), "left"),
        ],
    },
    # Ladang gandum, separuh hangus. Gudang Liga (tempat Oswin dikurung) dan wisma Liga di ujung timur jalan utara.
    "amberfield": {
        "scene": "Amberfield", "map_id": "southern_amberfield", "location": "southern_amberfield",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (2, "item_shop")],
        "landmark": (5, "VillageHall", 0.0),
        "homes": ["miller", "gleaner", "thatcher", "beekeeper", "shepherd"],
        "land": "res://assets/textures/mat_grass.tres", "street": "res://assets/textures/mat_patch_dirt.tres",
        "boundary": ("Fence", 2.0, ["Tree"]),
        "sun": ("Color(1, 0.86, 0.6, 1)", 1.45), "ambient": "Color(0.76, 0.72, 0.7, 1)",
        "background": "Color(0.86, 0.74, 0.58, 1)", "fog": "Color(0.92, 0.8, 0.62, 1)", "fog_density": 0.007,
        "exit": (SOUTH_MAP, "southern_amberfield"),
        "decor": [("Warehouse", 14.0, -9.6, 0, 1.0), ("CellarHatch", 18.9, -8.2, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0),
                  ("HouseBurnt", -20.6, -9.2, 0, 1.0), ("HouseBurnt", 5.0, -9.2, 0, 1.0),
                  ("Well", -5.4, 7.6, 0, 1.0), ("FarmCart", -8.4, 6.2, 100, 1.0), ("FarmCart", 7.0, 5.9, 75, 0.9),
                  ("HarvestBale", 24.0, 16.0, 0, 1.0), ("HarvestBale", 25.7, 16.6, 80, 1.0), ("HarvestSheaf", 22.6, 16.6, 0, 1.0),
                  ("HarvestSheaf", -12.6, -0.6, 0, 1.0), ("HarvestSheaf", -11.6, -1.0, 40, 1.0), ("HarvestBale", -26.6, 5.8, 10, 1.0),
                  ("Fence", 21.6, 0.2, 0, 1.0), ("Fence", 23.6, 0.2, 0, 1.0), ("Fence", 25.6, 0.2, 0, 1.0),
                  ("RedMarker", 21.0, 0.3, 0, 0.9), ("Barrel", -9.6, -8.0, 0, 1.0), ("Barrel", -8.9, -8.3, 0, 1.0),
                  *[("TrainingDummy", x, 15.8, 0, 1.0) for x in (-20.0, -9.6, 3.6)],
                  ("Sack", 11.0, -7.2, 0, 1.0), ("Crate", 17.2, -7.2, 10, 0.9)],
        # Petak gandum utuh (x, z, lebar, dalam) dan petak yang sudah hangus.
        "wheat": [(24.0, -1.7, 7.4, 3.0), (-9.0, -2.0, 5.0, 2.4), (-21.0, 19.2, 14.0, 3.6), (-6.0, 19.2, 13.0, 3.6),
                  (6.6, 19.2, 8.6, 3.6), (-15.0, 6.2, 7.0, 2.0)],
        "ash": [(9.4, -2.0, 7.6, 3.2), (12.6, 6.1, 9.0, 2.4), (18.0, 18.6, 8.0, 5.0), (-19.6, -1.9, 7.0, 2.6)],
        "extra_spawns": {"from_barn": [14.0, 0, -6.4], "from_hall": [23.0, 0, -5.9], "from_granary": [18.9, 0, -5.7],
                         "from_granary_hatch": [0.3, 0, 12.2], "from_stand": [-19.4, 0, 2.6]},
        "extra_interiors": ["barn", "hall"],
        "story": [
            # 5.2.1 kebakaran; Bu Marga (npcs.json) menunggu di seberang gerbang timur.
            {"kind": "area", "name": "FireTrigger", "dialogue_id": "ch5_s2_01_burning_rows", "position": (18.8, 2.6), "size": (1.2, 5.0)},
            *[flagged("inspect", f"Fire{n}", position, until=f"ch5_s2_01_fire_{n}", dialogue_id=f"ch5_s2_01_fire_{n}",
                      prop=("Fire", 0.0, -1.0, 0, 1.3))
              for n, position in enumerate(((14.4, 5.7), (8.4, -0.6), (10.6, 6.6)), start=1)],
            flagged("inspect", "FencedField", (22.6, 1.0), dialogue_id="inspect_ch5_amber_fenced_field"),
            flagged("inspect", "BurntHome", (-20.2, -6.9), dialogue_id="inspect_ch5_amber_burnt"),
            # 5.2.2 dan 5.2.9 Hesta di ujung barat jalan utama.
            {"kind": "recruit", "name": "Hesta", "npc_id": "char_ch5_hesta", "position": (-19.8, 0.4),
             "dialogue_ids": ["ch5_s2_02_hesta_line", "ch5_s2_09b_liberation", "ch5_s2_09_harvest_stand", "field_ch5_hesta_wait"],
             "facing": "down"},
            {"kind": "recruit", "name": "Oswin", "npc_id": "char_ch5_oswin", "position": (-17.8, 0.4), "required_flag": "ch5_s2_04_done",
             "dialogue_ids": ["field_ch5_oswin_wait"]},
            # 5.2.3 orang-orangan sawah; Pim di balik jerami paling timur.
            *[flagged("inspect", f"Scarecrow{n}", (x, 16.9), "ch5_s2_03_started", f"ch5_s2_03_scarecrow_{n}",
                      dialogue_id=f"ch5_s2_03_scarecrow_{n}") for n, x in enumerate((-20.0, -9.6, 3.6), start=1)],
            {"kind": "npc", "name": "HayPile", "npc_id": "", "position": (24.4, 17.4), "dialogue_ids": ["ch5_s2_03_found_pim"]},
            actor("PimHiding", "npc_ch5_amber_pim", "ch5_s2_03_found_pim", (23.2, 17.8), "start", (1.6, -1.0), "down",
                  exit_offset=(0.0, 0.0, 5.0)),
            # 5.2.4 gudang Liga.
            {"kind": "door", "name": "DoorBarn", "position": (14.0, -7.5), "required_flag": "ch5_s2_02_done",
             "target": MAPS + "chapter4/interiors/AmberfieldBarn.tscn"},
            flagged("inspect", "BarnLocked", (14.0, -7.5), until="ch5_s2_02_done", dialogue_id="inspect_ch5_amber_barn_locked"),
            # 5.2.5 kincir; baling-balingnya diam sampai `ch5_s2_mill_fixed`.
            {"kind": "prop", "name": "Mill", "prop": "Windmill", "position": (-26.4, -9.6)},
            flagged("inspect", "MillBroken", (-26.4, -7.2), until="ch5_s2_mill_fixed", dialogue_id="inspect_ch5_amber_mill_broken"),
            *[flagged("inspect", f"MillPart{n}", position, "ch5_s2_05_started", f"ch5_s2_05_part_{n}",
                      dialogue_id=f"ch5_s2_05_part_{n}", prop=(name, dx, dz, 20, scale))
              for n, (position, name, dx, dz, scale) in enumerate((((-27.0, 15.4), "Crate", 0.0, -0.9, 0.8),
                                                                    ((5.4, -6.7), "Sack", 1.0, 0.0, 0.9),
                                                                    ((-9.2, -6.8), "Barrel", 0.8, -0.6, 0.6)), start=1)],
            # 5.2.6 wisma Liga, lalu pintu lumbung bawah tanah di sampingnya.
            {"kind": "door", "name": "DoorHall", "position": (23.0, -6.9), "required_flag": "ch5_s2_04_done",
             "target": MAPS + "chapter4/interiors/AmberfieldHall.tscn"},
            flagged("inspect", "HallLocked", (23.0, -6.9), until="ch5_s2_04_done", dialogue_id="inspect_ch5_amber_hall_locked"),
            {"kind": "door", "name": "DoorGranary", "position": (18.9, -6.8), "required_flag": "ch5_s2_06_done",
             "target": MAPS + "chapter4/SealedGranary1.tscn", "spawn": "from_west"},
            flagged("inspect", "GranaryLocked", (18.9, -6.8), until="ch5_s2_06_done", dialogue_id="inspect_ch5_amber_granary_locked"),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/SealedGranaryB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_granary_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_granary_exit_open", dialogue_id="inspect_ch5_amber_hatch_locked"),
            flagged("inspect", "LeagueList", (-15.6, -6.4), "ch5_s2_07_done", dialogue_id="inspect_ch5_amber_list",
                    prop=("RedMarker", 0.0, -0.8, 0, 0.9)),
            # 5.2.8 lima karung di depan lima rumah, sesuai urutan `homes`.
            *[flagged("inspect", f"Sack{key.title()}", (slot + 1.2, 12.0), "ch5_s2_08_started", f"ch5_s2_08_sack_{key}",
                      dialogue_id=f"ch5_s2_08_sack_{key}", prop=("Sack", 0.4, -0.7, 0, 1.0))
              for key, slot in zip(("joren", "marga", "tilman", "ottil", "sella"), towns.HOME_SLOTS)],
        ],
    },
    # Desa nelayan di tepi danau: rumah-rumahnya berpanggung di atas air, sekolah Maelis di ujung timur jalan
    # utara, dan willow raksasa (pintu dungeon) di ujung baratnya. Danaunya hijau sampai `ch5_s3_07_done`.
    "willowmere": {
        "scene": "Willowmere", "map_id": "southern_willowmere", "location": "southern_willowmere",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (2, "item_shop"), (4, "rune_shop")],
        "landmark": (5, "House", 0.0),
        "homes": ["netmaker", "ferrywoman", "herbalist", "potter", "reedweaver"],
        "land": "res://assets/textures/mat_grass_dark.tres", "street": "res://assets/textures/mat_planks.tres",
        "boundary": ("Bush", 1.3, ["Tree"]),
        "sun": ("Color(0.86, 0.94, 0.7, 1)", 1.1), "ambient": "Color(0.62, 0.72, 0.62, 1)",
        "background": "Color(0.5, 0.6, 0.48, 1)", "fog": "Color(0.56, 0.68, 0.5, 1)", "fog_density": 0.013,
        "harbor": True,
        # Kolam di bawah sekolah dan lima rumah warga; geladaknya dibuat `stilts()`.
        "ponds": [(23.0, -10.2, 9.0, 5.6)] + [(x, 8.5, 7.2, 4.4) for x in towns.HOME_SLOTS],
        "exit": (SOUTH_MAP, "southern_willowmere"),
        "west_exit": {"target": MAPS + "chapter4/WillowmereUpstream.tscn", "spawn": "from_east", "flag": "ch5_s3_02_done",
                      "inspect": "inspect_ch5_willow_upstream_barred", "barricade": True},
        "decor": [("AncientTree", -24.0, -10.4, 0, 0.9), ("CellarHatch", -18.6, -8.2, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0),
                  ("Stall", -10.6, -0.8, 0, 1.0), ("FishingNet", 5.0, -9.4, 0, 1.0), ("Barrel", 3.2, -8.6, 0, 1.0),
                  ("Crate", 7.4, -8.8, 15, 1.0), ("LogPile", -25.6, 6.0, 90, 0.9), ("Stump", -7.6, -0.6, 0, 1.0),
                  ("FishingNet", -24.6, 16.2, 0, 1.0), ("Barrel", -17.0, 16.3, 0, 0.9), ("Crate", 25.6, 16.2, 10, 1.0),
                  ("FishingNet", 13.6, 16.3, 0, 1.0), ("Bush", 9.6, 5.4, 0, 1.0), ("Bush", -6.6, 5.4, 0, 1.0),
                  ("ElderTree", 9.2, -10.2, 0, 0.8), ("Stump", 21.0, 5.6, 0, 1.0)],
        "extra_spawns": {"from_school": [22.2, 0, -5.6], "from_roots": [-18.6, 0, -5.7], "from_upstream": [-27.0, 0, 2.6],
                         "from_roots_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["school"],
        "story": [
            # 5.3.1 Pak Birger dan Halvar (npcs.json) berdiri dengan obor di jalan utama.
            {"kind": "area", "name": "LakeTrigger", "dialogue_id": "ch5_s3_01_silent_lake", "position": (18.8, 2.6), "size": (1.2, 5.0)},
            flagged("inspect", "TorchPile", (12.2, 0.8), until="ch5_s3_06_done", dialogue_id="inspect_ch5_willow_torches",
                    prop=("Torch", 0.0, -0.9, 0, 1.0)),
            # 5.3.6 Maelis menyusul dari sekolah.
            actor("MaelisStreet", "npc_ch5_willow_maelis", "ch5_s3_06_torches_down", (17.2, 1.4), "maelis", (3.0, -4.0)),
            # 5.3.2 sekolah.
            {"kind": "door", "name": "DoorSchool", "position": (22.2, -7.0), "target": MAPS + "chapter4/interiors/WillowmereSchool.tscn"},
            # 5.3.3 Linnea, jejak basah, dan jemuran Nils (npcs.json).
            {"kind": "recruit", "name": "Linnea", "npc_id": "char_ch5_linnea", "position": (9.6, 15.0),
             "dialogue_ids": ["ch5_s3_03b_book_back", "ch5_s3_03_linnea_book", "field_ch5_linnea_wait"], "facing": "down"},
            *[flagged("inspect", f"WetTrack{n}", position, "ch5_s3_03_started", f"ch5_s3_03_track_{n}", dialogue_id=f"ch5_s3_03_track_{n}")
              for n, position in enumerate(((2.6, 14.4), (-7.4, 13.0), (-15.0, 14.0)), start=1)],
            # 5.3.5 Odalys menahan hujan di tepi danau; bisa terlewat.
            {"kind": "recruit", "name": "Odalys", "npc_id": "char_ch5_odalys", "position": (-9.4, 15.6), "required_flag": "ch5_sub_odalys_open",
             "dialogue_ids": ["ch5_s3_05b_odalys_joins", "ch5_s3_05_odalys_rain", "field_ch5_odalys_wait"], "facing": "down"},
            flagged("inspect", "OdalysGone", (-9.4, 15.8), "ch5_sub_odalys_locked", dialogue_id="inspect_ch5_willow_odalys_gone"),
            *[flagged("inspect", f"WaterMouth{n}", (x, 15.8), "ch5_sub_odalys_active", f"ch5_s3_05_filter_{n}",
                      dialogue_id=f"ch5_s3_05_filter_{n}", prop=("Crate", 1.0, 0.3, n * 25, 0.7))
              for n, x in enumerate((-21.0, 1.8, 20.6), start=1)],
            # 5.3.7 pintu di akar willow, dan palka cabangnya.
            {"kind": "door", "name": "DoorRoots", "position": (-18.6, -6.8), "required_flag": "ch5_s3_06_done",
             "target": MAPS + "chapter4/WillowRoots1.tscn", "spawn": "from_west"},
            flagged("inspect", "RootsLocked", (-18.6, -6.8), until="ch5_s3_06_done", dialogue_id="inspect_ch5_willow_tree_locked"),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/WillowRootsB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_roots_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_roots_exit_open", dialogue_id="inspect_ch5_willow_hatch_locked"),
            flagged("inspect", "DeadFish", (16.6, 15.8), until="ch5_s3_07_done", dialogue_id="inspect_ch5_willow_dead_fish"),
            flagged("inspect", "ClearWater", (16.6, 15.8), "ch5_s3_07_done", dialogue_id="inspect_ch5_willow_clear"),
        ],
    },
    "dustmarch": {
        "scene": "Dustmarch", "map_id": "southern_dustmarch", "location": "southern_dustmarch",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (2, "item_shop"), (3, "armor_shop"), (4, "rune_shop")],
        "landmark": (5, "TentGrand", 0.0),
        # Rumah warga memakai tenda (`TentHouse*`), diganti di `write()`; letak pintunya sama dengan `House`.
        "homes": ["weaver", "dyer", "camelherd", "watercarrier", "storyteller"],
        "land": "res://assets/textures/mat_sand.tres", "street": "res://assets/textures/mat_patch_dirt.tres",
        "boundary": ("Fence", 2.0, ["Rock"]),
        "sun": ("Color(1, 0.88, 0.66, 1)", 1.5), "ambient": "Color(0.78, 0.7, 0.66, 1)",
        "background": "Color(0.9, 0.78, 0.58, 1)", "fog": "Color(0.94, 0.8, 0.58, 1)", "fog_density": 0.008,
        "exit": (SOUTH_MAP, "southern_dustmarch"),
        "west_exit": {"target": MAPS + "chapter4/DustmarchDunes.tscn", "spawn": "from_east", "flag": "ch5_s4_01_done",
                      "inspect": "inspect_ch5_dust_dunes_barred", "barricade": True},
        "decor": [("MineEntrance", -21.5, -11.6, 0, 1.0), ("Well", -5.4, 8.0, 0, 1.0), ("Stall", -10.4, -1.0, 0, 1.0),
                  ("Stall", -14.0, -1.0, 0, 1.0), ("Sack", -12.2, -1.2, 20, 1.0), ("CellarHatch", -20.4, -1.8, 0, 1.0),
                  ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Camel", 8.4, -1.7, 0, 1.0), ("Barrel", 6.0, -2.0, 0, 1.0),
                  ("TentRed", -24.6, 16.6, 0, 1.0), ("TentBlue", -14.6, 16.8, 0, 1.0), ("TentOchre", 2.6, 16.8, 0, 1.0),
                  ("TentRed", 15.8, 16.8, 0, 1.0), ("TentBlue", 25.6, 16.6, 0, 0.9), ("Crate", -9.8, 15.8, 15, 1.0),
                  ("Campfire", -19.8, 15.6, 0, 1.0), ("Rock", 20.6, 6.2, 0, 1.0)],
        "extra_spawns": {"from_ruins": [-21.5, 0, -8.6], "from_dunes": [-27.0, 0, 2.6], "from_tent": [23.0, 0, -4.7],
                         "from_cellar": [-20.4, 0, 0.8], "from_ruins_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["tent", "cellar"],
        "story": [
            # 5.4.1 Pak Idris (npcs.json) menahan rombongan di jalan utama; 5.4.2 berbicara dengannya lagi.
            {"kind": "area", "name": "GateTrigger", "dialogue_id": "ch5_s4_01_tents_in_wind", "position": (18.6, 2.6), "size": (1.2, 5.0)},
            actor("TarekStreet", "npc_ch5_dust_tarek", "ch5_s4_02_well_price", (13.2, 2.4), "l03", (-7.0, 0.6), facing="right"),
            # 5.4.4 dan 5.4.9 Nahla di lingkaran Batu Jalan.
            {"kind": "recruit", "name": "Nahla", "npc_id": "char_ch5_nahla", "position": (-19.8, -7.4), "blocked_by_flag": "ch5_s4_09_done",
             "dialogue_ids": ["ch5_s4_09_road_home", "ch5_s4_04_nahla_stones", "field_ch5_nahla_wait"], "facing": "left"},
            actor("IdrisStones", "npc_ch5_dust_idris", "ch5_s4_09_road_home", (-23.4, -6.8), "start", (0.0, 5.0), facing="right", leaves=False),
            {"kind": "door", "name": "DoorRuins", "position": (-21.5, -10.0), "required_flag": "ch5_s4_06_done",
             "target": MAPS + "chapter4/WaystoneRuins1.tscn", "spawn": "from_west"},
            flagged("inspect", "RuinsLocked", (-21.5, -10.0), until="ch5_s4_06_done", dialogue_id="inspect_ch5_dust_ruins_locked"),
            # 5.4.5 Zahra menunggu di jalan utama; bisa terlewat.
            {"kind": "recruit", "name": "Zahra", "npc_id": "char_ch5_zahra", "position": (3.6, 0.2), "required_flag": "ch5_sub_zahra_open",
             "dialogue_ids": ["ch5_s4_05b_zahra_joins", "ch5_s4_05_zahra_duel", "field_ch5_zahra_wait"], "facing": "down"},
            flagged("inspect", "ZahraGone", (3.6, 0.2), "ch5_sub_zahra_locked", dialogue_id="inspect_ch5_dust_zahra_gone"),
            *[flagged("inspect", f"SilverThread{n}", position, "ch5_sub_zahra_active", f"ch5_s4_05_thread_{n}", dialogue_id=f"ch5_s4_05_thread_{n}")
              for n, position in enumerate(((-8.6, 0.2), (15.4, 10.4), (18.6, -8.6)), start=1)],
            # 5.4.6 tenda besar, 5.4.8 gudang tempat Malakor ditahan.
            {"kind": "door", "name": "DoorTent", "position": (23.0, -5.9), "required_flag": "ch5_s4_04_done",
             "target": MAPS + "chapter4/interiors/DustmarchTent.tscn"},
            flagged("inspect", "TentLocked", (23.0, -5.9), until="ch5_s4_04_done", dialogue_id="inspect_ch5_dust_tent_locked"),
            {"kind": "door", "name": "DoorCellar", "position": (-20.4, -0.4), "required_flag": "ch5_s4_07_done",
             "target": MAPS + "chapter4/interiors/DustmarchCellar.tscn"},
            flagged("inspect", "CellarLocked", (-20.4, -0.4), until="ch5_s4_07_done", dialogue_id="inspect_ch5_dust_cellar_locked"),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/WaystoneRuinsB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_ruins_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_ruins_exit_open", dialogue_id="inspect_ch5_dust_hatch_locked"),
        ],
    },
    "cinderhold": {
        "scene": "Cinderhold", "map_id": "southern_cinderhold", "location": "southern_cinderhold",
        "entry_spawns": ["from_world"],
        "facilities": [(1, "inn"), (2, "armor_shop"), (4, "smithy")],
        "landmark": (3, "VillageHall", 0.0),
        "homes": ["bellringer", "pitworker", "potter", "midwife", "cook"],
        "land": "res://assets/textures/mat_rock.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 2.0, ["Rock"]),
        "sun": ("Color(1, 0.74, 0.52, 1)", 1.15), "ambient": "Color(0.7, 0.58, 0.58, 1)",
        "background": "Color(0.34, 0.22, 0.2, 1)", "fog": "Color(0.52, 0.32, 0.26, 1)", "fog_density": 0.009,
        "exit": (SOUTH_MAP, "southern_cinderhold"),
        "west_exit": {"target": MAPS + "chapter4/CinderholdBridge.tscn", "spawn": "from_east", "flag": "ch5_s5_07_done",
                      "inspect": "inspect_ch5_cinder_bridge_barred", "barricade": True},
        # Lava, bukan air: bahannya diganti di `write()`.
        "ponds": [(-13.8, -1.9, 13.6, 1.8), (8.4, -1.9, 13.0, 1.8), (-1.0, 19.6, 46.0, 4.0)],
        "decor": [("MineEntrance", -21.5, -11.6, 0, 1.0), ("WatchTower", 23.0, -9.6, 0, 1.0), ("CellarHatch", -27.4, -1.9, 0, 1.0),
                  ("CellarHatch", 0.3, 9.6, 0, 1.0), ("FogBell", -6.6, 7.6, 0, 1.0),
                  ("Furnace", -27.2, 9.0, 0, 1.0), ("Anvil", -25.0, 9.6, 0, 1.0), ("OrePile", 18.4, -7.6, 0, 1.0),
                  ("Minecart", 9.8, -8.4, 0, 1.0), ("OrePile", -17.6, -8.6, 30, 1.0), ("Minecart", 23.6, 0.0, 90, 1.0),
                  ("OrePile", 25.6, -0.2, 60, 0.9), ("Crate", 8.6, 6.0, 10, 1.0), ("Barrel", 9.8, 6.2, 0, 1.0),
                  ("Anvil", -14.8, 6.2, 0, 1.0), ("Barricade", 13.2, 6.0, 0, 1.0), ("RedMarker", 11.2, 6.0, 0, 1.0),
                  ("OrePile", 17.0, 16.2, 0, 1.0), ("Crate", -9.8, 16.2, 15, 1.0), ("Barrel", -27.0, 15.4, 0, 1.0)],
        "extra_spawns": {"from_furnace": [-21.5, 0, -8.6], "from_bridge": [-27.0, 0, 2.6], "from_hall": [5.0, 0, -5.7],
                         "from_tower": [23.0, 0, -6.6], "from_furnace_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["hall", "tower"],
        "story": [
            # 5.5.1 Brokk dan dua pemogok menahan rombongan di jalan utama.
            {"kind": "area", "name": "GateTrigger", "dialogue_id": "ch5_s5_01_cold_forges", "position": (18.6, 2.6), "size": (1.2, 5.0)},
            # 5.5.2 dan 5.5.6 balai palu.
            {"kind": "door", "name": "DoorHall", "position": (5.0, -6.9), "required_flag": "ch5_s5_01_done",
             "target": MAPS + "chapter4/interiors/CinderholdHall.tscn"},
            flagged("inspect", "HallLocked", (5.0, -6.9), until="ch5_s5_01_done", dialogue_id="inspect_ch5_cinder_hall_locked"),
            # 5.5.4 tiga keluarga menunggu di jalan selatan sampai diberi tahu soal lorong pendingin.
            *[flagged("npc", f"Family{n}", position, "ch5_s5_04_started", f"ch5_s5_04_family_{n}", npc_id=npc_id,
                      dialogue_ids=[f"ch5_s5_04_family_{n}"])
              for n, (npc_id, position) in enumerate((("npc_ch5_cinder_runa", (-15.4, 12.6)), ("npc_ch5_cinder_stig", (8.0, 12.6)),
                                                      ("npc_ch5_cinder_hilda", (20.8, 12.6))), start=1)],
            flagged("inspect", "CoolingTunnel", (-27.4, -0.6), dialogue_id="inspect_ch5_cinder_cooling_tunnel"),
            actor("Kessel", "npc_ch5_cinder_kessel", "ch5_s5_04b_empty_houses", (17.6, 2.4), "l02", (8.0, 0.2)),
            actor("Soldier1", "npc_ch5_cinder_soldier", "ch5_s5_04b_empty_houses", (18.8, 1.2), "l02", (8.0, 0.2)),
            actor("Soldier2", "npc_ch5_cinder_soldier", "ch5_s5_04b_empty_houses", (18.8, 3.8), "l02", (8.0, -0.4)),
            # 5.5.5 menara Sigrun; bisa terlewat.
            {"kind": "door", "name": "DoorTower", "position": (23.0, -7.8), "required_flag": "ch5_sub_sigrun_open",
             "target": MAPS + "chapter4/interiors/CinderholdTower.tscn"},
            flagged("inspect", "TowerLocked", (23.0, -7.8), until="ch5_s5_04_done", dialogue_id="inspect_ch5_cinder_tower_locked"),
            flagged("inspect", "SigrunGone", (23.0, -7.8), "ch5_sub_sigrun_locked", dialogue_id="inspect_ch5_cinder_sigrun_gone"),
            # 5.5.7 pintu Tungku Purba.
            {"kind": "door", "name": "DoorFurnace", "position": (-21.5, -10.0), "required_flag": "ch5_s5_06_done",
             "target": MAPS + "chapter4/FirstFurnace1.tscn", "spawn": "from_west"},
            flagged("inspect", "FurnaceLocked", (-21.5, -10.0), until="ch5_s5_06_done", dialogue_id="inspect_ch5_cinder_furnace_locked"),
            {"kind": "trigger", "name": "MouldTrigger", "dialogue_id": "ch5_s5_07c_bridge_news", "position": (0.0, -40.0)},
            actor("BrokkNews", "npc_ch5_cinder_brokk", "ch5_s5_07c_bridge_news", (-19.6, -7.6), "start", (5.0, 1.4), leaves=False),
            # 5.5.8 lonceng kerja.
            flagged("inspect", "Bell", (-6.6, 8.5), dialogue_id="field_ch5_cinder_bell"),
            {"kind": "glow", "name": "BellGlow", "position": (-6.6, 8.4), "required_flag": "ch5_s5_08_done", "height": 1.8,
             "color": "Color(1, 0.7, 0.36, 1)", "energy": 1.8, "range": 5.0},
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/FirstFurnaceB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_furnace_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_furnace_exit_open", dialogue_id="inspect_ch5_cinder_hatch_locked"),
        ],
    },
    "deepanvil": {
        "scene": "Deepanvil", "map_id": "southern_deepanvil", "location": "southern_deepanvil",
        "entry_spawns": ["from_world"],
        "facilities": [(0, "smithy"), (1, "inn"), (2, "item_shop"), (4, "armor_shop"), (5, "rune_shop")],
        "landmark": (3, "VillageHall", 0.0),
        "homes": ["lampwright", "ropemaker", "widow", "clerk", "miner"],
        "land": "res://assets/textures/mat_cave.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 2.0, ["Rock"]),
        # Kota di dalam gunung: cahaya redup kebiruan dari celah atas, selebihnya lampu.
        "sun": ("Color(0.72, 0.8, 1, 1)", 0.85), "ambient": "Color(0.62, 0.6, 0.76, 1)",
        "background": "Color(0.05, 0.05, 0.09, 1)", "fog": "Color(0.16, 0.16, 0.26, 1)", "fog_density": 0.008,
        "exit": (SOUTH_MAP, "southern_deepanvil"),
        "west_exit": {"target": MAPS + "chapter4/DeepanvilTunnel.tscn", "spawn": "from_east", "flag": "ch5_s6_02_done",
                      "inspect": "inspect_ch5_deep_tunnel_barred", "barricade": True},
        # Danau bawah tanah.
        "ponds": [(-1.0, 19.8, 46.0, 4.0)],
        "decor": [("ChainLift", 25.6, -1.6, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Anvil", -25.4, -4.4, 0, 1.0),
                  ("OrePile", -27.0, -4.6, 0, 1.0), ("Crystal", -28.2, 8.0, 0, 1.0), ("Crystal", 26.6, 15.6, 40, 1.1),
                  ("Crystal", -14.2, 16.4, 80, 0.9), ("Crystal", 7.4, 16.6, 10, 0.9),
                  ("Minecart", -20.6, 6.0, 90, 1.0), ("Barrel", 9.0, 6.2, 0, 1.0), ("Crate", 10.2, 6.0, 12, 1.0),
                  ("Stall", 14.6, -1.2, 0, 1.0), ("Stall", -8.4, -1.2, 0, 1.0), ("Barrel", -26.4, 15.4, 0, 1.0),
                  ("Crate", 21.0, 16.2, 15, 1.0)],
        "extra_spawns": {"from_tunnel": [-27.0, 0, 2.6], "from_hall": [5.0, 0, -5.7], "from_halls_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["hall"],
        "story": [
            # 5.6.1 Morgrund menyambut di dekat lift, dan sudah berdiri di sana sejak peta dimuat.
            {"kind": "area", "name": "WelcomeTrigger", "dialogue_id": "ch5_s6_01b_thane_welcome", "position": (21.4, 2.6), "size": (1.2, 5.0)},
            actor("MorgrundWelcome", "npc_ch5_deep_morgrund", "ch5_s6_01b_thane_welcome", (18.4, 2.4), "", (-9.0, 0.0), facing="right",
                  on_stage=True),
            flagged("npc", "Gimble", (24.0, -0.6), until="ch5_s6_09_done", npc_id="char_ch5_gimble", facing="down",
                    dialogue_ids=["field_ch5_gimble_town"]),
            # 5.6.2, 5.6.6, dan 5.6.9 di Balai Meja Palu.
            {"kind": "door", "name": "DoorHall", "position": (5.0, -6.9), "required_flag": "ch5_s6_01_done",
             "target": MAPS + "chapter4/interiors/DeepanvilHall.tscn"},
            flagged("inspect", "HallLocked", (5.0, -6.9), until="ch5_s6_01_done", dialogue_id="inspect_ch5_deep_hall_locked"),
            # 5.6.3 tiga patok batas.
            *[entry for n, (x, z) in enumerate(MARKS, start=1) for entry in (
                flagged("inspect", f"Mark{n}", (x, z), "ch5_s6_03_started", f"ch5_s6_03_mark_{n}", dialogue_id=f"ch5_s6_03_mark_{n}"),
                flagged("inspect", f"MarkRead{n}", (x, z), f"ch5_s6_03_mark_{n}", dialogue_id="inspect_ch5_deep_mark"))],
            # 5.6.5 empat batu lagu.
            *[entry for n, (x, z) in enumerate(VERSES, start=1) for entry in (
                flagged("inspect", f"Verse{n}", (x, z), "ch5_s6_05_started", f"ch5_s6_05_verse_{n}", dialogue_id=f"ch5_s6_05_verse_{n}"),
                flagged("inspect", f"VerseRead{n}", (x, z), f"ch5_s6_05_verse_{n}", dialogue_id="inspect_ch5_deep_songstone"))],
            # 5.6.8 batu perjanjian baru.
            flagged("inspect", "NewStone", (-5.6, 5.6), "ch5_s6_07_done", dialogue_id="inspect_ch5_deep_new_stone",
                    prop=("SongStone", 0.0, -0.9, 0, 1.35)),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/ThousandHammersB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_halls_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_halls_exit_open", dialogue_id="inspect_ch5_deep_hatch_locked"),
        ],
    },
}
towns.TOWNS.update(TOWNS)


def spawns(town="gate"):
    return towns.spawns_for(town)


def build_guardhouse():
    """Pos jaga: sel Ines di kanan belakang jeruji pagar, meja Kopral Enno di kiri. Adegan 5.1.4 saat masuk."""
    s = Scene()
    name = "MeridianGateGuardhouse"
    s.node(f'[node name="{name}" instance={s.res("PackedScene", "res://scenes/world/HouseInterior.tscn")}]',
           map_id='"southern_gate_guardhouse"')
    prop(s, "Desk", P + "DocumentDesk.tscn", -1.8, -2.5)
    prop(s, "Armor", P + "ArmorStand.tscn", -3.4, -2.4)
    prop(s, "CellBed", P + "Bed.tscn", 3.9, -2.0)
    for n, x in enumerate((1.6, 3.4)):
        prop(s, f"CellBars{n + 1}", P + "Fence.tscn", x + 0.4, -0.6, 0, 0.9)
    prop(s, "Torch", P + "Torch.tscn", 0.4, -2.8)
    s.node('[node name="LootChest" parent="."]', transform=towns.xf(-3.9, 0, 0.6),
           chest_id='"southern_gate_guardhouse"', loot_table_id='"southern_gate_guardhouse"')
    s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"{MAPS}chapter4/MeridianGate.tscn"',
           spawn_id='"from_guardhouse"')
    towns.story_nodes(s, [
        {"kind": "npc", "name": "Jailer", "npc_id": "npc_ch5_gate_jailer", "position": (-0.8, -1.4)},
        {"kind": "recruit", "name": "Ines", "npc_id": "char_ch5_ines", "position": (2.2, -1.6),
         "dialogue_ids": ["ch5_s1_04_ines_atlas"]},
        {"kind": "trigger", "name": "AtlasTrigger", "dialogue_id": "ch5_s1_04_ines_atlas", "position": (0.0, -20.0)},
    ], ".", ".")
    return f"{MAPS}chapter4/interiors/{name}.tscn", s


def wheat_mesh(s):
    if "WheatMultiMesh" not in s.res_names:
        s.res_names.add("WheatMultiMesh")
        s.sub("QuadMesh", "WheatQuad", material=s.res("Material", "res://assets/textures/mat_wheat_clump.tres"),
              size="Vector2(0.7, 0.8)", center_offset="Vector3(0, 0.4, 0)")
    return 'SubResource("WheatQuad")'


def wheat(s, name, parent, x, z, w, d, seed, spacing=0.42):
    """Petak gandum: barisan rumpun dalam satu MultiMesh, tanpa tabrakan sehingga pemain bisa berjalan di dalamnya."""
    rng = random.Random(seed)
    mesh, buffer = wheat_mesh(s), []
    rows, columns = max(int(d / 0.5), 1), max(int(w / spacing), 1)
    for row in range(rows):
        for column in range(columns):
            px = x - w / 2 + (column + 0.5) * w / columns + rng.uniform(-0.12, 0.12)
            pz = z - d / 2 + (row + 0.5) * d / rows + rng.uniform(-0.1, 0.1)
            scale, yaw = rng.uniform(0.9, 1.2), rng.uniform(-0.4, 0.4)
            buffer += [scale, 0, scale * yaw * 0.5, round(px, 3), 0, scale, 0, 0, -scale * yaw * 0.5, 0, scale, round(pz, 3)]
    data = ", ".join(f"{value:.3f}".rstrip("0").rstrip(".") if value else "0" for value in buffer)
    multimesh = s.sub("MultiMesh", f"{name}Mesh", transform_format=1, instance_count=rows * columns, mesh=mesh,
                      buffer=f"PackedFloat32Array({data})")
    s.node(f'[node name="{name}" type="MultiMeshInstance3D" parent="{parent}"]', cast_shadow=0, multimesh=multimesh)


def visibility(s, name, required="", blocked="", parent="Story"):
    flags = {key: f'"{value}"' for key, value in (("required_flag", required), ("blocked_by_flag", blocked)) if value}
    s.node(f'[node name="{name}" type="Node3D" parent="{parent}"]', script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), **flags)


def solid(s, name, albedo, roughness=0.9, alpha=False):
    """Bahan polos; aman untuk benda kecil, tidak seperti bahan triplanar dunia."""
    return s.sub("StandardMaterial3D", name, albedo_color=f"Color({albedo})", roughness=roughness, **({"transparency": 1} if alpha else {}))


def stilts(s, n, x, z, w, d):
    """Geladak rumah panggung di atas kolam `ponds`, dengan enam tiang ke dalam air."""
    planks = s.res("Material", "res://assets/textures/mat_planks.tres")
    bark = s.res("Material", "res://assets/textures/mat_bark.tres")
    deck = s.sub("BoxMesh", f"Deck{n}Mesh", material=planks, size=f"Vector3({w}, 0.16, {d})")
    post = s.sub("CylinderMesh", "StiltMesh", material=bark, top_radius=0.13, bottom_radius=0.13, height=0.9, radial_segments=8)
    s.node(f'[node name="Deck{n}" type="Node3D" parent="Ground"]', transform=xf(x, 0, z))
    s.node(f'[node name="Boards" type="MeshInstance3D" parent="Ground/Deck{n}"]', transform=xf(0, -0.06, 0), mesh=deck)
    for k, (px, pz) in enumerate(((-1, -1), (0, -1), (1, -1), (-1, 1), (0, 1), (1, 1)), start=1):
        s.node(f'[node name="Stilt{k}" type="MeshInstance3D" parent="Ground/Deck{n}"]',
               transform=xf(px * (w / 2 - 0.2), -0.4, pz * (d / 2 - 0.12)), mesh=post)


def sick_lake(s, areas):
    """Danau Willowmere: lapisan hijau dan ikan mati sampai `ch5_s3_07_done`, hujan Odalys, saringan, dan perahu kertas."""
    healed, rng = "ch5_s3_07_done", random.Random(53)
    visibility(s, "Murk", blocked=healed)
    murk = solid(s, "MurkMaterial", "0.3, 0.42, 0.1, 0.72", 0.35, True)
    for n, (x, z, w, d) in enumerate(areas, start=1):
        mesh = s.sub("PlaneMesh", f"Murk{n}Mesh", material=murk, size=f"Vector2({w}, {d})")
        s.node(f'[node name="Murk{n}" type="MeshInstance3D" parent="Story/Murk"]', transform=xf(x, -0.4, z), cast_shadow=0, mesh=mesh)
    belly = solid(s, "FishBelly", "0.82, 0.84, 0.7, 1", 0.5)
    body = s.sub("SphereMesh", "FishBody", material=belly, radius=0.16, height=0.32, radial_segments=10, rings=5)
    tail = s.sub("PrismMesh", "FishTail", material=belly, size="Vector3(0.2, 0.16, 0.04)")
    for n in range(26):
        x, z = rng.uniform(-28, 27), rng.uniform(18.5, 23.5)
        if n >= 20:
            pond = areas[1 + n % (len(areas) - 1)]
            x, z = pond[0] + rng.choice((-1, 1)) * (pond[2] / 2 - 0.4), pond[1] + rng.uniform(-1.0, 1.0)
        if -6 < x < -2 and z < 19.5:
            x += 5
        s.node(f'[node name="Fish{n + 1}" type="Node3D" parent="Story/Murk"]', transform=xf(round(x, 2), -0.38, round(z, 2), rng.randrange(360)))
        s.node(f'[node name="Body" type="MeshInstance3D" parent="Story/Murk/Fish{n + 1}"]',
               transform="Transform3D(1.5, 0, 0, 0, 0.35, 0, 0, 0, 0.62, 0, 0, 0)", mesh=body)
        s.node(f'[node name="Tail" type="MeshInstance3D" parent="Story/Murk/Fish{n + 1}"]',
               transform="Transform3D(0, 1, 0, 0, 0, -1, -1, 0, 0, -0.3, 0, 0)", mesh=tail)
    for n, (x, z) in enumerate(((-26.0, 18.6), (-22.6, -6.4), (12.0, 19.6), (24.0, 18.8)), start=1):
        prop(s, f"Fumes{n}", P + "GreenSmoke.tscn", x, z, parent="Story/Murk")
    # Hujan di depan Odalys: sejak tahap 2 kota sampai saringannya terpasang atau ia pergi.
    visibility(s, "RainNeeded", required="ch5_sub_odalys_open")
    visibility(s, "Rain", blocked="ch5_s3_rain_over", parent="Story/RainNeeded")
    drop = s.sub("BoxMesh", "RainDrop", material=solid(s, "RainMaterial", "0.66, 0.84, 0.96, 0.6", 0.3, True), size="Vector3(0.025, 0.5, 0.025)")
    s.node('[node name="Drops" type="CPUParticles3D" parent="Story/RainNeeded/Rain"]', transform=xf(-9.4, 4.4, 20.4), cast_shadow=0,
           amount=160, lifetime=0.7, preprocess=0.7, mesh=drop, emission_shape=3, emission_box_extents="Vector3(4.2, 0.2, 2)",
           direction="Vector3(0, -1, 0)", spread=1.0, gravity="Vector3(0, -6, 0)", initial_velocity_min=4.6, initial_velocity_max=5.4)
    net = s.sub("BoxMesh", "FilterMesh", material=solid(s, "Charcoal", "0.14, 0.14, 0.16, 1"), size="Vector3(1.2, 0.7, 0.24)")
    rope = s.sub("BoxMesh", "FilterRope", material=solid(s, "Rope", "0.72, 0.6, 0.4, 1"), size="Vector3(1.3, 0.07, 0.28)")
    for n, x in enumerate((-21.0, 1.8, 20.6), start=1):
        visibility(s, f"Filter{n}", required=f"ch5_s3_05_filter_{n}")
        s.node(f'[node name="Net" type="MeshInstance3D" parent="Story/Filter{n}"]', transform=xf(x, -0.12, 18.3), mesh=net)
        s.node(f'[node name="Rope" type="MeshInstance3D" parent="Story/Filter{n}"]', transform=xf(x, 0.16, 18.3), mesh=rope)
    # Jejak basah (5.3.3), jemuran halaman buku Nils, dan perahu kertas (5.3.8).
    wet = s.sub("BoxMesh", "WetPrint", material=solid(s, "Wet", "0.08, 0.1, 0.12, 0.6", 0.1, True), size="Vector3(0.12, 0.01, 0.22)")
    visibility(s, "WetTracks", required="ch5_s3_03_started")
    visibility(s, "Prints", blocked="ch5_s3_03_found", parent="Story/WetTracks")
    for n in range(26):
        x = 8.0 - n * 0.98
        z = 14.6 - (1.6 if -12.6 < x < -3.0 else 0.0) + (0.12 if n % 2 else -0.12)
        s.node(f'[node name="Print{n + 1}" type="MeshInstance3D" parent="Story/WetTracks/Prints"]',
               transform=xf(round(x, 2), 0.045, round(z, 2), 80 + 14 * (n % 3)), cast_shadow=0, mesh=wet)
    line = s.sub("BoxMesh", "DryingLine", material=solid(s, "Rope2", "0.72, 0.6, 0.4, 1"), size="Vector3(4.4, 0.03, 0.03)")
    pole = s.sub("BoxMesh", "DryingPole", material=solid(s, "Pole", "0.4, 0.29, 0.19, 1"), size="Vector3(0.1, 1.5, 0.1)")
    page = s.sub("BoxMesh", "BookPage", material=solid(s, "Paper", "0.94, 0.9, 0.78, 1"), size="Vector3(0.24, 0.34, 0.01)")
    visibility(s, "DryingPages", blocked="ch5_s3_03_found")
    for n, x in enumerate((-20.6, -16.2), start=1):
        s.node(f'[node name="Pole{n}" type="MeshInstance3D" parent="Story/DryingPages"]', transform=xf(x, 0.75, 14.1), mesh=pole)
    s.node('[node name="Line" type="MeshInstance3D" parent="Story/DryingPages"]', transform=xf(-18.4, 1.42, 14.1), mesh=line)
    for n in range(11):
        s.node(f'[node name="Page{n + 1}" type="MeshInstance3D" parent="Story/DryingPages"]',
               transform=xf(round(-20.2 + n * 0.36, 2), 1.23, 14.1, rng.randint(-14, 14)), mesh=page)
    visibility(s, "PaperBoats", required="ch5_s3_boats_out")
    hull = s.sub("PrismMesh", "BoatHull", material=solid(s, "BoatPaper", "0.97, 0.96, 0.9, 1"), size="Vector3(0.62, 0.22, 0.24)")
    sail = s.sub("PrismMesh", "BoatSail", material=solid(s, "BoatSailPaper", "1, 0.99, 0.94, 1"), size="Vector3(0.3, 0.32, 0.05)")
    for n, (x, z, yaw) in enumerate(((1.0, 19.2, 10), (2.6, 20.0, -20), (4.2, 19.0, 30), (0.0, 20.8, -8), (3.4, 21.2, 16), (1.9, 22.0, 0)), start=1):
        s.node(f'[node name="PaperBoat{n}" type="Node3D" parent="Story/PaperBoats"]', transform=xf(x, -0.32, z, yaw))
        s.node(f'[node name="Hull" type="MeshInstance3D" parent="Story/PaperBoats/PaperBoat{n}"]',
               transform="Transform3D(1, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0)", mesh=hull)
        s.node(f'[node name="Sail" type="MeshInstance3D" parent="Story/PaperBoats/PaperBoat{n}"]', transform=xf(0, 0.22, 0), mesh=sail)
    s.node('[node name="ClearSky" type="Node" parent="." node_paths=PackedStringArray("sun", "world_environment")]',
           script=s.res("Script", "res://scripts/world/LightTransition.gd"), trigger_flag=f'"{healed}"', sun='NodePath("../Sun")',
           world_environment='NodePath("../WorldEnvironment")', duration_seconds=3.0, sun_color="Color(1, 0.93, 0.8, 1)", sun_energy=1.45,
           background_color="Color(0.62, 0.78, 0.86, 1)", ambient_color="Color(0.7, 0.76, 0.84, 1)", ambient_energy=0.46,
           fog_color="Color(0.8, 0.88, 0.92, 1)", fog_density=0.006)


def build_school():
    """Sekolah Maelis di rumah panggung: 5.3.2 dimulai saat masuk."""
    s = interior_scene("WillowmereSchool", "southern_willowmere_school", "from_school", (3.9, 0, -2.2), "Willowmere")
    prop(s, "TeacherDesk", P + "DocumentDesk.tscn", 0.0, -2.6)
    prop(s, "Books", P + "Shelf.tscn", -2.4, -2.8)
    for n, (x, z) in enumerate(((-2.8, 0.2), (-1.4, 0.9), (2.0, 0.4)), start=1):
        prop(s, f"Stool{n}", P + "Stool.tscn", x, z)
    towns.story_nodes(s, [
        flagged("npc", "Maelis", (0.0, -1.3), until="ch5_s3_07_done", npc_id="npc_ch5_willow_maelis", facing="down"),
        {"kind": "trigger", "name": "SchoolTrigger", "dialogue_id": "ch5_s3_02_teacher_maelis", "position": (0.0, -20.0)}], ".", ".")
    return f"{MAPS}chapter4/interiors/WillowmereSchool.tscn", s


def build_town(town):
    s = towns.build_town(town)
    s.res_names = set()
    data = TOWNS[town]
    for n, area in enumerate(data.get("wheat", []), start=1):
        patch(s, f"Field{n}", "res://assets/textures/mat_patch_dirt.tres", area[0], area[1], area[2] + 0.6, area[3] + 0.5, 0.012)
        wheat(s, f"Wheat{n}", "Ground", *area, seed=n)
    for n, (x, z, w, d) in enumerate(data.get("ash", []), start=1):
        patch(s, f"Ash{n}", "res://assets/textures/mat_patch_ash.tres", x, z, w, d, 0.013)
        # Sisa batang yang masih berdiri di tepi petak hangus.
        wheat(s, f"Stubble{n}", "Ground", x, z - d / 2 + 0.2, w - 0.8, 0.4, 40 + n, 1.1)
    if town == "amberfield":
        # Kincir berhenti: hanya node `Rotor` di dalam scene kincir yang diberi syarat flag.
        s.node('[node name="Rotor" parent="Props/Mill"]', required_flag='"ch5_s2_mill_fixed"')
        # Parit pengairan yang terisi sejak kincir jalan.
        s.node('[node name="Ditch" type="Node3D" parent="Story"]', transform=xf(-24.0, 0, -4.0),
               script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), required_flag='"ch5_s2_mill_fixed"')
        surface = s.sub("StandardMaterial3D", "DitchWater", albedo_color="Color(0.3, 0.52, 0.62, 1)", roughness=0.12,
                        metallic_specular=0.7)
        mesh = s.sub("BoxMesh", "DitchMesh", material=surface, size="Vector3(9.0, 0.03, 0.5)")
        s.node('[node name="Water" type="MeshInstance3D" parent="Story/Ditch"]', transform=xf(0, 0.02, 0), mesh=mesh)
        s.nodes.append('[editable path="Props/Mill"]')
    if town == "dustmarch":
        # Enam Batu Jalan mengelilingi Nahla; menyala sejak lambang Raiden mendekat.
        visibility(s, "StoneLight", required="ch5_s4_stones_lit")
        for n, (x, z) in enumerate(((-24.4, -11.6), (-18.6, -11.6), (-25.2, -9.6), (-17.8, -9.6), (-25.0, -7.5), (-18.0, -7.5)), start=1):
            prop(s, f"Waystone{n}", P + "Waystone.tscn", x, z)
            prop(s, f"Glow{n}", P + "WaystoneGlow.tscn", x, z, parent="Story/StoneLight")
        # Tiga unta yang sudah pulang; tanpa tabrakan karena baru tampil di tengah cerita.
        visibility(s, "CamelsHome", required="ch5_s4_02_done")
        for n, (x, z) in enumerate(((11.0, -2.0), (13.6, -1.6), (16.4, -2.2)), start=1):
            s.node(f'[node name="Camel{n}" parent="Story/CamelsHome" instance={s.res("PackedScene", P + "Camel.tscn")}]',
                   transform=xf(x, 0, z), collision_layer=0)
    if town == "cinderhold":
        # Pijar lava ke jalan dan dinding di sekitarnya.
        for n, (x, z, reach) in enumerate(((-17.0, -1.9, 5.0), (-10.4, -1.9, 5.0), (5.0, -1.9, 5.0), (11.6, -1.9, 5.0), (-19.0, 18.8, 8.0),
                                           (-7.0, 18.8, 8.0), (5.0, 18.8, 8.0), (17.0, 18.8, 8.0)), start=1):
            s.node(f'[node name="LavaGlow{n}" type="OmniLight3D" parent="Props"]', transform=xf(x, 0.9, z),
                   light_color="Color(1, 0.46, 0.18, 1)", light_energy=1.3, omni_range=reach)
        # Tangga naik ke menara jaga.
        wood = solid(s, "LadderWood", "0.42, 0.28, 0.18, 1")
        for n, x in enumerate((22.7, 23.3), start=1):
            part(s, f"LadderRail{n}", "BoxMesh", wood, (x, 1.7, -8.42), parent="Props", size="Vector3(0.08, 3.4, 0.08)")
        for n in range(8):
            part(s, f"LadderRung{n + 1}", "BoxMesh", wood, (23.0, towns_round(0.3 + n * 0.42), -8.42), parent="Props", size="Vector3(0.56, 0.06, 0.06)")
    if town == "deepanvil":
        for n, (x, z) in enumerate(MARKS, start=1):
            prop(s, f"BorderMark{n}", P + "RedMarker.tscn", x, z - 0.9)
        for n, (x, z) in enumerate(VERSES, start=1):
            prop(s, f"SongStone{n}", P + "SongStone.tscn", x, z - 0.9)
        # Lampu di jalan utara dan selatan; tiang jalan utama sudah dari `build_ch4_towns`.
        for n, (x, z) in enumerate(((-24.6, -4.6), (-8.8, -4.6), (17.8, -4.6), (-15.4, 15.4), (9.0, 10.2), (20.0, 10.4)), start=1):
            prop(s, f"DeepLamp{n}", P + "Lamp.tscn", x, z)
        for n, (x, z) in enumerate(((-28.0, 8.4), (26.4, 15.8), (-14.0, 16.8), (7.4, 17.0)), start=1):
            s.node(f'[node name="CrystalGlow{n}" type="OmniLight3D" parent="Props"]', transform=xf(x, 1.2, z),
                   light_color="Color(0.46, 0.72, 1, 1)", light_energy=1.6, omni_range=6.0)
        # Dinding gua jauh di belakang kota.
        for n, x in enumerate((-30.0, -21.0, -12.0, -3.0, 6.0, 15.0, 24.0, 32.0), start=1):
            prop(s, f"CaveWall{n}", P + "CaveCliff.tscn", x, -17.6, n * 40, 1.5)
    if town == "willowmere":
        for n, (x, z, w, d) in enumerate(data["ponds"], start=1):
            # Geladaknya menyisakan air di kiri dan kanan, dan bersambung ke jalan di depan pintu.
            stilts(s, n, x, z + (0.5 if n == 1 else 0.35), w - (2.8 if n == 1 else 2.2), d - 0.5)
        sick_lake(s, [(-1.0, 22.5 + 25.0, 66.0, 58.6)] + [(x, z, w - 0.1, d - 0.1) for x, z, w, d in data["ponds"]])
    return s


def interior_scene(name, map_id, town_spawn, chest_position, town_scene="Amberfield"):
    """Kerangka interior cerita kota `town_scene`."""
    s = Scene()
    s.node(f'[node name="{name}" instance={s.res("PackedScene", "res://scenes/world/HouseInterior.tscn")}]', map_id=f'"{map_id}"')
    s.node('[node name="LootChest" parent="."]', transform=xf(*chest_position), chest_id=f'"{map_id}"', loot_table_id=f'"{map_id}"')
    s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"{MAPS}chapter4/{town_scene}.tscn"', spawn_id=f'"{town_spawn}"')
    return s


def build_barn():
    """Gudang Liga: dua penjaga menanyai Oswin. Adegan 5.2.4 saat masuk, lalu pertarungan dan buku panen."""
    s = interior_scene("AmberfieldBarn", "southern_amberfield_barn", "from_barn", (3.9, 0, -2.2))
    prop(s, "Desk", P + "DocumentDesk.tscn", -0.4, -2.6)
    prop(s, "Papers", P + "ManifestPapers.tscn", -0.4, -2.5)
    for n, (name, x, z, yaw) in enumerate((("Sack", -4.0, -2.4, 0), ("Sack", -3.9, 0.8, 30), ("Crate", 2.4, -2.5, 10),
                                           ("HarvestSheaf", -4.0, -0.8, 0), ("Barrel", 4.0, 0.9, 0)), start=1):
        prop(s, f"Store{n}", f"{P}{name}.tscn", x, z, yaw)
    towns.story_nodes(s, [
        flagged("npc", "OswinHeld", (-2.2, -1.4), until="ch5_s2_04_done", npc_id="char_ch5_oswin", facing="right"),
        flagged("npc", "Guard1", (0.2, -1.3), until="ch5_s2_barn_won", npc_id="npc_ch5_amber_guard", facing="left"),
        flagged("npc", "Guard2", (1.6, -0.9), until="ch5_s2_barn_won", npc_id="npc_ch5_amber_guard_tall", facing="left"),
        {"kind": "trigger", "name": "RescueTrigger", "dialogue_id": "ch5_s2_04_oswin_seeds", "position": (0.0, -20.0)},
    ], ".", ".")
    return f"{MAPS}chapter4/interiors/AmberfieldBarn.tscn", s


def build_hall():
    """Wisma Liga: jamuan Baron Crane. Tamunya hilang sejak `ch5_s2_06_done`."""
    s = interior_scene("AmberfieldHall", "southern_amberfield_hall", "from_hall", (3.9, 0, -2.4))
    prop(s, "Table", P + "FeastTable.tscn", 0.0, -1.2)
    for n, x in enumerate((-3.4, 2.6)):
        prop(s, f"Banner{n + 1}", P + "Torch.tscn", x, -2.8)
    prop(s, "Pantry", P + "Shelf.tscn", -2.0, -2.8)
    guests = (("Crane", "npc_ch5_baron_crane", (0.0, -0.3), "down"), ("Landowner", "npc_ch5_amber_landowner", (-2.0, -1.2), "right"),
              ("Landlady", "npc_ch5_amber_landlady", (2.0, -1.2), "left"), ("Lieutenant", "npc_zepharion_officer", (3.0, -0.2), "left"))
    towns.story_nodes(s, [flagged("npc", name, position, until="ch5_s2_06_done", npc_id=npc_id, facing=facing)
                          for name, npc_id, position, facing in guests] + [
        {"kind": "trigger", "name": "DinnerTrigger", "dialogue_id": "ch5_s2_06_landowner_dinner", "position": (0.0, -20.0)}], ".", ".")
    return f"{MAPS}chapter4/interiors/AmberfieldHall.tscn", s


def build_tent():
    """Tenda besar Malakor (5.4.6): adegannya dimulai saat masuk."""
    s = interior_scene("DustmarchTent", "southern_dustmarch_tent", "from_tent", (3.9, 0, -2.2), "Dustmarch")
    prop(s, "TeaTable", P + "TavernTable.tscn", 1.7, -0.9)
    prop(s, "Papers", P + "DocumentDesk.tscn", -2.6, -2.6)
    prop(s, "Lantern", P + "Torch.tscn", 0.0, -2.9)
    towns.story_nodes(s, [
        flagged("npc", "Malakor", (0.0, -1.3), until="ch5_s4_malakor_left", npc_id="boss_ch5_malakor", facing="down"),
        flagged("inspect", "ColdTea", (0.0, -1.3), "ch5_s4_06_done", dialogue_id="inspect_ch5_dust_tent_empty"),
        {"kind": "trigger", "name": "TentTrigger", "dialogue_id": "ch5_s4_06_silver_cloak", "position": (0.0, -20.0)}], ".", ".")
    return f"{MAPS}chapter4/interiors/DustmarchTent.tscn", s


def build_cellar():
    """Gudang bawah tanah Pak Idris, tempat Malakor ditahan (5.4.8, opsional)."""
    s = interior_scene("DustmarchCellar", "southern_dustmarch_cellar", "from_cellar", (-3.9, 0, 0.6), "Dustmarch")
    prop(s, "CellBed", P + "Bed.tscn", 3.9, -2.0)
    for n, x in enumerate((2.0, 3.8)):
        prop(s, f"CellBars{n + 1}", P + "Fence.tscn", x, -0.6, 0, 0.9)
    for n, (name, x, z) in enumerate((("Sack", -3.8, -2.4), ("Barrel", -2.8, -2.6), ("Crate", -1.6, -2.5))):
        prop(s, f"Store{n + 1}", f"{P}{name}.tscn", x, z)
    prop(s, "Torch", P + "Torch.tscn", 0.2, -2.8)
    towns.story_nodes(s, [{"kind": "npc", "name": "Malakor", "npc_id": "boss_ch5_malakor", "position": (2.2, -1.2), "facing": "down",
                           "dialogue_ids": ["ch5_s4_08_malakor_cell", "field_ch5_malakor_cell"]}], ".", ".")
    return f"{MAPS}chapter4/interiors/DustmarchCellar.tscn", s


def towns_round(value):
    return round(value, 3)


def build_forge_hall():
    """Balai Palu: batu perjanjian dan Dagna (5.5.2 saat masuk, 5.5.6 berbicara dengannya)."""
    s = interior_scene("CinderholdHall", "southern_cinderhold_hall", "from_hall", (3.9, 0, 0.4), "Cinderhold")
    stone = solid(s, "PactStone", "0.36, 0.34, 0.38, 1")
    part(s, "PactSlab", "BoxMesh", stone, (0, 1.15, -2.6), size="Vector3(2.0, 2.3, 0.3)")
    part(s, "PactBase", "BoxMesh", stone, (0, 0.12, -2.55), size="Vector3(2.5, 0.24, 0.6)")
    gold = solid(s, "PactGold", "0.86, 0.6, 0.28, 1", 0.45)
    for n, (y, w) in enumerate(((1.95, 1.2), (1.66, 1.5), (1.37, 1.36), (1.08, 1.5), (0.79, 0.7)), start=1):
        part(s, f"PactLine{n}", "BoxMesh", gold, (0, y, -2.43), size=f"Vector3({w}, 0.08, 0.04)")
    shape = s.sub("BoxShape3D", "PactShape", size="Vector3(2.5, 2, 0.7)")
    s.node('[node name="PactWall" type="StaticBody3D" parent="."]', transform=xf(0, 1, -2.5))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="PactWall"]', shape=shape)
    prop(s, "Desk", P + "DocumentDesk.tscn", 2.7, -1.9)
    prop(s, "Papers", P + "ManifestPapers.tscn", 2.7, -1.8)
    prop(s, "RuneStand", P + "RuneStand.tscn", -3.8, -2.3)
    prop(s, "Anvil", P + "Anvil.tscn", -3.6, 0.6)
    towns.story_nodes(s, [
        flagged("npc", "Dagna", (-1.5, -1.3), until="ch5_s5_09_done", npc_id="char_ch5_dagna", facing="down",
                dialogue_ids=["ch5_s5_06_last_order", "field_ch5_dagna_wait"]),
        actor("BrokkHall", "npc_ch5_cinder_brokk", "ch5_s5_02_hammer_pact", (1.7, 0.4), "brokk", (-1.2, 2.2)),
        {"kind": "trigger", "name": "PactTrigger", "dialogue_id": "ch5_s5_02_hammer_pact", "position": (0.0, -20.0)},
        {"kind": "inspect", "name": "PactInspect", "dialogue_id": "inspect_ch5_cinder_pact", "position": (0.0, -1.6)}], ".", ".")
    return f"{MAPS}chapter4/interiors/CinderholdHall.tscn", s


def build_tower():
    """Ruang jaga di menara: Sigrun membidik kakaknya dari jendela (5.5.5, bisa terlewat)."""
    s = interior_scene("CinderholdTower", "southern_cinderhold_tower", "from_tower", (-3.9, 0, 0.4), "Cinderhold")
    for n, (name, x, z) in enumerate((("Crate", 3.8, -2.4), ("Barrel", 2.7, -2.6), ("Sack", -3.9, -2.4), ("Stool", -1.0, -2.2)), start=1):
        prop(s, f"Store{n}", f"{P}{name}.tscn", x, z)
    dialogue = "ch5_s5_05_sigrun_shot"
    towns.story_nodes(s, [
        flagged("recruit", "Sigrun", (0.4, -1.7), until="ch5_sub_sigrun_locked", npc_id="char_ch5_sigrun", facing="up", dialogue_ids=[dialogue]),
        actor("BrokkTower", "npc_ch5_cinder_brokk", dialogue, (1.9, 0.0), "brokk", (0.2, 2.0), facing="left", leaves=False),
        {"kind": "trigger", "name": "ShotTrigger", "dialogue_id": dialogue, "position": (0.0, -20.0)}], ".", ".")
    return f"{MAPS}chapter4/interiors/CinderholdTower.tscn", s


def build_table_hall():
    """Balai Meja Palu: tujuh kursi mengelilingi meja batu (5.6.2, 5.6.6, dan 5.6.9, semuanya saat masuk)."""
    s = interior_scene("DeepanvilHall", "southern_deepanvil_hall", "from_hall", (-3.9, 0, 1.7), "Deepanvil")
    stone, gold = solid(s, "TableStone", "0.42, 0.4, 0.46, 1"), solid(s, "TableGold", "0.86, 0.66, 0.32, 1", 0.45)
    part(s, "TableTop", "CylinderMesh", stone, (0, 0.6, -0.7), top_radius=1.25, bottom_radius=1.2, height=0.16, radial_segments=14)
    part(s, "TableRim", "CylinderMesh", gold, (0, 0.61, -0.7), top_radius=1.28, bottom_radius=1.28, height=0.05, radial_segments=14)
    part(s, "TableFoot", "CylinderMesh", stone, (0, 0.27, -0.7), top_radius=0.5, bottom_radius=0.7, height=0.54, radial_segments=10)
    s.node('[node name="TableWall" type="StaticBody3D" parent="."]', transform=xf(0, 1, -0.7))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="TableWall"]',
           shape=s.sub("CylinderShape3D", "TableShape", radius=1.25, height=2.0))
    # Tujuh palu tergantung di dinding belakang.
    haft = solid(s, "HammerHaft", "0.4, 0.27, 0.17, 1")
    for n in range(7):
        x = towns_round(-3.0 + n)
        part(s, f"Haft{n + 1}", "BoxMesh", haft, (x, 2.05, -2.86), size="Vector3(0.07, 0.6, 0.05)")
        part(s, f"Head{n + 1}", "BoxMesh", gold if n == 5 else stone, (x, 2.36, -2.84), size="Vector3(0.36, 0.2, 0.12)")
    prop(s, "EmptyChair", P + "Stool.tscn", 2.7, 0.9)
    towns.story_nodes(s, [
        flagged("npc", "Morgrund", (0.0, -2.35), until="ch5_s6_06_done", npc_id="npc_ch5_deep_morgrund", facing="down",
                dialogue_ids=["field_ch5_morgrund_hall"]),
        flagged("npc", "Sif", (0.0, -2.35), "ch5_s6_07_done", npc_id="npc_ch5_deep_sif", facing="down", dialogue_ids=["field_ch5_sif_hall"]),
        actor("GimbleHall", "char_ch5_gimble", "ch5_s6_09_seven_strikes", (1.5, 1.6), "gimble", (-1.4, 2.0), facing="left"),
        {"kind": "trigger", "name": "TableTrigger", "dialogue_id": "ch5_s6_02_hammer_table", "position": (0.0, -20.0)},
        {"kind": "trigger", "name": "WeightTrigger", "dialogue_id": "ch5_s6_06_weight_of_word", "position": (1.0, -20.0)},
        {"kind": "trigger", "name": "StrikesTrigger", "dialogue_id": "ch5_s6_09_seven_strikes", "position": (2.0, -20.0)},
        {"kind": "inspect", "name": "TableInspect", "dialogue_id": "inspect_ch5_deep_table", "position": (0.0, 0.9)}], ".", ".")
    return f"{MAPS}chapter4/interiors/DeepanvilHall.tscn", s


def write_deepanvil_props():
    """Lift rantai milik Gimble (dipakai juga di markas) dan batu lagu."""
    s = prop_scene("ChainLift")
    wood, iron = solid(s, "Wood", "0.42, 0.29, 0.19, 1"), solid(s, "Iron", "0.34, 0.35, 0.4, 1", 0.5)
    brass = solid(s, "Brass", "0.8, 0.6, 0.28, 1", 0.4)
    part(s, "Deck", "BoxMesh", wood, (0, 0.09, 0), size="Vector3(1.9, 0.18, 1.6)")
    part(s, "DeckRim", "BoxMesh", iron, (0, 0.08, 0), size="Vector3(2.0, 0.1, 1.7)")
    for n, (x, z) in enumerate(((-0.92, -0.74), (0.92, -0.74), (-0.92, 0.74), (0.92, 0.74)), start=1):
        part(s, f"Post{n}", "BoxMesh", iron, (x, 1.25, z), size="Vector3(0.1, 2.3, 0.1)")
        part(s, f"Chain{n}", "CylinderMesh", brass, (x * 0.8, 3.3, z * 0.8), top_radius=0.035, bottom_radius=0.035, height=2.0, radial_segments=6)
    part(s, "Top", "BoxMesh", wood, (0, 2.44, 0), size="Vector3(2.1, 0.14, 1.8)")
    part(s, "Rail", "BoxMesh", iron, (0, 0.95, -0.74), size="Vector3(1.8, 0.08, 0.06)")
    part(s, "Wheel", "TorusMesh", brass, (0, 2.78, 0), inner_radius=0.2, outer_radius=0.32, rings=16, ring_segments=8)
    collider(s, "BoxShape3D", 1.2, size="Vector3(2.0, 2.4, 1.7)")
    write_prop("ChainLift", s)

    s = prop_scene("SongStone")
    stone, gold = solid(s, "Stone", "0.44, 0.43, 0.5, 1"), solid(s, "Gold", "0.9, 0.74, 0.4, 1", 0.4)
    part(s, "Base", "BoxMesh", solid(s, "BaseStone", "0.34, 0.33, 0.38, 1"), (0, 0.1, 0), size="Vector3(1.2, 0.2, 0.6)")
    part(s, "Slab", "BoxMesh", stone, (0, 0.85, 0), size="Vector3(0.94, 1.34, 0.26)")
    part(s, "Crown", "PrismMesh", stone, (0, 1.68, 0), size="Vector3(0.94, 0.32, 0.26)")
    for n, (y, width) in enumerate(((1.3, 0.5), (1.08, 0.66), (0.86, 0.58), (0.64, 0.66)), start=1):
        part(s, f"Line{n}", "BoxMesh", gold, (0, y, 0.14), size=f"Vector3({width}, 0.06, 0.03)")
    collider(s, "BoxShape3D", 0.9, size="Vector3(1.2, 1.8, 0.6)")
    write_prop("SongStone", s)


def cloth(s, name, tint):
    """Kain polos bertekstur kain krem yang diwarnai."""
    return s.sub("StandardMaterial3D", name, albedo_color=f"Color({tint})", roughness=0.95, uv1_scale="Vector3(0.25, 0.25, 0.25)",
                 albedo_texture=s.res("Texture2D", "res://assets/textures/tex_cloth_cream.png"), uv1_triplanar="true", texture_filter=2)


def prop_scene(name, root="StaticBody3D"):
    s = Scene()
    s.res_names = set()
    s.node(f'[node name="{name}" type="{root}"]')
    return s


def part(s, name, kind, material, position, yaw=0.0, parent=".", **shape):
    mesh = s.sub(kind, f"{name}Mesh", material=material, **shape)
    s.node(f'[node name="{name}" type="MeshInstance3D" parent="{parent}"]', transform=xf(*position, yaw), mesh=mesh)


def collider(s, kind, y, **shape):
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="."]', transform=xf(0, y, 0), shape=s.sub(kind, "Collider", **shape))


def write_prop(name, s, folder="props/"):
    (ROOT / f"scenes/world/{folder}{name}.tscn").write_text(s.text(), encoding="utf-8", newline="\n")
    print("TULIS", name)


TENT_CLOTHS = {"Red": "0.78, 0.3, 0.2, 1", "Blue": "0.3, 0.46, 0.7, 1", "Ochre": "0.92, 0.66, 0.26, 1"}


def write_dustmarch_props():
    """Tenda berwarna, rumah tenda, tenda besar, unta, dan Batu Jalan beserta cahayanya."""
    for color, tint in TENT_CLOTHS.items():
        s = prop_scene(f"Tent{color}")
        part(s, "Cloth", "PrismMesh", cloth(s, "ClothMaterial", tint), (0, 1, 0), size="Vector3(3, 2, 3.2)")
        part(s, "Opening", "PrismMesh", solid(s, "Dark", "0.12, 0.09, 0.08, 1"), (0, 0.7, 1.6), size="Vector3(1, 1.4, 0.06)")
        part(s, "Ridge", "BoxMesh", solid(s, "Pole", "0.42, 0.28, 0.18, 1"), (0, 2.0, 0), size="Vector3(0.08, 0.08, 3.5)")
        collider(s, "BoxShape3D", 1, size="Vector3(3, 2, 3.2)")
        write_prop(f"Tent{color}", s)
    for color, wall, roof in (("Red", "0.96, 0.88, 0.72, 1", TENT_CLOTHS["Red"]), ("Blue", "0.94, 0.86, 0.7, 1", TENT_CLOTHS["Blue"])):
        s = prop_scene(f"TentHouse{color}")
        top = cloth(s, "RoofMaterial", roof)
        pole, gold = solid(s, "Pole", "0.42, 0.28, 0.18, 1"), solid(s, "Gold", "0.9, 0.7, 0.3, 1", 0.4)
        part(s, "Walls", "BoxMesh", cloth(s, "WallMaterial", wall), (0, 0.95, 0), size="Vector3(4, 1.9, 3)")
        part(s, "Hem", "BoxMesh", top, (0, 0.16, 0), size="Vector3(4.08, 0.32, 3.08)")
        part(s, "Band", "BoxMesh", top, (0, 1.72, 0), size="Vector3(4.08, 0.2, 3.08)")
        part(s, "Roof", "PrismMesh", top, (0, 2.62, 0), size="Vector3(5.0, 1.5, 3.7)")
        part(s, "Door", "BoxMesh", solid(s, "Dark", "0.14, 0.1, 0.09, 1"), (-0.8, 0.76, 1.52), size="Vector3(0.86, 1.52, 0.06)")
        part(s, "Curtain", "BoxMesh", top, (-0.36, 0.76, 1.59), size="Vector3(0.24, 1.52, 0.08)")
        for n, (x, z) in enumerate(((-2.06, 1.56), (2.06, 1.56), (-2.06, -1.56), (2.06, -1.56)), start=1):
            part(s, f"Pole{n}", "CylinderMesh", pole, (x, 1.05, z), top_radius=0.07, bottom_radius=0.07, height=2.1, radial_segments=8)
        part(s, "Finial", "SphereMesh", gold, (0, 3.42, 1.7), radius=0.11, height=0.22, radial_segments=10, rings=5)
        collider(s, "BoxShape3D", 1.3, size="Vector3(4.24, 2.6, 3.24)")
        write_prop(f"TentHouse{color}", s)
    s = prop_scene("TentGrand")
    dark, silver = cloth(s, "NightCloth", "0.34, 0.3, 0.42, 1"), solid(s, "Silver", "0.8, 0.82, 0.88, 1", 0.35)
    part(s, "Walls", "BoxMesh", dark, (0, 1.2, 0), size="Vector3(6, 2.4, 4.4)")
    part(s, "Roof", "PrismMesh", dark, (0, 3.5, 0), size="Vector3(7.2, 2.2, 5.2)")
    part(s, "Trim", "BoxMesh", silver, (0, 2.28, 0), size="Vector3(6.1, 0.14, 4.5)")
    part(s, "Hem", "BoxMesh", silver, (0, 0.08, 0), size="Vector3(6.1, 0.16, 4.5)")
    part(s, "Door", "BoxMesh", solid(s, "Dark", "0.07, 0.06, 0.09, 1"), (0, 0.98, 2.24), size="Vector3(1.2, 1.76, 0.08)")
    for n, x in enumerate((-0.72, 0.72), start=1):
        part(s, f"Rope{n}", "CylinderMesh", silver, (x, 1.1, 2.34), top_radius=0.05, bottom_radius=0.05, height=2.2, radial_segments=8)
    collider(s, "BoxShape3D", 1.5, size="Vector3(6.2, 3, 4.6)")
    write_prop("TentGrand", s)

    camel = (ROOT / "scenes/world/props/HorseBrineport.tscn").read_text(encoding="utf-8")
    camel = camel.replace("prop_horse_brineport", "prop_camel").replace("HorseBrineport", "Camel")
    (ROOT / "scenes/world/props/Camel.tscn").write_text(camel, encoding="utf-8", newline="\n")

    s = prop_scene("Waystone")
    stone = solid(s, "Stone", "0.5, 0.48, 0.52, 1")
    part(s, "Base", "CylinderMesh", solid(s, "BaseStone", "0.4, 0.38, 0.4, 1"), (0, 0.08, 0), top_radius=0.62, bottom_radius=0.7, height=0.16, radial_segments=12)
    part(s, "Obelisk", "CylinderMesh", stone, (0, 1.1, 0), 45, top_radius=0.32, bottom_radius=0.52, height=1.9, radial_segments=4)
    part(s, "Tip", "CylinderMesh", stone, (0, 2.2, 0), 45, top_radius=0.0, bottom_radius=0.32, height=0.3, radial_segments=4)
    for n, (y, z, w) in enumerate(RUNE_LINES, start=1):
        part(s, f"Rune{n}", "BoxMesh", solid(s, "Carving", "0.24, 0.26, 0.32, 1"), (0, y, z), size=f"Vector3({w}, 0.07, 0.05)")
    collider(s, "CylinderShape3D", 1.1, radius=0.7, height=2.2)
    write_prop("Waystone", s)

    s = prop_scene("WaystoneGlow", "Node3D")
    light = s.sub("StandardMaterial3D", "RuneLight", albedo_color="Color(0.6, 0.9, 1, 1)", emission_enabled="true",
                  emission="Color(0.35, 0.8, 1, 1)", emission_energy_multiplier=2.4)
    for n, (y, z, w) in enumerate(RUNE_LINES, start=1):
        part(s, f"Rune{n}", "BoxMesh", light, (0, y, z + 0.015), size=f"Vector3({w + 0.02}, 0.09, 0.05)")
    s.node('[node name="Light" type="OmniLight3D" parent="."]', transform=xf(0, 1.1, 0.9), light_color="Color(0.5, 0.85, 1, 1)",
           light_energy=0.9, omni_range=3.6)
    write_prop("WaystoneGlow", s)

    s = prop_scene("WaystonePad", "Area3D")
    s.nodes.clear()
    s.node('[node name="WaystonePad" type="Area3D"]', collision_layer=2, collision_mask=0, monitoring="false",
           script=s.res("Script", "res://scripts/world/WaystonePad.gd"), prompt_key='"waystone"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="."]', transform=xf(0, 0.5, 0),
           shape=s.sub("BoxShape3D", "Reach", size="Vector3(1, 1, 0.8)"))
    prop(s, "Stone", P + "Waystone.tscn", 0, -0.95, parent=".")
    s.node(f'[node name="Glow" parent="." instance={s.res("PackedScene", P + "WaystoneGlow.tscn")}]', unique_name_in_owner="true",
           transform=xf(0, 0, -0.95))
    s.node('[node name="Arrival" type="Marker3D" parent="."]', unique_name_in_owner="true", transform=xf(0, 0, 0.5))
    write_prop("WaystonePad", s, "")


# Garis ukiran di muka depan Batu Jalan: tinggi, letak Z, dan lebar.
RUNE_LINES = ((0.62, 0.35, 0.34), (0.95, 0.325, 0.2), (1.28, 0.302, 0.3), (1.6, 0.28, 0.14))


def write_wheat_tile():
    """Benda satu petak War Battle (1,6 unit) untuk medan `g` di war_rules.json."""
    s = Scene()
    s.res_names = set()
    s.node('[node name="WheatTile" type="Node3D"]')
    wheat(s, "Wheat", ".", 0.0, 0.0, 1.45, 1.4, 7, 0.36)
    (ROOT / "scenes/battle/effects/WheatTile.tscn").write_text(s.text(), encoding="utf-8", newline="\n")


def write(path, scene):
    """Fungsi kota Timur menulis jalur `chapter4` dan dialog `field_ch4_`; di sini semuanya milik Chapter 5."""
    text = scene.text().replace("scenes/world/chapter4/", "scenes/world/chapter5/").replace('"field_ch4_', '"field_ch5_')
    if path.endswith("/Dustmarch.tscn"):
        text = text.replace("props/House.tscn", "props/TentHouseRed.tscn").replace("props/HouseSlate.tscn", "props/TentHouseBlue.tscn")
    if path.endswith("/Deepanvil.tscn"):
        text = text.replace("props/Bush.tscn", "props/Rock.tscn")
    if path.endswith("/Cinderhold.tscn"):
        # Kota di lereng gunung api: lava menggantikan air, batu menggantikan semak.
        text = text.replace("mat_water.tres", "mat_lava.tres").replace("props/Bush.tscn", "props/Rock.tscn")
    target = ROOT / path.replace("res://", "").replace("chapter4", "chapter5")
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text, encoding="utf-8", newline="\n")
    print("TULIS", target)


if __name__ == "__main__":
    for town_id, data in TOWNS.items():
        write(f"{MAPS}chapter4/{data['scene']}.tscn", build_town(town_id))
        for kind, home in towns.all_interiors(town_id):
            write(*towns.build_interior(town_id, kind, home))
    write(*build_guardhouse())
    write(*build_barn())
    write(*build_hall())
    write(*build_school())
    write(*build_tent())
    write(*build_cellar())
    write(*build_forge_hall())
    write(*build_tower())
    write_deepanvil_props()
    write(*build_table_hall())
    write_dustmarch_props()
    write_wheat_tile()
