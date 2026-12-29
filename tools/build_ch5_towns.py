"""Membuat kota Chapter 5: Meridian Gate (`MeridianGate.tscn`), Amberfield (`Amberfield.tscn`), Willowmere
(`Willowmere.tscn`), Dustmarch (`Dustmarch.tscn`), Cinderhold (`Cinderhold.tscn`), Deepanvil (`Deepanvil.tscn`), Palmreach (`Palmreach.tscn`), Ravenholt (`Ravenholt.tscn`) beserta interiornya, dengan standar dan fungsi yang sama seperti kota Timur (`build_ch4_towns.py`).

Jalankan dari root proyek: python tools/build_ch5_towns.py
Satu kota saja, tanpa interiornya: python tools/build_ch5_towns.py --only amberfield
Data warga, toko, dan dialognya di data/json; `spawns()` di sini harus sama dengan `spawns` kota itu di maps.json.
Kota Selatan berikutnya cukup ditambahkan di `TOWNS`.
"""
import argparse
import math
import random
import re
import sys

import build_ch4_towns as towns
import ch5_terrain as terrain
from build_ch4_dungeons import tidy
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
# Palmreach: kendi minyak Ormond dan bahan kuali Jossa.
OILS = ((9.6, 15.0), (16.8, -1.0), (21.0, 11.2))
# Ravenholt: keranjang loteng murid Maelis, dan kurungan empat gagak pos Kakek Gohan.
BASKETS = ((-8.6, 11.8), (7.4, 11.8), (14.9, 11.8))
RAVENS = ((-18.4, -4.4), (9.6, -4.4), (-13.4, 15.8), (-27.4, -1.0))
FOODS = ((-0.8, 15.0), (-27.2, 11.6), (26.4, 6.2))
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
                  ("Well", -5.4, 7.6, 0, 0.85), ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Barrel", -1.6, 9.2, 0, 0.9),
                  ("FarmCart", -21.4, 5.9, 100, 0.85), ("Sack", -7.8, -1.0, 20, 1.0), ("Crate", -13.0, -1.0, 10, 1.0),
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
        # Kamera rendah; preset `southern_city` mengurangi kemiringannya 2,5 derajat lagi.
        "camera": {"tilt_degrees": 19.5, "distance": 9.5, "target_offset": (0.0, 1.5, 0.0),
                   "dof_near_margin": 1.6, "dof_near_transition": 2.5, "dof_far_margin": 5.0, "dof_far_transition": 9.0},
        # Kamera serendah ini masuk ke dedaunan pohon selatan, jadi barisnya dipindah ke belakang kamera.
        "south_tree_distance": 14.5,
        # Atap rumah selatan yang lewat tepat di samping kamera ikut memudar (`OcclusionFader`).
        "near_clearance": 3.0,
        "decor": [("Warehouse", 14.0, -9.6, 0, 1.0), ("CellarHatch", 18.9, -8.2, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0),
                  ("HouseBurnt", -20.6, -9.2, 0, 1.0), ("HouseBurnt", 5.0, -9.2, 0, 1.0),
                  # Benda tinggi tidak boleh berdiri tepat di depan jalan utama: kamera rendahnya melihat dari sana.
                  ("Well", 2.0, -1.4, 0, 0.85), ("FarmCart", -6.8, 9.3, 100, 0.9), ("FarmCart", 8.7, 7.7, 75, 0.85),
                  ("HarvestBale", 24.0, 16.0, 0, 1.0), ("HarvestBale", 25.7, 16.6, 80, 1.0), ("HarvestSheaf", 22.6, 16.6, 0, 1.0),
                  ("HarvestSheaf", -13.2, 0.25, 0, 0.8), ("HarvestSheaf", -12.4, 0.1, 40, 0.75), ("HarvestBale", -26.6, 5.8, 10, 1.0),
                  ("Fence", 21.6, 0.2, 0, 1.0), ("Fence", 23.6, 0.2, 0, 1.0), ("Fence", 25.6, 0.2, 0, 1.0),
                  ("RedMarker", 21.0, 0.3, 0, 0.9), ("Barrel", -9.6, -8.0, 0, 1.0), ("Barrel", -8.9, -8.3, 0, 1.0),
                  *[("TrainingDummy", x, 15.8, 0, 1.0) for x in (-20.0, -9.6, 3.6)],
                  ("Sack", 11.0, -7.2, 0, 1.0), ("Crate", 17.2, -7.2, 10, 0.9),
                  # Kelompok kecil di kaki bangunan dan tepi ladang.
                  ("LogPile", -17.3, -9.0, 0, 1.0), ("Sack", -23.8, -8.8, 20, 0.9), ("Sack", -23.4, -8.2, 70, 0.8),
                  ("Sack", -1.2, -8.6, 80, 1.0), ("Sack", -1.9, -8.7, 30, 0.9), ("Barrel", -0.4, -8.6, 0, 0.9),
                  ("LogPile", 9.0, -8.9, 90, 1.0), ("Stump", 8.7, -7.8, 0, 1.0), ("Bush", -7.4, -9.2, 0, 1.0), ("Bush", 1.2, -9.4, 60, 0.9),
                  ("LogPile", -16.2, 9.4, 0, 1.0), ("Barrel", -16.3, 10.7, 0, 0.9), ("Crate", -8.2, 10.4, 15, 0.9), ("Barrel", -8.3, 9.5, 0, 1.0),
                  ("Stump", 7.8, 10.7, 0, 1.0), ("LogPile", 7.9, 9.4, 0, 0.9), ("Barrel", 15.2, 10.6, 0, 0.9), ("Sack", 15.3, 9.8, 40, 1.0),
                  ("HarvestBale", 21.2, 9.3, 90, 0.9), ("HarvestBale", -22.2, 9.3, 90, 0.9), ("Bush", -13.8, 10.4, 0, 0.9), ("Bush", 2.3, 9.9, 90, 0.9),
                  ("Bush", 26.9, 10.0, 0, 1.0), ("HarvestSheaf", 25.6, 6.2, 0, 1.0), ("HarvestSheaf", 24.8, 6.6, 50, 0.9), ("HarvestBale", 26.6, 7.0, 80, 0.9),
                  ("Fence", -8.0, -0.5, 0, 1.0), ("Fence", -6.0, -0.5, 0, 1.0)],
        # Pemandangan di luar batas kota: lereng di utara dengan pohon berlapis dan atap lumbung desa tetangga.
        "backdrop": {"slope": (-19.0, -44.0, 7.0), "width": 170.0, "rows": (-22.0, -26.0, -31.0, -37.0), "spacing": 3.6,
                     "sides": (-36.0, -39.5, 34.0, 37.5), "side_depth": (-18.0, 12.0), "road": (-1.0, 6.0),
                     "barns": [("Warehouse", -31.0, -23.6, 12), ("House", -9.0, -24.0, -8), ("Warehouse", 11.0, -24.4, 6), ("House", 33.0, -23.8, 10)]},
        # Parit pengairan (z tengah, lebar) dari tepi barat sampai tepi timur; jembatannya di tiap jalan tegak.
        "ditch": (-3.3, 1.7),
        # Petak gandum utuh (x, z, lebar, dalam) dan petak yang sudah hangus.
        "wheat": [(24.0, -1.1, 7.4, 2.0), (-10.2, -1.3, 9.6, 1.6), (-21.0, 19.2, 14.0, 3.6), (-6.0, 19.2, 13.0, 3.6),
                  (6.6, 19.2, 8.6, 3.6), (-14.6, 6.5, 9.0, 2.2), (-27.7, 8.8, 2.8, 3.0)],
        "ash": [(9.4, -1.2, 7.6, 2.0), (12.6, 6.1, 9.0, 2.4), (18.0, 18.6, 8.0, 5.0), (-19.6, -1.2, 7.0, 2.0)],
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
                    prop=("RedMarker", 0.5, -0.35, 0, 0.9)),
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
                  ("Crate", 7.3, -7.5, 15, 1.0), ("LogPile", -25.6, 6.0, 90, 0.9), ("Stump", -7.6, -0.6, 0, 1.0),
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
        # Batu Jalan di sekeliling Nahla; tidak boleh lebih ke utara, karena di sana tebing pintu reruntuhan.
        "stones": [(-25.3, -9.9), (-17.7, -9.9), (-25.7, -8.4), (-17.3, -8.4), (-25.2, -6.9), (-17.8, -6.9)],
        "decor": [("MineEntrance", -21.5, -11.6, 0, 1.0), ("Well", -5.4, 8.0, 0, 0.85), ("Stall", -10.4, -1.0, 0, 1.0),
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
        # Tidak ada gerbang: keluar masuknya hanya lewat lift rantai (`town_lift()`).
        "exit": None,
        "west_exit": {"target": MAPS + "chapter4/DeepanvilTunnel.tscn", "spawn": "from_east", "flag": "ch5_s6_02_done",
                      "inspect": "inspect_ch5_deep_tunnel_barred", "barricade": True},
        # Danau bawah tanah.
        "ponds": [(-1.0, 19.8, 46.0, 4.0)],
        "decor": [("CellarHatch", 0.3, 9.6, 0, 1.0), ("Anvil", -26.8, -4.4, 0, 1.0),
                  ("OrePile", -28.4, -4.6, 0, 1.0), ("Crystal", -28.2, 8.0, 0, 1.0), ("Crystal", 26.6, 15.6, 40, 1.1),
                  ("Crystal", -14.2, 16.4, 80, 0.9), ("Crystal", 7.4, 16.6, 10, 0.9),
                  ("Minecart", -20.6, 6.0, 90, 1.0), ("Barrel", 9.0, 6.2, 0, 1.0), ("Crate", 10.2, 6.0, 12, 1.0),
                  ("Stall", 14.6, -1.2, 0, 1.0), ("Stall", -8.4, -1.2, 0, 1.0), ("Barrel", -26.4, 15.4, 0, 1.0),
                  ("Crate", 21.0, 16.2, 15, 1.0)],
        "extra_spawns": {"from_world": [25.6, 0, 1.1], "from_tunnel": [-27.0, 0, 2.6], "from_hall": [5.0, 0, -5.7], "from_halls_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["hall"],
        "story": [
            # 5.6.1 Morgrund menyambut di dekat lift, dan sudah berdiri di sana sejak peta dimuat.
            {"kind": "area", "name": "WelcomeTrigger", "dialogue_id": "ch5_s6_01b_thane_welcome", "position": (21.4, 2.6), "size": (1.2, 5.0)},
            actor("MorgrundWelcome", "npc_ch5_deep_morgrund", "ch5_s6_01b_thane_welcome", (18.4, 2.4), "", (-9.0, 0.0), facing="right",
                  on_stage=True),
            flagged("npc", "Gimble", (23.2, 0.3), until="ch5_s6_09_done", npc_id="char_ch5_gimble", facing="down",
                    dialogue_ids=["field_ch5_gimble_town"]),
            {"kind": "inspect", "name": "LiftUp", "dialogue_id": "field_ch5_deep_lift_up", "position": (25.6, 0.1)},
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
    # Teluk hangat: pasir, pohon palem, mercusuar di ujung timur, dan dermaga panjang di selatan.
    "palmreach": {
        "scene": "Palmreach", "map_id": "southern_palmreach", "location": "southern_palmreach",
        "entry_spawns": ["from_world", "from_harbor"],
        "facilities": [(0, "inn"), (1, "item_shop"), (2, "armor_shop"), (4, "rune_shop")],
        "landmark": (3, "VillageHall", 0.0),
        "homes": ["sailmaker", "diver", "spicer", "fisherwife", "shipwright"],
        "land": "res://assets/textures/mat_sand.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("Fence", 2.0, ["Palm"]),
        "sun": ("Color(1, 0.94, 0.8, 1)", 1.45), "ambient": "Color(0.74, 0.8, 0.88, 1)",
        "background": "Color(0.6, 0.82, 0.92, 1)", "fog": "Color(0.72, 0.88, 0.94, 1)", "fog_density": 0.005,
        "harbor": True,
        "exit": (SOUTH_MAP, "southern_palmreach"),
        "west_exit": {"target": MAPS + "chapter4/PalmreachReef.tscn", "spawn": "from_east", "flag": "ch5_s7_06_done",
                      "inspect": "inspect_ch5_palm_reef_barred", "barricade": True},
        "decor": [("Lighthouse", 23.0, -9.2, 0, 1.0), ("CellarHatch", 0.3, 9.6, 0, 1.0),
                  ("Palm", -28.2, 10.6, 0, 1.0), ("Palm", -27.6, -6.6, 60, 0.95), ("Palm", 9.4, -7.4, 120, 1.0), ("Palm", 26.4, 1.0 - 2.6, 200, 1.05),
                  ("Palm", 8.8, 5.6, 40, 0.9), ("Palm", -15.6, 5.4, 160, 0.95), ("Palm", 17.6, 8.6, 250, 0.9),
                  ("FishingNet", 9.6, 16.2, 0, 1.0), ("Barrel", 7.8, 16.3, 0, 0.9), ("Stall", 14.6, -1.2, 0, 1.0), ("Stall", -10.6, -1.2, 0, 1.0),
                  ("Crate", -1.6, 16.3, 10, 1.0), ("Sack", -0.6, 16.3, 0, 1.0), ("Crate", -22.6, 16.2, 0, 1.0), ("Barrel", -17.6, 16.3, 0, 1.0),
                  ("Stall", 26.6, 5.0, 0, 0.9), ("Crate", 13.0, 16.2, 20, 1.0), ("Coral", -28.6, 14.8, 30, 1.1), ("Coral", 26.8, 15.8, 80, 0.9),
                  ("Rowboat", 18.0, 19.2, 90, 1.0)],
        "extra_spawns": {"from_reef": [-27.0, 0, 2.6], "from_hall": [5.0, 0, -5.7], "from_shipyard_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["hall"],
        "story": [
            # 5.7.2 di dermaga timur, setelah menerima taruhan Rafe di penginapan.
            flagged("npc", "DockGuard", (17.2, 15.2), "ch5_s7_02_started", "ch5_s7_dock_won", npc_id="npc_ch5_palm_marine", facing="up",
                    dialogue_ids=["ch5_s7_02b_dock_guard"]),
            flagged("npc", "DockGuard2", (19.0, 15.4), "ch5_s7_02_started", "ch5_s7_dock_won", npc_id="npc_ch5_palm_marine", facing="up",
                    dialogue_ids=["ch5_s7_02b_dock_guard"]),
            flagged("inspect", "Gull", (18.6, 15.8), "ch5_s7_02_done", dialogue_id="inspect_ch5_palm_gull"),
            actor("RafeRuns", "char_ch5_rafe", "ch5_s7_02c_blind_gull", (18.8, 14.6), "start", (6.0, -1.8), "left", False),
            actor("LucanRuns", "npc_ch5_palm_lucan", "ch5_s7_02c_blind_gull", (13.8, 14.2), "lucan", (-7.0, -0.8), "right"),
            flagged("npc", "RafeWaits", (15.6, 14.8), "ch5_s7_02_done", "ch5_s7_06_done", npc_id="char_ch5_rafe", facing="down",
                    dialogue_ids=["field_ch5_rafe_dock"]),
            flagged("npc", "RafeCrew", (15.6, 14.8), "ch5_s7_07_done", "ch5_s7_09_done", npc_id="char_ch5_rafe", facing="down",
                    dialogue_ids=["ch5_s7_08b_four_again", "ch5_s7_08_rafe_crew", "field_ch5_rafe_dock_late"]),
            # 5.7.3 mercusuar.
            flagged("inspect", "LighthouseDark", (23.8, -5.4), until="ch5_s7_03_done", dialogue_id="inspect_ch5_palm_lighthouse_dark"),
            *[flagged("inspect", f"Oil{n}", (x, z), "ch5_s7_03_started", f"ch5_s7_03_oil_{n}", dialogue_id=f"ch5_s7_03_oil_{n}",
                      prop=("Barrel", 0.5, -0.5, n * 30, 0.55)) for n, (x, z) in enumerate(OILS, start=1)],
            # 5.7.4, 5.7.9 di Balai Syahbandar.
            {"kind": "door", "name": "DoorHall", "position": (5.0, -6.9), "required_flag": "ch5_s7_02_done",
             "target": MAPS + "chapter4/interiors/PalmreachHall.tscn"},
            flagged("inspect", "HallLocked", (5.0, -6.9), until="ch5_s7_02_done", dialogue_id="inspect_ch5_palm_hall_locked"),
            # 5.7.5 kuali Jossa (bisa terlewat).
            {"kind": "recruit", "name": "Jossa", "npc_id": "char_ch5_jossa", "position": (-4.9, 5.5), "required_flag": "ch5_sub_jossa_open",
             "dialogue_ids": ["ch5_s7_05b_last_ladle", "ch5_s7_05_jossa_pot"]},
            flagged("inspect", "PotCold", (-6.0, 6.2), "ch5_sub_jossa_locked", dialogue_id="inspect_ch5_palm_pot_cold"),
            flagged("inspect", "PotWarm", (-6.0, 6.2), "ch5_sub_jossa_done", dialogue_id="inspect_ch5_palm_pot"),
            *[flagged("inspect", f"Food{n}", (x, z), "ch5_s7_05_started", f"ch5_s7_05_food_{n}", dialogue_id=f"ch5_s7_05_food_{n}")
              for n, (x, z) in enumerate(FOODS, start=1)],
            # 5.7.6 Maelis di dermaga tengah.
            flagged("npc", "MaelisPier", (-7.6, 15.2), "ch5_s7_04_done", "ch5_s7_06_done", npc_id="npc_ch5_willow_maelis", facing="down",
                    dialogue_ids=["ch5_s7_06_princess_name"]),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/CoralShipyardB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_shipyard_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_shipyard_exit_open", dialogue_id="inspect_ch5_palm_hatch_locked"),
        ],
        "interior_story": {"inn": [
            flagged("npc", "Rafe", (1.2, 0.4), "ch5_s7_01_done", "ch5_s7_dock_won", npc_id="char_ch5_rafe", facing="down",
                    dialogue_ids=["ch5_s7_02_rafe_wager", "field_ch5_rafe_inn"])]},
    },
    # Bekas ibu kota Selatan di atas bukit, diduduki dan diberi jam malam sampai pertempuran terakhir dimenangkan.
    "ravenholt": {
        "scene": "Ravenholt", "map_id": "southern_ravenholt", "location": "southern_ravenholt",
        "entry_spawns": ["from_world"],
        "facilities": [(0, "smithy"), (1, "inn"), (2, "item_shop"), (4, "armor_shop"), (5, "rune_shop")],
        "landmark": (3, "VillageHall", 0.0),
        "homes": ["bookbinder", "tailor", "clockmaker", "chandler", "mason"],
        "land": "res://assets/textures/mat_stone_brick.tres", "street": "res://assets/textures/mat_patch_cobble.tres",
        "boundary": ("StoneWall", 2.0, ["Pine"]),
        "sun": ("Color(0.6, 0.68, 0.94, 1)", 0.8), "ambient": "Color(0.5, 0.54, 0.78, 1)",
        "background": "Color(0.1, 0.11, 0.2, 1)", "fog": "Color(0.26, 0.28, 0.42, 1)", "fog_density": 0.009,
        "exit": (SOUTH_MAP, "southern_ravenholt"),
        "west_exit": {"target": MAPS + "chapter4/RavenholtHill.tscn", "spawn": "from_east", "flag": "ch5_s8_06_done",
                      "inspect": "inspect_ch5_raven_west_barred", "barricade": True},
        "decor": [("CellarHatch", 0.3, 9.6, 0, 1.0), ("Crate", 10.8, -7.2, 0, 1.0), ("Crate", 11.7, -7.0, 16, 0.9), ("Barrel", 9.4, -7.2, 0, 1.0),
                  ("FlagPole", 4.2, -0.7, 0, 1.0), ("Well", -16.6, 6.2, 0, 0.85), ("Stall", 14.6, -1.2, 0, 1.0), ("Stall", -10.6, -1.2, 0, 1.0),
                  ("FortTower", -28.6, -11.6, 0, 0.7), ("FortTower", 27.4, -11.6, 0, 0.7), ("Barrel", -21.4, 15.8, 0, 1.0), ("Crate", 22.4, 15.8, 10, 1.0),
                  ("Sack", -22.4, 15.8, 0, 1.0), ("Pine", -27.6, 15.0, 0, 0.8), ("Pine", 26.6, 15.6, 40, 0.8), ("ArmorStand", 15.3, -7.2, 0, 1.0),
                  *[("RavenCage", x, z - 0.9, 0, 1.0) for x, z in RAVENS]],
        "extra_spawns": {"from_hill": [-27.0, 0, 2.6], "from_hall": [5.0, 0, -5.7], "from_fort_hatch": [0.3, 0, 12.2]},
        "extra_interiors": ["hall"],
        "story": [
            # 5.8.1 Wendel menunggu di dekat gerbang; adegannya mulai begitu rombongan keluar dari karung.
            {"kind": "trigger", "name": "ArrivalTrigger", "dialogue_id": "ch5_s8_01_occupied_city", "position": (0.0, -40.0)},
            # 5.8.2 Drace dan Vane di depan balai kota; pemicunya di kedua sisi jalan utara.
            *[{"kind": "area", "name": f"Quarrel{side}", "dialogue_id": "ch5_s8_02_marshal_and_general", "position": (x, -5.0), "size": (1.2, 5.4)}
              for side, x in (("East", 10.6), ("West", -1.0))],
            actor("DraceQuarrel", "boss_ch5_drace", "ch5_s8_02_marshal_and_general", (4.2, -4.6), "", (0.8, -2.4), "right", on_stage=True),
            actor("VaneQuarrel", "npc_general_vane", "ch5_s8_02_marshal_and_general", (6.4, -4.6), "", (-9.0, 0.6), "left", on_stage=True),
            {"kind": "door", "name": "DoorHall", "position": (5.0, -6.9), "required_flag": "ch5_s8_02_done",
             "target": MAPS + "chapter4/interiors/RavenholtHall.tscn", "spawn": "from_town"},
            flagged("inspect", "HallLocked", (5.0, -6.9), until="ch5_s8_02_done", dialogue_id="inspect_ch5_raven_hall_locked"),
            # 5.8.3 keranjang bertali di bawah tiga loteng.
            *[entry for n, (x, z) in enumerate(BASKETS, start=1) for entry in (
                flagged("inspect", f"Attic{n}", (x, z), "ch5_s8_03_started", f"ch5_s8_03_attic_{n}", dialogue_id=f"ch5_s8_03_attic_{n}"),
                flagged("inspect", f"Basket{n}", (x, z), f"ch5_s8_03_attic_{n}", dialogue_id="inspect_ch5_raven_basket"))],
            # 5.8.5 empat gagak pos; burungnya hilang begitu dilepas.
            *[flagged("inspect", f"Raven{n}", (x, z), "ch5_s8_05_started", f"ch5_s8_05_raven_{n}", dialogue_id=f"ch5_s8_05_raven_{n}")
              for n, (x, z) in enumerate(RAVENS, start=1)],
            # 5.8.8 wakil tujuh kota, dan tiang bendera.
            *[flagged("npc", name, position, "ch5_s8_07_done", "ch5_completed", npc_id=npc_id, facing="down",
                      dialogue_ids=[f"ch5_s8_08_cloth_{n}", f"field_ch5_raven_{name.lower()}"])
              for n, (name, npc_id, position) in enumerate((
                  ("Wil", "npc_ch5_gate_wil", (20.6, 0.8)), ("Marga", "npc_ch5_amber_marga", (12.0, 5.4)), ("Birger", "npc_ch5_willow_birger", (-7.0, 0.6)),
                  ("Tarek", "npc_ch5_dust_tarek", (-19.4, 0.8)), ("Brokk", "npc_ch5_cinder_brokk", (-15.4, -4.2)), ("Ulfa", "npc_ch5_deep_ulfa", (18.4, -4.2)),
                  ("Lucan", "npc_ch5_palm_lucan", (2.6, 15.0))), start=1)],
            flagged("inspect", "PoleBlack", (4.2, 0.5), until="ch5_s8_07_done", dialogue_id="inspect_ch5_raven_pole_black"),
            flagged("inspect", "PoleEmpty", (4.2, 0.5), "ch5_s8_07_done", "ch5_s8_08_done", dialogue_id="inspect_ch5_raven_pole_empty"),
            flagged("inspect", "PolePatch", (4.2, 0.5), "ch5_s8_08_done", dialogue_id="inspect_ch5_raven_pole_patch"),
            # 5.8.9 Halden memulai pertempuran; Maelis menunggu keputusan pemain sejak menang.
            flagged("npc", "Halden", (2.0, 0.9), "ch5_s8_07_done", "ch5_completed", npc_id="npc_frostgate_captain", facing="down",
                    dialogue_ids=["ch5_s8_09_south_stands", "field_ch5_raven_halden"]),
            flagged("npc", "MaelisWaits", (6.3, 0.9), "ch5_s8_war_won", "ch5_completed", npc_id="char_ch5_maelis", facing="down",
                    dialogue_ids=["ch5_s8_09c_two_roads"]),
            flagged("npc", "DraceTown", (-10.4, 5.2), "ch5_s8_war_won", "ch5_completed", npc_id="boss_ch5_drace", facing="down",
                    dialogue_ids=["field_ch5_raven_drace"]),
            {"kind": "door", "name": "DoorBranch", "position": (0.3, 11.0), "target": MAPS + "chapter4/RavenFortressB3.tscn",
             "spawn": "from_town", "required_flag": "ch5_fort_exit_open"},
            flagged("inspect", "DoorBranchLocked", (0.3, 11.0), until="ch5_fort_exit_open", dialogue_id="inspect_ch5_raven_hatch_locked"),
        ],
    },
}
towns.TOWNS.update(TOWNS)


PILOT_CAMERA = {"tilt_degrees": 19.5, "distance": 9.5, "target_offset": (0.0, 1.5, 0.0), "dof_near_margin": 1.6,
                "dof_near_transition": 2.5, "dof_far_margin": 5.0, "dof_far_transition": 9.0}


def backdrop_of(material, trees, barns, **extra):
    return {"slope": (-19.0, -44.0, 7.0), "width": 170.0, "rows": (-22.0, -26.0, -31.0, -37.0), "spacing": 3.6,
            "sides": (-36.0, -39.5, 34.0, 37.5), "side_depth": (-18.0, 12.0), "road": (-1.0, 6.0), "west_road": True,
            "material": material, "trees": trees, "barns": barns, **extra}


# Gaya kota: latar di luar pagar, hiasan kecil (`clutter`, lihat `ch5_terrain.py`), dan teras tinggi. Kamera dan
# jarak pohonnya sama dengan Amberfield.
LOOKS = {
    "gate": {
        "backdrop": backdrop_of("mat_grass_dark", ["Tree", "Pine"], [("HouseSlate", -29.0, -23.8, 10), ("Warehouse", 10.0, -24.2, -6), ("House", 31.0, -23.6, 8)]),
        "clutter": {"gap": [("Crate", 0.9), ("Barrel", 0.9), ("Sack", 1.0), ("LogPile", 0.8), ("Bush", 0.8)],
                    "fringe": [("Crate", 0.9), ("Barrel", 0.9), ("Sack", 1.0)], "verge": [("Bush", 0.55), ("Sack", 0.9), ("Stump", 0.7)]}},
    "willowmere": {
        "backdrop": backdrop_of("mat_grass_dark", ["Tree"], [("House", -30.0, -23.8, 12), ("HouseSlate", 8.0, -24.0, -8)]),
        "clutter": {"gap": [("Barrel", 0.9), ("Bush", 0.9), ("Stump", 0.9), ("Crate", 0.8), ("LogPile", 0.8)],
                    "fringe": [("Barrel", 0.8), ("Crate", 0.8)], "verge": [("Bush", 0.6), ("Stump", 0.7)]}},
    "dustmarch": {
        "backdrop": backdrop_of("mat_sand", ["Rock"], [("House", -31.0, -23.8, 14), ("HouseSlate", -8.0, -24.0, -10), ("House", 12.0, -24.4, 6), ("HouseSlate", 33.0, -23.8, 8)]),
        "clutter": {"gap": [("Sack", 1.0), ("Barrel", 0.9), ("Crate", 0.9), ("Rock", 0.6)],
                    "fringe": [("Sack", 1.0), ("Barrel", 0.8), ("Rock", 0.6)], "verge": [("Rock", 0.4), ("Sack", 0.9)]}},
    "cinderhold": {
        "backdrop": backdrop_of("mat_rock", ["Rock"], [("HouseSlate", -30.0, -23.8, 10), ("Forge", -7.0, -24.6, -6), ("HouseSlate", 13.0, -24.0, 8), ("Forge", 34.0, -24.0, 0)]),
        "clutter": {"gap": [("OrePile", 0.8), ("Barrel", 0.9), ("Crate", 0.9), ("Rock", 0.7), ("LogPile", 0.8)],
                    "fringe": [("OrePile", 0.8), ("Barrel", 0.8), ("Rock", 0.6)], "verge": [("Rock", 0.45), ("OrePile", 0.6)]},
        "terraces": {"spans": [(None, None, 1.2)], "wall": "mat_stone_brick", "rail": "Balustrade"}},
    "deepanvil": {
        "backdrop": backdrop_of("mat_cave", ["CaveRock"], [("HouseSlate", -20.0, -24.6, 8), ("HouseSlate", 11.0, -24.6, -8)], spacing=5.4, rows=(-24.0, -31.0)),
        "clutter": {"gap": [("OrePile", 0.8), ("Barrel", 0.9), ("Crate", 0.9), ("Crystal", 0.5)],
                    "fringe": [("OrePile", 0.8), ("Barrel", 0.8), ("Rock", 0.6)], "verge": [("Rock", 0.45), ("Crystal", 0.35)]},
        "terraces": {"spans": [(None, -8.6, 1.2), (11.0, None, 1.2)], "street_stairs": [-8.6], "wall": "mat_stone_brick", "rail": "Balustrade"}},
    "palmreach": {
        "backdrop": backdrop_of("mat_sand", ["Palm"], [("House", -30.0, -23.8, 12), ("Warehouse", -8.0, -24.2, -8), ("House", 14.0, -24.0, 6), ("HouseSlate", 34.0, -23.6, 8)], spacing=4.4),
        "clutter": {"gap": [("Barrel", 0.9), ("Crate", 0.9), ("Sack", 1.0), ("Coral", 0.7)],
                    "fringe": [("Barrel", 0.8), ("Crate", 0.8)], "verge": [("Coral", 0.5), ("Sack", 0.9)]},
        "terraces": {"spans": [(10.8, None, 1.2)], "street_stairs": [10.8], "wall": "mat_stone_brick", "rail": "FenceLow"}},
    "ravenholt": {
        "backdrop": backdrop_of("mat_grass_dark", ["Pine"], [("HouseSlate", -31.0, -23.8, 8), ("House", -20.0, -24.0, -6), ("HouseSlate", -7.0, -23.8, 4), ("House", 6.0, -24.2, -8), ("HouseSlate", 18.0, -23.8, 8), ("House", 32.0, -24.0, 6)]),
        "clutter": {"gap": [("Crate", 0.9), ("Barrel", 0.9), ("Sack", 1.0), ("LogPile", 0.8)],
                    "fringe": [("Crate", 0.8), ("Barrel", 0.8), ("Sack", 1.0)], "verge": [("Bush", 0.55), ("Sack", 0.9)]},
        "terraces": {"spans": [(None, None, 1.2)], "wall": "mat_cobble", "steps": "mat_stone_brick", "rail": "Balustrade"}},
}
for _town, _look in LOOKS.items():
    TOWNS[_town].update(camera=PILOT_CAMERA, south_tree_distance=14.5, near_clearance=3.0, **_look)
    TOWNS[_town]["decor"] += terrain.clutter(_town, TOWNS[_town])


def spawns(town="gate"):
    """Titik kembali kota itu beserta tinggi terasnya, sama dengan `spawns` di maps.json."""
    data = TOWNS[town]
    return {name: [x, terrain.level(data, x, z), z] for name, (x, _y, z) in towns.spawns_for(town).items()}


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
    # Ikan mati mengapung miring: gambar tampak sampingnya rebah di permukaan air.
    skin = s.sub("StandardMaterial3D", "FishSkin", transparency=2, alpha_scissor_threshold=0.5, cull_mode=2, roughness=0.45,
                 albedo_texture=s.res("Texture2D", "res://assets/textures/tex_dead_fish.png"), texture_filter=0)
    fish = s.sub("PlaneMesh", "FishMesh", material=skin, size="Vector2(0.84, 0.42)")
    for n in range(26):
        x, z = rng.uniform(-28, 27), rng.uniform(18.5, 23.5)
        if n >= 20:
            pond = areas[1 + n % (len(areas) - 1)]
            x, z = pond[0] + rng.choice((-1, 1)) * (pond[2] / 2 - 0.4), pond[1] + rng.uniform(-1.0, 1.0)
        if -6 < x < -2 and z < 19.5:
            x += 5
        size = round(rng.uniform(0.8, 1.15), 2)
        s.node(f'[node name="Fish{n + 1}" type="MeshInstance3D" parent="Story/Murk"]',
               transform=xf(round(x, 2), -0.37, round(z, 2), rng.randrange(360), size), cast_shadow=0, mesh=fish)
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


def ditch(s, data, filled_flag):
    """Parit cekung selebar kota yang hanya bisa diseberangi lewat jembatannya; airnya mengalir sejak `filled_flag`."""
    z, width = data["ditch"]
    west, east = -58.0, 58.0
    # Kotak tanah bawaan diganti dua kotak yang menyisakan alur paritnya.
    first = next(n for n, node in enumerate(s.nodes) if node.startswith('[node name="Land1" type="MeshInstance3D" parent="Ground"]'))
    del s.nodes[first]
    north, south = 4 - 45.0, 4 + 45.0
    towns.land(s, "DitchNorth", -1, (north + z - width / 2) / 2, 120, z - width / 2 - north, material=data["land"])
    towns.land(s, "DitchSouth", -1, (south + z + width / 2) / 2, 120, south - z - width / 2, material=data["land"])
    s.node('[node name="Ditch" type="Node3D" parent="Ground"]', transform=xf(0, 0, z))
    length = 4.0
    bed = s.res("ArrayMesh", f"res://assets/meshes/detail/canal_{length * 1000:.0f}_600_{width * 1000:.0f}.res")
    for n in range(round((east - west) / length)):
        s.node(f'[node name="Bed{n + 1}" type="MeshInstance3D" parent="Ground/Ditch"]',
               transform=xf(west + (n + 0.5) * length, 0, 0, 180 * (n % 2)), mesh=bed)
    visibility(s, "DitchWater", required=filled_flag)
    mesh = s.sub("PlaneMesh", "DitchMesh", material=s.res("Material", "res://assets/textures/mat_water.tres"), size=f"Vector2({east - west}, {width - 0.3})")
    s.node('[node name="Water" type="MeshInstance3D" parent="Story/DitchWater"]', transform=xf(0, -0.24, z), cast_shadow=0, mesh=mesh,
           **{"instance_shader_parameters/half_size": f"Vector2({(east - west) / 2}, {width / 2 - 0.15})", "instance_shader_parameters/shore_sides": "Vector4(1, 1, 0, 0)"})
    # Tabrakan di antara jembatan; di mulut jembatan pagarnya sendiri yang menahan.
    edges = [west, *[x + side * BRIDGE_WIDTH / 2 for x in towns.CONNECTORS for side in (-1, 1)], east]
    for n, (left, right) in enumerate(zip(edges[::2], edges[1::2]), start=1):
        shape = s.sub("BoxShape3D", f"DitchShape{n}", size=f"Vector3({right - left}, 3, {width - 0.1})")
        s.node(f'[node name="Ditch{n}" type="CollisionShape3D" parent="Walls"]', transform=xf((left + right) / 2, 1.5, z), shape=shape)
    # Tanah jalan tegak berhenti di mulut jembatan supaya papannya terlihat.
    top, bottom = towns.NORTH_STREET_Z, towns.SOUTH_STREET_Z
    for n, x in enumerate(towns.CONNECTORS, start=1):
        del s.nodes[next(i for i, node in enumerate(s.nodes) if node.startswith(f'[node name="Connector{n}" '))]
        for name, z0, z1 in ((f"Connector{n}North", top, z - width / 2), (f"Connector{n}", z + width / 2, bottom)):
            patch(s, f"{name}Street", data["street"], x, round((z0 + z1) / 2, 3), 2.0, round(z1 - z0, 3), 0.018)
        prop(s, f"DitchBridge{n}", P + "DitchBridge.tscn", x, z)


BRIDGE_WIDTH = 2.3


def write_ditch_bridge():
    """Jembatan kayu pendek berpagar di atas parit; geladaknya rata dengan jalan."""
    s = Scene()
    s.node('[node name="DitchBridge" type="StaticBody3D"]')
    wood, planks = (s.res("Material", f"res://assets/textures/mat_{name}.tres") for name in ("wood", "planks"))
    part(s, "Deck", "BoxMesh", planks, (0, -0.012, 0), size=f"Vector3({BRIDGE_WIDTH}, 0.09, 2.3)")
    for side, x in (("L", -BRIDGE_WIDTH / 2 + 0.06), ("R", BRIDGE_WIDTH / 2 - 0.06)):
        part(s, f"Girder{side}", "BoxMesh", wood, (x, -0.13, 0), size="Vector3(0.16, 0.16, 2.2)")
        for n, z in enumerate((-1.0, 0.0, 1.0), start=1):
            part(s, f"Post{side}{n}", "BoxMesh", wood, (x, 0.24, z), size="Vector3(0.12, 0.56, 0.12)")
        part(s, f"Rail{side}", "BoxMesh", wood, (x, 0.46, 0), size="Vector3(0.08, 0.08, 2.2)")
        shape = s.sub("BoxShape3D", f"RailShape{side}", size="Vector3(0.16, 3, 2.2)")
        s.node(f'[node name="RailBody{side}" type="CollisionShape3D" parent="."]', transform=xf(x, 1.5, 0), shape=shape)
    write_prop("DitchBridge", s)


def build_town(town):
    s = towns.build_town(town)
    s.res_names = set()
    data = TOWNS[town]
    if "camera" in data:
        # Hanya nilai yang berbeda dari bawaan `FieldCameraRig`.
        s.node('[node name="CameraRig" parent="."]',
               **{key: f"Vector3{value}" if isinstance(value, tuple) else value for key, value in data["camera"].items()})
    if "near_clearance" in data:
        s.node('[node name="OcclusionFader" parent="."]', near_clearance=data["near_clearance"])
    if "south_tree_distance" in data and not data.get("harbor"):
        south = next(n for n, node in enumerate(s.nodes) if node.startswith('[node name="South" type="Node3D" parent="Boundary"]'))
        s.nodes[south] = re.sub(r"tree_distance = [\d.]+", f"tree_distance = {data['south_tree_distance']}", s.nodes[south])
    if "backdrop" in data:
        terrain.backdrop(s, data)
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
        s.nodes.append('[editable path="Props/Mill"]')
    if "ditch" in data:
        ditch(s, data, "ch5_s2_mill_fixed")
    if town == "dustmarch":
        # Enam Batu Jalan mengelilingi Nahla; menyala sejak lambang Raiden mendekat.
        visibility(s, "StoneLight", required="ch5_s4_stones_lit")
        for n, (x, z) in enumerate(data["stones"], start=1):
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
        for n, (x, z) in enumerate(((-25.9, -3.7), (-10.0, -3.7), (17.4, -3.7), (-15.4, 15.4), (9.0, 10.2), (20.0, 10.4)), start=1):
            prop(s, f"DeepLamp{n}", P + "Lamp.tscn", x, z)
        for n, (x, z) in enumerate(((-28.0, 8.4), (26.4, 15.8), (-14.0, 16.8), (7.4, 17.0)), start=1):
            s.node(f'[node name="CrystalGlow{n}" type="OmniLight3D" parent="Props"]', transform=xf(x, 1.2, z),
                   light_color="Color(0.46, 0.72, 1, 1)", light_energy=1.6, omni_range=6.0)
        # Dinding gua jauh di belakang kota.
        for n, x in enumerate((-30.0, -21.0, -12.0, -3.0, 6.0, 15.0, 24.0, 32.0), start=1):
            prop(s, f"CaveWall{n}", P + "CaveCliff.tscn", x, -17.6, n * 40, 1.5)
    if town == "palmreach":
        # Kuali Jossa di atas api, dan lampu mercusuar yang menyala setelah 5.7.3.
        prop(s, "KitchenFire", P + "Campfire.tscn", -6.0, 5.0)
        prop(s, "KitchenPot", P + "CookPot.tscn", -6.0, 5.0)
        visibility(s, "LighthouseLamp", required="ch5_s7_03_done")
        prop(s, "Beam", P + "LighthouseGlow.tscn", 23.0, -9.2, parent="Story/LighthouseLamp")
    if town == "ravenholt":
        # Malam pendudukan sampai pertempuran terakhir dimenangkan, lalu fajar.
        s.node('[node name="Dawn" type="Node" parent="." node_paths=PackedStringArray("sun", "world_environment")]',
               script=s.res("Script", "res://scripts/world/LightTransition.gd"), trigger_flag='"ch5_s8_war_won"', sun='NodePath("../Sun")',
               world_environment='NodePath("../WorldEnvironment")', duration_seconds=4.0, sun_color="Color(1, 0.84, 0.66, 1)", sun_energy=1.4,
               background_color="Color(0.9, 0.72, 0.6, 1)", ambient_color="Color(0.74, 0.7, 0.76, 1)", ambient_energy=0.46,
               fog_color="Color(0.94, 0.8, 0.7, 1)", fog_density=0.007)
        # Hanya untuk tokoh: wajahnya tetap terbaca di malam hari.
        for n, x in enumerate((21.0, 7.0, -7.0, -21.0), start=1):
            s.node(f'[node name="ActorFill{n}" type="OmniLight3D" parent="."]', transform=xf(x, 4.5, 7.5), light_color="Color(0.76, 0.82, 1, 1)",
                   light_energy=0.7, omni_range=17.0, light_cull_mask=2)
        for n, (x, z) in enumerate(((-26.2, -3.7), (-8.8, -3.7), (17.0, -3.7), (-15.4, 11.0), (9.6, 11.0), (20.4, 11.0)), start=1):
            prop(s, f"CurfewLamp{n}", P + "Lamp.tscn", x, z)
        for name, after, until in (("FlagBlack", "", "ch5_s8_07_done"), ("FlagPatchwork", "ch5_s8_08_done", "")):
            visibility(s, f"Show{name}", required=after, blocked=until)
            prop(s, "Cloth", P + name + ".tscn", 4.2, -0.7, parent=f"Story/Show{name}")
        for n, (x, z) in enumerate(RAVENS, start=1):
            visibility(s, f"Bird{n}", blocked=f"ch5_s8_05_raven_{n}")
            prop(s, "Raven", P + "CagedRaven.tscn", x, z - 0.9, parent=f"Story/Bird{n}")
        # Tali keranjang dari jendela loteng ke tanah.
        rope, wicker = solid(s, "AtticRope", "0.74, 0.64, 0.46, 1"), solid(s, "Wicker", "0.58, 0.42, 0.25, 1")
        for n, (x, z) in enumerate(BASKETS, start=1):
            part(s, f"AtticRope{n}", "BoxMesh", rope, (x, 1.7, z - 0.75), parent="Props", size="Vector3(0.04, 2.9, 0.04)")
            part(s, f"AtticBasket{n}", "CylinderMesh", wicker, (x, 0.2, z - 0.75), parent="Props", top_radius=0.26, bottom_radius=0.2, height=0.3, radial_segments=12)
    if town == "willowmere":
        for n, (x, z, w, d) in enumerate(data["ponds"], start=1):
            # Geladaknya menyisakan air di kiri dan kanan, dan bersambung ke jalan di depan pintu.
            stilts(s, n, x, z + (0.5 if n == 1 else 0.35), w - (2.8 if n == 1 else 2.2), d - 0.5)
        sick_lake(s, [(-1.0, 22.5 + 25.0, 66.0, 58.6)] + [(x, z, w - 0.1, d - 0.1) for x, z, w, d in data["ponds"]])
    terrain.add_terraces(s, data)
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
    prop(s, "Papers", P + "ManifestPapers.tscn", -0.4, -2.55)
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
    prop(s, "Papers", P + "ManifestPapers.tscn", 2.7, -1.85)
    prop(s, "RuneStand", P + "RuneStand.tscn", -3.8, -2.3)
    prop(s, "Anvil", P + "Anvil.tscn", -3.6, 0.6)
    towns.story_nodes(s, [
        flagged("npc", "Dagna", (-1.5, -1.3), until="ch5_s5_09_done", npc_id="char_ch5_dagna", facing="down",
                dialogue_ids=["ch5_s5_06_last_order", "field_ch5_dagna_wait"]),
        actor("BrokkHall", "npc_ch5_cinder_brokk", "ch5_s5_02_hammer_pact", (1.7, 0.4), "brokk", (-1.2, 2.2)),
        {"kind": "trigger", "name": "PactTrigger", "dialogue_id": "ch5_s5_02_hammer_pact", "position": (0.0, -20.0)},
        {"kind": "inspect", "name": "PactInspect", "dialogue_id": "inspect_ch5_cinder_pact", "position": (0.0, -1.6)}], ".", ".")
    return f"{MAPS}chapter4/interiors/CinderholdHall.tscn", s


def pitched(x, y, z, pitch):
    """Transform yang diputar `pitch` derajat pada sumbu X (tepi yang jauh dari kamera turun bila negatif)."""
    c, k = math.cos(math.radians(pitch)), math.sin(math.radians(pitch))
    return f"Transform3D(1, 0, 0, 0, {c:.4f}, {-k:.4f}, 0, {k:.4f}, {c:.4f}, {x:.3f}, {y:.3f}, {z:.3f})"


# Tinggi pelataran di atas kota, dan letak `WatchTower` di Cinderhold: sudut timur laut, menempel tembok utara.
TOWER_HEIGHT = 7.0
TOWER_SPOT = (23.0, -9.6)


def town_view(s, town, spot, height, west):
    """Salinan kota sebenarnya di node `View`, digeser supaya `spot` tepat di bawah titik nol peta ini.

    Isinya tanah, jalan, tembok, dan bangunan dari `build_town()`, jadi selalu sama dengan kotanya. Benda di sebelah
    barat `west`, yang tidak pernah masuk layar, dilewati."""
    source = build_town(town)
    s.node('[node name="View" type="Node3D" parent="."]', transform=xf(-spot[0], -height - terrain.level(TOWNS[town], *spot), -spot[1]))
    used = []
    for node in source.nodes:
        header = node.split("\n")[0]
        name, parent = re.search(r'name="([^"]+)"', header)[1], re.search(r'parent="([^"]+)"', header)
        parent = parent[1] if parent else ""
        if parent == "." and name in ("Ground", "Props", "Boundary"):
            used.append(node.replace('parent="."', 'parent="View"', 1))
        elif parent.split("/")[0] in ("Ground", "Props", "Boundary"):
            place = re.search(r"transform = Transform3D\(([^)]*)\)", node)
            x = float(place[1].split(",")[9]) if place else 0.0
            if name.startswith("Ladder") or "props/WatchTower.tscn" in header or 'ExtResource("watchtower")' in header:
                continue
            if parent == "Props" and x < west:
                continue
            used.append(node.replace(f'parent="{parent}"', f'parent="View/{parent}"', 1))
    body = "\n".join(used)
    subs = {re.search(r'id="([^"]+)"', sub)[1]: sub for sub in source.subs}
    wanted = [key for key in subs if f'SubResource("{key}")' in body]
    body += "\n".join(subs[key] for key in wanted)
    for path, key in source.ext_ids.items():
        if f'ExtResource("{key}")' in body and path not in s.ext_ids:
            s.ext_ids[path] = key
            s.ext.append(next(line for line in source.ext if f'path="{path}"' in line))
    s.subs += [subs[key] for key in wanted]
    s.nodes += used


def build_tower():
    """Pelataran atas menara jaga, terbuka: Sigrun membidik kakaknya di kota dari celah pagar barat (5.5.5, bisa terlewat).

    Bentuknya mengikuti `WatchTower.tscn`: tiang dan papan kayu dengan atap merah. Atapnya hanya tampak di sisi belakang.
    Di utara ada tembok kota dan lereng gunung; kotanya sendiri di barat dan selatan."""
    s = Scene()
    town = TOWNS["cinderhold"]
    s.node(f'[node name="CinderholdTower" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id='"southern_cinderhold_tower"')
    s.node('[node name="Player" parent="."]', transform=xf(0, 0, 1.9), facing=4)
    # Tajam sampai ke kota di bawah, supaya terbaca sebagai pemandangan dari ketinggian.
    s.node('[node name="CameraRig" parent="."]', distance=12.0, dof_far_margin=16.0, dof_far_transition=22.0)
    s.node('[node name="WorldEnvironment" type="WorldEnvironment" parent="."]',
           script=s.res("Script", "res://scripts/world/HD2DWorldEnvironment.gd"), background_color=town["background"],
           ambient_color=town["ambient"], ambient_energy=0.5, fog_color=town["fog"], fog_density=0.014, glow_intensity=0.6)
    s.node('[node name="Sun" type="DirectionalLight3D" parent="."]',
           transform="Transform3D(0.6428, 0.5693, -0.5126, 0, 0.6691, 0.7431, 0.766, -0.4777, 0.4301, 0, 12, 0)",
           light_color=town["sun"][0], light_energy=town["sun"][1], shadow_enabled="true", shadow_blur=1.5,
           directional_shadow_mode=2, directional_shadow_max_distance=60.0)
    for name in ("Deck", "Props"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    town_view(s, "cinderhold", TOWER_SPOT, TOWER_HEIGHT, -8.0)

    planks, wood, roof = (s.res("Material", f"res://assets/textures/mat_{m}.tres") for m in ("planks", "wood", "roof_red"))

    def box(name, material, position, size):
        part(s, name, "BoxMesh", material, position, parent="Deck", size="Vector3({}, {}, {})".format(*size))

    box("Floor", planks, (0, -0.1, 0), (8.6, 0.2, 5.8))
    box("Rim", wood, (0, -0.36, 0), (8.4, 0.3, 5.6))
    # Pagar papan setinggi dada; celah bidik Sigrun lebih rendah.
    for name, x, z, w, d, h in (("RailBack", 0, -2.82, 8.24, 0.1, 0.86), ("RailRight", 4.24, 0, 0.1, 5.36, 0.86),
                                ("RailLeftBack", -4.24, -2.04, 0.1, 1.28, 0.86), ("RailLeftGap", -4.24, -0.6, 0.1, 1.6, 0.4),
                                ("RailLeftFront", -4.24, 1.44, 0.1, 2.48, 0.86)):
        box(name, planks, (x, h / 2, z), (w, h, d))
        box(f"{name}Cap", wood, (x, h + 0.04, z), (max(w, 0.2), 0.08, max(d, 0.2)))
    # Sisi kamera hanya balok rendah, dengan celah tangga turun di tengah.
    for name, x in (("SillLeft", -2.5), ("SillRight", 2.5)):
        box(name, wood, (x, 0.12, 2.8), (3.2, 0.24, 0.16))
    for n, (x, z) in enumerate(((-4.24, -2.82), (4.24, -2.82), (-4.24, 2.8), (4.24, 2.8)), start=1):
        box(f"Post{n}", wood, (x, 1.38, z), (0.24, 2.76, 0.24))
    box("BeamBack", wood, (0, 2.87, -2.82), (8.9, 0.22, 0.26))
    for name, x in (("BeamLeft", -4.24), ("BeamRight", 4.24)):
        box(name, wood, (x, 2.87, 0.13), (0.26, 0.22, 5.58))
    eave = s.sub("BoxMesh", "EaveMesh", material=roof, size="Vector3(9.9, 0.1, 1.5)")
    s.node('[node name="Eave" type="MeshInstance3D" parent="Deck"]', transform=pitched(0, 3.1, -3.1, -32), mesh=eave)
    # Tangga: dua tiang yang menyembul di celah dan berdiri di tanah, dengan anak tangga sampai ke bawah.
    for name, x in (("LadderLeft", -0.62), ("LadderRight", 0.62)):
        box(name, wood, (x, (0.7 - TOWER_HEIGHT) / 2, 3.06), (0.12, TOWER_HEIGHT + 0.7, 0.12))
    for n in range(int((TOWER_HEIGHT - 0.3) / 0.32)):
        box(f"Rung{n + 1}", wood, (0, -0.12 - n * 0.32, 3.06), (1.12, 0.09, 0.09))
    # Kaki menara sampai ke tanah, dengan balok pengikat di tengahnya.
    for n, (x, z) in enumerate(((-3.9, -2.5), (3.9, -2.5), (-3.9, 2.5), (3.9, 2.5)), start=1):
        box(f"Leg{n}", wood, (x, -0.51 - (TOWER_HEIGHT - 0.51) / 2, z), (0.36, TOWER_HEIGHT - 0.51, 0.36))
        box(f"Foot{n}", s.res("Material", "res://assets/textures/mat_stone_brick.tres"), (x, 0.15 - TOWER_HEIGHT, z), (0.8, 0.3, 0.8))
    for n, y in enumerate((-2.4, -4.8), start=1):
        for name, z in (("Front", 2.5), ("Back", -2.5)):
            box(f"Tie{name}{n}", wood, (0, y, z), (7.44, 0.22, 0.2))
        for name, x in (("Left", -3.9), ("Right", 3.9)):
            box(f"Tie{name}{n}", wood, (x, y, 0), (0.2, 0.22, 4.64))

    # Lantai di balik dan di bawah tepi tetap rata supaya pemain tidak jatuh sebelum pindah peta.
    s.node('[node name="Bounds" type="StaticBody3D" parent="."]')
    for n, (position, size) in enumerate((((0, -0.5, 0), (11, 1, 10)), ((-4.69, 2, 0), (1, 4, 8)), ((4.69, 2, 0), (1, 4, 8)), ((0, 2, -3.27), (9, 4, 1)),
                                          ((-2.7, 2, 3.22), (3.8, 4, 1)), ((2.7, 2, 3.22), (3.8, 4, 1)), ((0, 2, 4.1), (1.6, 4, 1))), start=1):
        s.node(f'[node name="Shape{n}" type="CollisionShape3D" parent="Bounds"]', transform=xf(*position),
               shape=s.sub("BoxShape3D", f"Bound{n}", size="Vector3({}, {}, {})".format(*size)))

    # Lereng gunung di luar tembok utara dan timur kota.
    slope = [(-34.0 + n * 4.6, -22.0 - n % 3) for n in range(13)] + [(21.0 + n % 2, -16.0 + n * 5.0) for n in range(4)]
    for n, (x, z) in enumerate(slope):
        prop(s, f"Slope{n + 1}", P + "Cliff.tscn", x + TOWER_SPOT[0], z + TOWER_SPOT[1], n * 47, 1.5, parent="View")
    for n in range(14):
        prop(s, f"SlopeTop{n + 1}", P + "Cliff.tscn", -36.0 + n * 4.8 + TOWER_SPOT[0], -27.5 - n % 2 + TOWER_SPOT[1], n * 71, 2.4, parent="View")

    # Perlengkapan jaga, dan tempat Sigrun bermalam tiga hari.
    prop(s, "Bell", P + "FogBell.tscn", 3.2, -2.2, 0, 0.8)
    prop(s, "Torch", P + "Torch.tscn", -3.85, -2.35)
    prop(s, "Bolts", P + "Crate.tscn", -3.6, 0.8, 0, 0.7)
    prop(s, "Barrel", P + "Barrel.tscn", -0.6, -2.3, 0, 0.9)
    prop(s, "Seat", P + "Stool.tscn", -2.5, -2.1)
    red, cream, shaft, clay = (solid(s, n, c) for n, c in (("BedRed", "0.5, 0.2, 0.17, 1"), ("BedCream", "0.8, 0.72, 0.58, 1"),
                                                           ("BoltShaft", "0.5, 0.33, 0.18, 1"), ("BowlClay", "0.6, 0.36, 0.24, 1")))
    part(s, "Bedroll", "BoxMesh", red, (3.5, 0.06, 0.5), parent="Props", size="Vector3(0.85, 0.12, 1.7)")
    part(s, "Blanket", "BoxMesh", cream, (3.5, 0.09, 0.0), parent="Props", size="Vector3(0.89, 0.12, 0.3)")
    part(s, "Pillow", "BoxMesh", cream, (3.5, 0.17, -0.36), parent="Props", size="Vector3(0.6, 0.12, 0.3)")
    part(s, "Bowl", "CylinderMesh", clay, (2.8, 0.06, 0.1), parent="Props", top_radius=0.15, bottom_radius=0.08, height=0.12, radial_segments=12)
    head = solid(s, "BoltHead", "0.7, 0.72, 0.76, 1", 0.4)
    for n in range(3):
        part(s, f"Bolt{n + 1}", "BoxMesh", shaft, (-3.6, 0.61, 0.68 + n * 0.12), parent="Props", size="Vector3(0.46, 0.03, 0.03)")
        part(s, f"BoltHead{n + 1}", "BoxMesh", head, (-3.34, 0.61, 0.68 + n * 0.12), parent="Props", size="Vector3(0.08, 0.05, 0.05)")

    s.node(f'[node name="LootChest" parent="." instance={s.res("PackedScene", "res://scenes/world/RandomLootChest.tscn")}]',
           transform=xf(1.0, 0, -2.2), chest_id='"southern_cinderhold_tower"', loot_table_id='"southern_cinderhold_tower"')
    s.node('[node name="ExitDoor" type="Area3D" parent="."]', transform=xf(0, 0, 3.2), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/MapExit.gd"), target_scene_path=f'"{MAPS}chapter4/Cinderhold.tscn"', spawn_id='"from_tower"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="ExitDoor"]', transform=xf(0, 1, 0),
           shape=s.sub("BoxShape3D", "ExitShape", size="Vector3(1.4, 2, 0.5)"))
    dialogue = "ch5_s5_05_sigrun_shot"
    towns.story_nodes(s, [
        flagged("recruit", "Sigrun", (-3.2, -0.6), until="ch5_sub_sigrun_locked", npc_id="char_ch5_sigrun", facing="left", dialogue_ids=[dialogue]),
        actor("BrokkTower", "npc_ch5_cinder_brokk", dialogue, (-0.9, -0.6), "brokk", (0.9, 3.2), facing="left", leaves=False),
        {"kind": "trigger", "name": "ShotTrigger", "dialogue_id": dialogue, "position": (0.0, -20.0)}], ".", ".")
    return f"{MAPS}chapter4/interiors/CinderholdTower.tscn", s


def town_lift(s):
    """Lift rantai di ujung timur jalan utama Deepanvil, satu-satunya jalan ke mulut gunung (`DeepanvilLift.tscn`)."""
    x, z, scale = 25.6, -1.6, 1.5
    s.node('[node name="Ride" type="Node3D" parent="."]')
    prop(s, "Lift", P + "ChainLift.tscn", x, z, 0, scale, parent="Ride", y=0.02 - 0.18 * scale)
    s.node('[node name="ActorFill" type="OmniLight3D" parent="Ride/Lift"]', transform=xf(0, 1.3, 1.4), light_color="Color(1, 0.86, 0.66, 1)",
           light_energy=0.9, light_cull_mask=2, omni_range=2.6)
    shared = {"transform": xf(x, 0, z), "script": s.res("Script", "res://scripts/world/LiftRideCutscene.gd"), "lift": 'NodePath("../Lift")',
              "player": 'NodePath("../../Player")', "camera_rig": 'NodePath("../../CameraRig")'}
    s.node('[node name="Board" type="Node3D" parent="Ride" node_paths=PackedStringArray("lift", "player", "camera_rig")]', **shared,
           cutscene_id='"deepanvil_lift_board"', dialogue_id='"field_ch5_deep_lift_up"', door_offset="Vector3(0, 0, 1.9)", player_spot="Vector3(0, 0, 0.4)")
    chains = ", ".join(f'NodePath("../Lift/Chain{n}")' for n in range(1, 5))
    s.node('[node name="Ascend" type="Node3D" parent="Ride" node_paths=PackedStringArray("lift", "player", "camera_rig", "chains")]', **shared,
           cutscene_id='"deepanvil_lift_ascend"', act=1, chains=f"[{chains}]", chain_top=14.0, depth=-6.0, descend_seconds=4.0,
           sound_id='"sfx_chain_lift"', dust_scene=s.res("PackedScene", P + "StepDust.tscn"))


def steam_escape(s):
    """Pipa uap di dinding belakang, dan pelarian Morgrund di akhir 5.6.6: katupnya dibuka, lalu ia lari ke pintu."""
    iron, brass = solid(s, "PipeIron", "0.3, 0.29, 0.33, 1", 0.45), solid(s, "PipeBrass", "0.72, 0.5, 0.24, 1", 0.4)
    pipe_y, pipe_z = 0.98, -2.78
    # `xf()` hanya memutar di sumbu Y, sedangkan pipanya berbaring.
    lying = f"Transform3D(0, -1, 0, 1, 0, 0, 0, 0, 1, 0, {pipe_y}, {pipe_z})"
    s.node('[node name="SteamPipe" type="MeshInstance3D" parent="."]', transform=lying,
           mesh=s.sub("CylinderMesh", "SteamPipeMesh", material=iron, top_radius=0.07, bottom_radius=0.07, height=8.6, radial_segments=10))
    for n, x in enumerate((-2.4, -0.75, 0.75, 2.4), start=1):
        s.node(f'[node name="PipeJoint{n}" type="MeshInstance3D" parent="."]', transform=lying.replace(f"1, 0, {pipe_y}", f"1, {x}, {pipe_y}"),
               mesh=s.sub("CylinderMesh", "PipeJointMesh", material=brass, top_radius=0.1, bottom_radius=0.1, height=0.16, radial_segments=10))
    part(s, "ValveStem", "BoxMesh", iron, (0.75, 0.76, pipe_z), size="Vector3(0.09, 0.4, 0.09)")
    s.node('[node name="Valve" type="Node3D" parent="."]', transform=xf(0.75, 0.6, -2.66))
    s.node('[node name="Rim" type="MeshInstance3D" parent="Valve"]', transform="Transform3D(1, 0, 0, 0, 0, -1, 0, 1, 0, 0, 0, 0)",
           mesh=s.sub("TorusMesh", "ValveRim", material=brass, inner_radius=0.12, outer_radius=0.17, rings=14, ring_segments=6))
    for name, size in (("SpokeA", "Vector3(0.28, 0.035, 0.03)"), ("SpokeB", "Vector3(0.035, 0.28, 0.034)")):
        part(s, name, "BoxMesh", brass, (0, 0, 0), parent="Valve", size=size)
    jet, cloud = s.res("PackedScene", P + "SteamJet.tscn"), s.res("PackedScene", P + "SteamCloud.tscn")
    s.node('[node name="Steam" type="Node3D" parent="."]')
    names = []
    for n, x in enumerate((-2.4, -0.75, 0.75, 2.4), start=1):
        names.append(f"Jet{n}")
        s.node(f'[node name="Jet{n}" parent="Steam" instance={jet}]', transform=xf(x, pipe_y, pipe_z + 0.12))
    names.append("Cloud")
    s.node(f'[node name="Cloud" parent="Steam" instance={cloud}]', transform=xf(0, 0.5, -0.6))
    s.node('[node name="EscapeRoute" type="Node3D" parent="."]')
    # Di antara meja dan Ulfa serta Sunniva, lalu di kanan rombongan ke pintu.
    for n, (x, z) in enumerate(((0.95, -1.95), (1.35, -0.7), (1.3, 0.7), (0.95, 2.3), (0.1, 3.2), (0.0, 4.3)), start=1):
        s.node(f'[node name="P{n}" type="Marker3D" parent="EscapeRoute"]', transform=xf(x, 0, z))
    paths = ", ".join(f'NodePath("../Steam/{name}")' for name in names)
    s.node('[node name="SteamEscape" type="Node3D" parent="." node_paths=PackedStringArray("runner", "route", "camera_rig", "valve", "steam")]',
           script=s.res("Script", "res://scripts/world/EscapeCutscene.gd"), cutscene_id='"morgrund_steam_escape"',
           dialogue_id='"ch5_s6_06_weight_of_word"', runner='NodePath("../Morgrund")', route='NodePath("../EscapeRoute")',
           camera_rig='NodePath("../CameraRig")', camera_shift="Vector3(0.3, 0, -1.1)", camera_zoom=0.72,
           dust_scene=s.res("PackedScene", P + "StepDust.tscn"), chaser_id='"char_ch5_hargrim"',
           chaser_stop="Vector3(-0.3, 0, 2.75)", chaser_delay=1.0, valve='NodePath("../Valve")', valve_spot="Vector3(0.72, 0, -2.42)",
           steam=f"[{paths}]")


def build_table_hall():
    """Balai Meja Palu: tujuh kursi mengelilingi meja batu (5.6.2, 5.6.6, dan 5.6.9, semuanya saat masuk)."""
    s = interior_scene("DeepanvilHall", "southern_deepanvil_hall", "from_hall", (-3.9, 0, 1.7), "Deepanvil")
    stone, gold = solid(s, "TableStone", "0.42, 0.4, 0.46, 1"), solid(s, "TableGold", "0.86, 0.66, 0.32, 1", 0.45)
    part(s, "TableTop", "CylinderMesh", stone, (0, 0.42, -0.7), top_radius=0.95, bottom_radius=0.91, height=0.12, radial_segments=14)
    part(s, "TableRim", "CylinderMesh", gold, (0, 0.43, -0.7), top_radius=0.98, bottom_radius=0.98, height=0.04, radial_segments=14)
    part(s, "TableFoot", "CylinderMesh", stone, (0, 0.185, -0.7), top_radius=0.38, bottom_radius=0.53, height=0.37, radial_segments=10)
    s.node('[node name="TableWall" type="StaticBody3D" parent="."]', transform=xf(0, 1, -0.7))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="TableWall"]',
           shape=s.sub("CylinderShape3D", "TableShape", radius=0.98, height=2.0))
    # Tujuh palu tergantung di dinding belakang.
    haft = solid(s, "HammerHaft", "0.4, 0.27, 0.17, 1")
    for n in range(7):
        x = towns_round(-3.0 + n)
        part(s, f"Haft{n + 1}", "BoxMesh", haft, (x, 2.05, -2.86), size="Vector3(0.07, 0.6, 0.05)")
        part(s, f"Head{n + 1}", "BoxMesh", gold if n == 5 else stone, (x, 2.36, -2.84), size="Vector3(0.36, 0.2, 0.12)")
    prop(s, "EmptyChair", P + "Stool.tscn", 2.7, 0.9)
    steam_escape(s)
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


def build_harbor_hall():
    """Balai Syahbandar Palmreach: meja peta teluk, empat wakil wilayah (5.7.4 dan 5.7.9)."""
    s = interior_scene("PalmreachHall", "southern_palmreach_hall", "from_hall", (-3.9, 0, 1.7), "Palmreach")
    wood, sea = solid(s, "TableWood", "0.44, 0.3, 0.2, 1"), solid(s, "TableSea", "0.34, 0.56, 0.68, 1", 0.6)
    part(s, "TableTop", "BoxMesh", wood, (0, 0.43, -0.8), size="Vector3(2.0, 0.1, 1.0)")
    part(s, "TableMap", "BoxMesh", sea, (0, 0.49, -0.8), size="Vector3(1.7, 0.03, 0.78)")
    part(s, "TableBase", "BoxMesh", wood, (0, 0.195, -0.8), size="Vector3(1.46, 0.39, 0.62)")
    black = solid(s, "MapShip", "0.12, 0.12, 0.15, 1")
    for n, (x, z) in enumerate(((-0.62, -1.0), (-0.35, -0.92), (-0.08, -1.0), (0.19, -0.92), (0.46, -1.0), (0.69, -0.92)), start=1):
        part(s, f"MapShip{n}", "BoxMesh", black, (x, 0.535, z), size="Vector3(0.13, 0.06, 0.06)")
    s.node('[node name="TableWall" type="StaticBody3D" parent="."]', transform=xf(0, 1, -0.8))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="TableWall"]', shape=s.sub("BoxShape3D", "TableShape", size="Vector3(2.0, 2, 1.0)"))
    towns.story_nodes(s, [
        flagged("npc", name, position, npc_id=npc_id, facing=facing, dialogue_ids=[dialogue])
        for name, npc_id, position, facing, dialogue in (
            ("Halden", "npc_frostgate_captain", (-1.9, -1.5), "right", "field_ch5_palm_halden"),
            ("Isadora", "npc_ch4_margravine_isadora", (-2.0, -0.2), "right", "field_ch5_palm_isadora"),
            ("Faelar", "npc_sylvanveil_elder", (1.9, -1.5), "left", "field_ch5_palm_faelar"),
            ("Ulfa", "npc_ch5_deep_ulfa", (2.0, -0.2), "left", "field_ch5_palm_ulfa"))] + [
        flagged("npc", "Maelis", (0.9, -2.0), until="ch5_s7_04_done", npc_id="npc_ch5_willow_maelis", facing="down",
                dialogue_ids=["ch5_s7_04_four_flags"]),
        flagged("npc", "Lucan", (0.9, -2.0), "ch5_s7_07_done", "ch5_palmreach_cleared", npc_id="npc_ch5_palm_lucan", facing="down",
                dialogue_ids=["ch5_s7_09_liberation_charter"]),
        actor("RafeHall", "char_ch5_rafe", "ch5_s7_09b_one_line", (1.5, 1.5), "rafe", (-1.4, 2.0), facing="left"),
        {"kind": "trigger", "name": "FlagsTrigger", "dialogue_id": "ch5_s7_04_four_flags", "position": (0.0, -20.0)},
        {"kind": "trigger", "name": "CharterTrigger", "dialogue_id": "ch5_s7_09_liberation_charter", "position": (1.0, -20.0)},
        flagged("inspect", "TableInspect", (0.0, 0.7), until="ch5_s7_09_done", dialogue_id="inspect_ch5_palm_table"),
        flagged("inspect", "Charter", (0.0, 0.7), "ch5_s7_09_done", dialogue_id="inspect_ch5_palm_charter")], ".", ".")
    return f"{MAPS}chapter4/interiors/PalmreachHall.tscn", s


def tilted(x, y, z, yaw, pitch):
    """Transform dengan ujung +X menunduk sebesar `pitch` derajat, lalu diputar `yaw`."""
    a, b = math.radians(yaw), math.radians(pitch)
    ca, sa, cb, sb = math.cos(a), math.sin(a), math.cos(b), math.sin(b)
    rows = (ca * cb, ca * sb, sa, -sb, cb, 0.0, -sa * cb, -sa * sb, ca)
    return "Transform3D(" + ", ".join(f"{value:.4f}" for value in (*rows, x, y, z)) + ")"


def build_marshal_office():
    """Kantor Drace di balai kota: buku catatan Vane (5.8.6, saat masuk) dan tangga ke penjara di bawahnya."""
    s = interior_scene("RavenholtHall", "southern_ravenholt_hall", "from_hall", (-3.9, 0, 1.7), "Ravenholt")
    prop(s, "Desk", P + "DocumentDesk.tscn", -0.6, -2.3)
    prop(s, "Papers", P + "ManifestPapers.tscn", -0.6, -2.25)
    prop(s, "Ledgers1", P + "Shelf.tscn", -3.4, -2.8)
    prop(s, "Ledgers2", P + "Shelf.tscn", 1.7, -2.8)
    prop(s, "Armor", P + "ArmorStand.tscn", -3.9, 0.2)
    prop(s, "PrisonHatch", P + "CellarHatch.tscn", 2.9, -1.3, 0, 0.8)
    towns.story_nodes(s, [
        {"kind": "trigger", "name": "NotesTrigger", "dialogue_id": "ch5_s8_06_igniter", "position": (0.0, -20.0)},
        {"kind": "door", "name": "DoorPrison", "position": (2.9, -0.4), "target": MAPS + "chapter4/interiors/RavenholtPrison.tscn"},
        flagged("inspect", "DeskInspect", (-0.6, -1.2), "ch5_s8_06_done", dialogue_id="inspect_ch5_raven_desk")], ".", ".")
    return f"{MAPS}chapter4/interiors/RavenholtHall.tscn", s


def build_prison():
    """Penjara di bawah balai kota: Varek menjaga jeruji, Kakek Gohan di baliknya (5.8.4, saat masuk)."""
    s = interior_scene("RavenholtPrison", "southern_ravenholt_prison", "from_prison", (3.9, 0, 1.7), "interiors/RavenholtHall")
    # Lapisan batu di atas lantai, dinding, dan jendela rumah kayunya: ruang bawah tanah tanpa cahaya luar.
    brick = s.res("Material", "res://assets/textures/mat_stone_brick.tres")
    part(s, "StoneFloor", "BoxMesh", brick, (0, 0.005, 0), size="Vector3(8.9, 0.03, 5.9)")
    part(s, "StoneBack", "BoxMesh", brick, (0, 1.3, -2.9), size="Vector3(8.9, 2.6, 0.24)")
    for side, x in (("L", -4.4), ("R", 4.4)):
        part(s, f"StoneSide{side}", "BoxMesh", brick, (x, 1.3, 0), size="Vector3(0.2, 2.6, 5.9)")
    for n, x in enumerate((-2.0, 2.0), start=1):
        prop(s, f"CellTorch{n}", P + "Torch.tscn", x, -2.55, 0, 0.8)
    iron = solid(s, "CellIron", "0.24, 0.25, 0.3, 1", 0.5)
    for n in range(31):
        x = towns_round(-4.35 + n * 0.29)
        if not -0.75 < x < 0.75:
            part(s, f"Bar{n + 1}", "CylinderMesh", iron, (x, 0.95, -1.25), top_radius=0.035, bottom_radius=0.035, height=1.9, radial_segments=6)
    for n, y in enumerate((0.5, 1.88), start=1):
        for side, x in (("L", -2.6), ("R", 2.6)):
            part(s, f"Rail{side}{n}", "BoxMesh", iron, (x, y, -1.25), size="Vector3(3.6, 0.07, 0.09)")
    for side, x in (("L", -0.78), ("R", 0.78)):
        part(s, f"Post{side}", "BoxMesh", iron, (x, 1.05, -1.25), size="Vector3(0.12, 2.1, 0.12)")
    # Pintu jeruji: tertutup sampai Varek membukanya.
    visibility(s, "CellClosed", blocked="ch5_s8_prison_won", parent=".")
    for n in range(5):
        part(s, f"DoorBar{n + 1}", "CylinderMesh", iron, (towns_round(-0.58 + n * 0.29), 0.95, -1.25), parent="CellClosed", top_radius=0.035, bottom_radius=0.035,
             height=1.9, radial_segments=6)
    # Jeruji di kedua sisi tetap padat; bagian tengahnya terbuka bersama pintunya.
    s.node('[node name="CellWall" type="StaticBody3D" parent="."]', transform=xf(0, 1, -1.25))
    side_shape = s.sub("BoxShape3D", "CellShape", size="Vector3(3.8, 2, 0.3)")
    for side, x in (("L", -2.6), ("R", 2.6)):
        s.node(f'[node name="Side{side}" type="CollisionShape3D" parent="CellWall"]', transform=xf(x, 0, 0), shape=side_shape)
    s.node('[node name="CellDoor" type="StaticBody3D" parent="."]', transform=xf(0, 1, -1.25),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch5_s8_prison_won"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="CellDoor"]', shape=s.sub("BoxShape3D", "CellDoorShape", size="Vector3(1.6, 2, 0.3)"))
    for n, (name, x, z) in enumerate((("Sack", 3.8, -2.4), ("Sack", -3.9, -2.5), ("Barrel", -3.9, 0.6), ("Stool", 1.8, 0.0)), start=1):
        prop(s, f"Store{n}", f"{P}{name}.tscn", x, z)
    towns.story_nodes(s, [
        flagged("npc", "Varek", (0.0, -0.4), until="ch5_s8_04_done", npc_id="char_ch5_varek", facing="down",
                dialogue_ids=["ch5_s8_04b_kings_recipe", "ch5_s8_04_varek_choice"]),
        flagged("npc", "Prisoner", (2.4, -2.2), until="ch5_s8_04_done", npc_id="npc_ch5_raven_porter", facing="down"),
        actor("Jailer", "npc_ch5_raven_soldier", "ch5_s8_04_varek_choice", (1.5, 1.2), "jailer", (-1.4, 1.6), facing="left", leaves=False),
        {"kind": "trigger", "name": "PrisonTrigger", "dialogue_id": "ch5_s8_04_varek_choice", "position": (0.0, -20.0)},
        flagged("inspect", "CellInspect", (-1.8, -0.6), "ch5_s8_04_done", dialogue_id="inspect_ch5_raven_cells")], ".", ".")
    return f"{MAPS}chapter4/interiors/RavenholtPrison.tscn", s


def write_ravenholt_props():
    """Tiang dan bendera, kurungan gagak pos, dan tembok War Battle."""
    s = prop_scene("FlagPole")
    stone, wood = s.res("Material", "res://assets/textures/mat_stone_brick.tres"), solid(s, "PoleWood", "0.38, 0.27, 0.18, 1")
    part(s, "Step1", "CylinderMesh", stone, (0, 0.14, 0), top_radius=0.95, bottom_radius=1.05, height=0.28)
    part(s, "Step2", "CylinderMesh", stone, (0, 0.42, 0), top_radius=0.55, bottom_radius=0.65, height=0.3)
    part(s, "Pole", "CylinderMesh", wood, (0, 2.05, 0), top_radius=0.07, bottom_radius=0.11, height=3.6, radial_segments=10)
    part(s, "Knob", "SphereMesh", solid(s, "PoleGold", "0.86, 0.66, 0.3, 1", 0.4), (0, 3.95, 0), radius=0.15, height=0.3, radial_segments=12, rings=8)
    collider(s, "CylinderShape3D", 1.0, radius=1.05, height=2.0)
    write_prop("FlagPole", s)

    s = prop_scene("FlagBlack", "Node3D")
    built(s, "flag_black")
    write_prop("FlagBlack", s)

    s = prop_scene("FlagPatchwork", "Node3D")
    built(s, "flag_patchwork")
    write_prop("FlagPatchwork", s)

    s = prop_scene("RavenCage")
    built(s, "raven_cage")
    collider(s, "BoxShape3D", 0.7, size="Vector3(0.95, 1.4, 0.8)")
    write_prop("RavenCage", s)

    s = prop_scene("CagedRaven", "Node3D")
    built(s, "raven")
    write_prop("CagedRaven", s)

    # Satu petak tembok (1,6 unit) untuk medan `T`, rendah di selatan supaya pasukan di belakangnya tetap terlihat.
    s = prop_scene("WallTile", "Node3D")
    wall, cap = solid(s, "WallStone", "0.44, 0.45, 0.5, 1"), solid(s, "WallCap", "0.55, 0.56, 0.6, 1")
    part(s, "Wall", "BoxMesh", wall, (0, 0.45, 0), size="Vector3(1.6, 0.9, 0.8)")
    part(s, "Cap", "BoxMesh", cap, (0, 0.94, 0), size="Vector3(1.6, 0.1, 0.92)")
    for n, dx in enumerate((-0.53, 0, 0.53), start=1):
        part(s, f"Merlon{n}", "BoxMesh", cap, (dx, 1.1, 0.3), size="Vector3(0.3, 0.24, 0.24)")
    (ROOT / "scenes/battle/effects/WallTile.tscn").write_text(s.text(), encoding="utf-8", newline="\n")


def write_palmreach_props():
    """Pohon palem, mercusuar dan cahayanya, karang, dan rangka kapal."""
    s = prop_scene("Palm")
    # Batangnya terlalu ramping untuk menutupi pemain, jadi hanya tajuknya yang bisa membuat pohonnya memudar.
    built(s, "palm_trunk", "Trunk", **{"metadata/is_slim": "true"})
    built(s, "palm_crown", "Crown")
    collider(s, "CylinderShape3D", 1.2, radius=0.32, height=2.4)
    write_prop("Palm", s)

    s = prop_scene("CookPot", "Node3D")
    built(s, "cook_pot")
    write_prop("CookPot", s)

    s = prop_scene("Lighthouse")
    white, red = solid(s, "White", "0.84, 0.81, 0.74, 1"), solid(s, "Red", "0.58, 0.25, 0.2, 1")
    iron, glow = solid(s, "Iron", "0.24, 0.25, 0.3, 1", 0.5), s.res("Material", "res://assets/textures/mat_window_glow.tres")
    brick, rock, planks, beam = (s.res("Material", f"res://assets/textures/mat_{name}.tres") for name in ("stone_brick", "rock", "planks", "wood"))
    part(s, "Base", "CylinderMesh", brick, (0, 0.3, 0), top_radius=2.1, bottom_radius=2.3, height=0.6)
    for n in range(5):
        r0, r1 = 1.75 - n * 0.16, 1.75 - (n + 1) * 0.16
        part(s, f"Drum{n + 1}", "CylinderMesh", red if n % 2 else white, (0, towns_round(1.3 + n * 1.4), 0), top_radius=r1, bottom_radius=r0,
             height=1.4)
    part(s, "Gallery", "CylinderMesh", iron, (0, 7.66, 0), top_radius=1.45, bottom_radius=1.2, height=0.18, radial_segments=24)
    for n, y in enumerate((8.2, 7.98), start=1):
        part(s, f"GalleryRail{n}", "TorusMesh", iron, (0, y, 0), inner_radius=1.36, outer_radius=1.41, rings=28, ring_segments=6)
    for n in range(12):
        a = math.radians(n * 30)
        part(s, f"RailPost{n + 1}", "BoxMesh", iron, (towns_round(1.38 * math.cos(a)), 7.96, towns_round(1.38 * math.sin(a))), size="Vector3(0.05, 0.5, 0.05)")
    part(s, "LampRoom", "CylinderMesh", solid(s, "Glass", "0.44, 0.6, 0.66, 1", 0.25), (0, 8.35, 0), top_radius=0.78, bottom_radius=0.78, height=1.2, radial_segments=12)
    for n in range(12):
        a = math.radians(n * 30)
        part(s, f"Mullion{n + 1}", "BoxMesh", iron, (towns_round(0.84 * math.cos(a)), 8.35, towns_round(0.84 * math.sin(a))), -n * 30, size="Vector3(0.05, 1.2, 0.05)")
    for n, y in enumerate((7.82, 8.35, 8.9), start=1):
        part(s, f"LampRing{n}", "TorusMesh", iron, (0, y, 0), inner_radius=0.8, outer_radius=0.88, rings=24, ring_segments=6)
    part(s, "Roof", "CylinderMesh", s.res("Material", "res://assets/textures/mat_roof_red.tres"), (0, 9.35, 0), top_radius=0.06, bottom_radius=1.05, height=0.8)
    # Pintu papan di dalam kusen batu, dicapai lewat tiga undakan.
    part(s, "Door", "BoxMesh", planks, (0, 1.36, 1.84), size="Vector3(0.9, 1.56, 0.1)")
    for side, x in (("L", -0.57), ("R", 0.57)):
        part(s, f"DoorPost{side}", "BoxMesh", brick, (x, 1.4, 1.72), size="Vector3(0.24, 1.64, 0.4)")
    part(s, "DoorLintel", "BoxMesh", rock, (0, 2.3, 1.72), size="Vector3(1.5, 0.22, 0.5)")
    part(s, "DoorKnob", "SphereMesh", s.res("Material", "res://assets/textures/mat_gold.tres"), (0.3, 1.3, 1.92), radius=0.045, height=0.09, radial_segments=8, rings=4)
    for n, (y, reach) in enumerate(((0.1, 2.64), (0.29, 2.44), (0.48, 2.24)), start=1):
        part(s, f"Step{n}", "BoxMesh", rock, (0, y, towns_round((reach + 1.9) / 2)), size=f"Vector3(1.36, 0.19, {towns_round(reach - 1.9)})")
    for n, (y, z) in enumerate(((3.5, 1.46), (5.8, 1.2)), start=1):
        part(s, f"Window{n}", "BoxMesh", glow, (0, y, z), size="Vector3(0.44, 0.7, 0.1)")
        part(s, f"WindowTop{n}", "BoxMesh", rock, (0, y + 0.42, z - 0.03), size="Vector3(0.7, 0.14, 0.26)")
        part(s, f"WindowSill{n}", "BoxMesh", rock, (0, y - 0.4, z), size="Vector3(0.66, 0.1, 0.3)")
        for side, x in (("L", -0.26), ("R", 0.26)):
            part(s, f"WindowSide{side}{n}", "BoxMesh", beam, (x, y, z), size="Vector3(0.08, 0.7, 0.14)")
    collider(s, "CylinderShape3D", 1.6, radius=2.3, height=3.2)
    # Undakan di depan pintunya menjorok keluar dari pondasi bundarnya.
    s.node('[node name="StepShape" type="CollisionShape3D" parent="."]', transform=xf(0, 1.6, 2.3),
           shape=s.sub("BoxShape3D", "StepCollider", size="Vector3(1.4, 3.2, 0.7)"))
    write_prop("Lighthouse", s)

    s = prop_scene("LighthouseGlow", "Node3D")
    glow = s.sub("StandardMaterial3D", "LampGlow", albedo_color="Color(1, 0.9, 0.6, 1)", emission_enabled="true", emission="Color(1, 0.8, 0.42, 1)",
                 emission_energy_multiplier=2.4)
    part(s, "Lamp", "CylinderMesh", glow, (0, 8.35, 0), top_radius=0.82, bottom_radius=0.82, height=1.1, radial_segments=12)
    s.node('[node name="Light" type="OmniLight3D" parent="."]', transform=xf(0, 8.2, 2.4), light_color="Color(1, 0.86, 0.58, 1)", light_energy=2.6, omni_range=13.0)
    write_prop("LighthouseGlow", s)

    s = prop_scene("Coral")
    built(s, "coral", **{"metadata/is_slim": "true"})
    collider(s, "CylinderShape3D", 0.6, radius=0.72, height=1.2)
    write_prop("Coral", s)

    s = prop_scene("ShipFrame")
    wood, dark = solid(s, "FrameWood", "0.5, 0.35, 0.23, 1"), solid(s, "FrameKeel", "0.32, 0.22, 0.15, 1")
    part(s, "Keel", "BoxMesh", dark, (0, 0.2, 0), size="Vector3(8.4, 0.4, 0.4)")
    for n, (dx, radius) in enumerate(((-3.4, 0.9), (-2.3, 1.3), (-1.15, 1.5), (0, 1.6), (1.15, 1.5), (2.3, 1.25), (3.4, 0.8)), start=1):
        s.node(f'[node name="Rib{n}" type="MeshInstance3D" parent="."]',
               transform=f"Transform3D(0, 1, 0, -1, 0, 0, 0, 0, 1, {dx}, {towns_round(radius * 0.92 + 0.1)}, 0)",
               mesh=s.sub("TorusMesh", f"RibMesh{n}", material=wood, inner_radius=radius - 0.16, outer_radius=radius, rings=20, ring_segments=6))
    for n, (y, z) in enumerate(((1.0, 1.46), (1.0, -1.46), (1.9, 1.5), (1.9, -1.5)), start=1):
        part(s, f"Plank{n}", "BoxMesh", dark, (0, y, z), size="Vector3(5.0, 0.24, 0.1)")
    collider(s, "BoxShape3D", 1.2, size="Vector3(8.4, 2.4, 3.2)")
    write_prop("ShipFrame", s)


def write_deepanvil_props():
    """Lift rantai milik Gimble (dipakai juga di markas) dan batu lagu."""
    s = prop_scene("ChainLift")
    wood, iron = s.res("Material", "res://assets/textures/mat_planks.tres"), solid(s, "Iron", "0.34, 0.35, 0.4, 1", 0.5)
    brass = solid(s, "Brass", "0.8, 0.6, 0.28, 1", 0.4)
    part(s, "Deck", "BoxMesh", wood, (0, 0.09, 0), size="Vector3(1.9, 0.18, 1.6)")
    part(s, "DeckRim", "BoxMesh", iron, (0, 0.08, 0), size="Vector3(2.0, 0.1, 1.7)")
    for n, (x, z) in enumerate(((-0.92, -0.74), (0.92, -0.74), (-0.92, 0.74), (0.92, 0.74)), start=1):
        part(s, f"Post{n}", "BoxMesh", iron, (x, 1.25, z), size="Vector3(0.1, 2.3, 0.1)")
        part(s, f"Chain{n}", "CylinderMesh", iron, (x * 0.8, 3.3, z * 0.8), top_radius=0.035, bottom_radius=0.035, height=2.0, radial_segments=6)
    part(s, "Top", "BoxMesh", wood, (0, 2.44, 0), size="Vector3(2.1, 0.14, 1.8)")
    part(s, "Rail", "BoxMesh", iron, (0, 0.95, -0.74), size="Vector3(1.8, 0.08, 0.06)")
    part(s, "Wheel", "TorusMesh", brass, (0, 2.78, 0), inner_radius=0.2, outer_radius=0.32, rings=16, ring_segments=8)
    collider(s, "BoxShape3D", 1.2, size="Vector3(2.0, 2.4, 1.7)")
    write_prop("ChainLift", s)

    s = prop_scene("SongStone")
    stone, gold = solid(s, "Stone", "0.42, 0.42, 0.44, 1"), solid(s, "Gold", "0.9, 0.74, 0.4, 1", 0.4)
    part(s, "Base", "BoxMesh", solid(s, "BaseStone", "0.34, 0.34, 0.36, 1"), (0, 0.1, 0), size="Vector3(1.2, 0.2, 0.6)")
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


def built(s, file, name="Model", **properties):
    """Memasang mesh buatan `tools/build_common_props.gd`."""
    s.node(f'[node name="{name}" type="MeshInstance3D" parent="."]', mesh=s.res("ArrayMesh", f"res://assets/meshes/prop_{file}.res"),
           **properties)


def write_low_fence():
    """`Fence.tscn` yang lebih rendah, dengan tabrakan yang sama."""
    s = prop_scene("FenceLow")
    wood = s.res("Material", "res://assets/textures/mat_wood.tres")
    for name, height in (("RailTop", 0.52), ("RailBottom", 0.26)):
        part(s, name, "BoxMesh", wood, (0, height, 0), size="Vector3(1.74, 0.08, 0.07)")
    for name, x in (("PostLeft", -0.93), ("PostRight", 0.93)):
        part(s, name, "BoxMesh", wood, (x, 0.35, 0), size="Vector3(0.12, 0.7, 0.12)")
    collider(s, "BoxShape3D", 0.5, size="Vector3(2, 1, 0.2)")
    write_prop("FenceLow", s)


def write_balustrade():
    """Pagar batu rendah di tepi teras (`ch5_terrain.py`)."""
    s = prop_scene("Balustrade")
    stone = s.res("Material", "res://assets/textures/mat_stone_brick.tres")
    part(s, "Base", "BoxMesh", stone, (0, 0.06, 0), size="Vector3(2, 0.12, 0.26)")
    part(s, "Top", "BoxMesh", stone, (0, 0.46, 0), size="Vector3(2, 0.1, 0.24)")
    for n, x in enumerate((-0.75, -0.25, 0.25, 0.75), start=1):
        part(s, f"Baluster{n}", "BoxMesh", stone, (x, 0.265, 0), size="Vector3(0.14, 0.31, 0.14)")
    collider(s, "BoxShape3D", 0.5, size="Vector3(2, 1, 0.26)")
    write_prop("Balustrade", s)


def write_prop(name, s, folder="props/"):
    (ROOT / f"scenes/world/{folder}{name}.tscn").write_text(s.text(name), encoding="utf-8", newline="\n")
    print("TULIS", name)


TENT_CLOTHS = {"Red": "0.78, 0.3, 0.2, 1", "Blue": "0.3, 0.46, 0.7, 1", "Ochre": "0.92, 0.66, 0.26, 1"}


def textured(s, name, texture, tint, scale=0.5):
    """Bahan bertekstur yang ikut bendanya (bukan triplanar dunia), jadi benda boleh diputar."""
    return s.sub("StandardMaterial3D", name, albedo_color=f"Color({tint})", roughness=0.95, uv1_scale=f"Vector3({scale}, {scale}, {scale})",
                 albedo_texture=s.res("Texture2D", f"res://assets/textures/{texture}.png"), uv1_triplanar="true", texture_filter=2)


def tilted(x, y, z, lean):
    """Benda yang miring ke samping sebesar `lean` derajat."""
    c, d = math.cos(math.radians(lean)), math.sin(math.radians(lean))
    return f"Transform3D({c:.4f}, {-d:.4f}, 0, {d:.4f}, {c:.4f}, 0, 0, 0, 1, {x}, {y}, {z})"


GRAVE_STYLES = {"A": (0.5, 3.0, "round"), "B": (0.62, -4.0, "peak"), "C": (0.44, 6.0, "round")}


def write_graves():
    """Makam kafilah: gundukan pasir memanjang yang dipagari batu, dengan batu nisan berukir di kepalanya.
    Tiga ragam nisan (tinggi, miring, bentuk puncak) supaya deretannya tidak seragam."""
    for style, (height, lean, top) in GRAVE_STYLES.items():
        s = prop_scene(f"Grave{style}")
        stone = textured(s, "NisanStone", "tex_plaster", "0.6, 0.62, 0.7, 1", 0.8)
        edge = textured(s, "EdgeStone", "tex_plaster", "0.52, 0.52, 0.58, 1", 0.8)
        dark = solid(s, "Carving", "0.24, 0.2, 0.19, 1")
        sand = textured(s, "MoundSand", "tex_sand", "0.88, 0.84, 0.78, 1", 0.4)
        mound = s.sub("SphereMesh", "MoundMesh", material=sand, radius=0.5, height=0.5, is_hemisphere="true", radial_segments=20, rings=8)
        s.node('[node name="Mound" type="MeshInstance3D" parent="."]', transform="Transform3D(0.5, 0, 0, 0, 0.42, 0, 0, 0, 1.02, 0, 0, 0.1)", mesh=mound)
        # Batu tepi di kedua sisi dan kaki makam.
        rng = random.Random(f"grave{style}")
        spots = [(side * 0.29, z) for side in (-1, 1) for z in (-0.24, -0.02, 0.2, 0.42)] + [(-0.14, 0.62), (0.1, 0.63)]
        for n, (x, z) in enumerate(spots, start=1):
            r = tidy(rng.uniform(0.075, 0.1))
            mesh = s.sub("SphereMesh", f"Edge{n}Mesh", material=edge, radius=r, height=tidy(r * 1.5), radial_segments=7, rings=4)
            s.node(f'[node name="Edge{n}" type="MeshInstance3D" parent="."]',
                   transform=xf(tidy(x + rng.uniform(-0.02, 0.02)), tidy(r * 0.45), tidy(z + rng.uniform(-0.03, 0.03)), rng.randint(0, 90)), mesh=mesh)
        s.node('[node name="Nisan" type="Node3D" parent="."]', transform=tilted(0, 0, -0.44, lean))
        part(s, "Foot", "BoxMesh", stone, (0, 0.05, 0), parent="Nisan", size="Vector3(0.46, 0.12, 0.2)")
        part(s, "Slab", "BoxMesh", stone, (0, tidy(height / 2), 0), parent="Nisan", size=f"Vector3(0.36, {height}, 0.11)")
        if top == "round":
            cap = s.sub("CylinderMesh", "CapMesh", material=stone, top_radius=0.18, bottom_radius=0.18, height=0.1, radial_segments=20)
            s.node('[node name="Cap" type="MeshInstance3D" parent="Nisan"]',
                   transform=f"Transform3D(1, 0, 0, 0, 0, -1, 0, 1, 0, 0, {height}, 0)", mesh=cap)
        else:
            part(s, "Cap", "PrismMesh", stone, (0, tidy(height + 0.07), 0), parent="Nisan", size="Vector3(0.36, 0.14, 0.11)")
        # Ukiran bintang kafilah dan dua baris nama.
        for n, turn in enumerate((0, 45, 90, 135), start=1):
            c, d = math.cos(math.radians(turn)), math.sin(math.radians(turn))
            ray = s.sub("BoxMesh", "RayMesh", material=dark, size="Vector3(0.16, 0.022, 0.02)")
            s.node(f'[node name="Ray{n}" type="MeshInstance3D" parent="Nisan"]',
                   transform=f"Transform3D({c:.4f}, {-d:.4f}, 0, {d:.4f}, {c:.4f}, 0, 0, 0, 1, 0, {tidy(height - 0.02)}, {0.056 + n * 0.0005:.4f})", mesh=ray)
        for n, (drop, width) in enumerate(((0.16, 0.22), (0.22, 0.16)), start=1):
            part(s, f"Line{n}", "BoxMesh", dark, (0, tidy(height - drop), 0.056), parent="Nisan", size=f"Vector3({width}, 0.024, 0.02)")
        s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="."]', transform=xf(0, 0.3, 0.08),
               shape=s.sub("BoxShape3D", "Collider", size="Vector3(0.74, 0.6, 1.26)"))
        write_prop(f"Grave{style}", s)


def write_burnt_camp():
    """Sisa kemah yang terbakar: abu, rangka tenda hangus, sobekan kain, dan peti gosong."""
    s = prop_scene("BurntCamp")
    char = s.res("Material", "res://assets/textures/mat_charred.tres")
    soot = textured(s, "Soot", "tex_charred", "0.34, 0.3, 0.28, 1")
    rag = textured(s, "Rag", "tex_cloth_cream", "0.5, 0.24, 0.18, 1", 0.4)
    part(s, "Ash", "CylinderMesh", soot, (0, 0.008, 0), top_radius=1.25, bottom_radius=1.3, height=0.03, radial_segments=18)
    for n, (x, z, length, lean) in enumerate(((-0.95, -0.5, 1.5, -16), (0.95, -0.5, 1.1, 24), (-0.9, 0.55, 0.7, 10), (0.85, 0.5, 1.35, -30)), start=1):
        pole = s.sub("CylinderMesh", f"Pole{n}Mesh", material=char, top_radius=0.035, bottom_radius=0.06, height=length, radial_segments=8)
        s.node(f'[node name="Pole{n}" type="MeshInstance3D" parent="."]', transform=tilted(x, tidy(length * 0.46), z, lean), mesh=pole)
    fallen = s.sub("CylinderMesh", "FallenMesh", material=char, top_radius=0.05, bottom_radius=0.05, height=1.7, radial_segments=8)
    s.node('[node name="Fallen" type="MeshInstance3D" parent="."]', transform=tilted(0.1, 0.12, 0.1, 86), mesh=fallen)
    part(s, "Rag1", "BoxMesh", rag, (-0.45, 0.05, 0.42), 24, size="Vector3(0.7, 0.05, 0.4)")
    part(s, "Rag2", "BoxMesh", rag, (0.5, 0.045, -0.3), -38, size="Vector3(0.5, 0.05, 0.34)")
    part(s, "Box", "BoxMesh", char, (-0.3, 0.2, -0.45), 18, size="Vector3(0.5, 0.4, 0.4)")
    collider(s, "BoxShape3D", 0.6, size="Vector3(2.1, 1.2, 1.3)")
    write_prop("BurntCamp", s)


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

    write_graves()
    write_burnt_camp()

    s = prop_scene("Waystone")
    stone = solid(s, "Stone", "0.5, 0.48, 0.52, 1")
    part(s, "Base", "CylinderMesh", s.res("Material", "res://assets/textures/mat_stone_brick.tres"), (0, 0.08, 0), top_radius=0.62, bottom_radius=0.7, height=0.16, radial_segments=12)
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
    if path.endswith(tuple(f"/{data['scene']}.tscn" for data in TOWNS.values())):
        # Pagar setinggi pinggang; tokoh di semua kota ini lebih tinggi (`character_scale` di pixel_sprites.json).
        text = text.replace("props/Fence.tscn", "props/FenceLow.tscn")
    if path.endswith("/Deepanvil.tscn"):
        text = text.replace("props/Bush.tscn", "props/Rock.tscn")
    if path.endswith("/Palmreach.tscn"):
        text = text.replace("props/Bush.tscn", "props/Coral.tscn")
    if path.endswith(("/Cinderhold.tscn", "/CinderholdTower.tscn")):
        # Kota di lereng gunung api: lava menggantikan air, batu menggantikan semak.
        text = text.replace("mat_water.tres", "mat_lava.tres").replace("props/Bush.tscn", "props/Rock.tscn")
    target = ROOT / path.replace("res://", "").replace("chapter4", "chapter5")
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text, encoding="utf-8", newline="\n")
    print("TULIS", target)


def write_town(town_id):
    town = build_town(town_id)
    if town_id == "deepanvil":
        town_lift(town)
    write(f"{MAPS}chapter4/{TOWNS[town_id]['scene']}.tscn", town)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--only", choices=sorted(TOWNS), help="tulis scene satu kota saja, tanpa interior dan propnya")
    only = parser.parse_args().only
    if only:
        write_low_fence()
        write_balustrade()
        write_ditch_bridge()
        write_town(only)
        if only == "cinderhold":
            # Pemandangan dari menara adalah salinan kota ini.
            write(*build_tower())
        terrain.sync_heights([only], TOWNS)
        sys.exit()
    write_low_fence()
    write_balustrade()
    write_ditch_bridge()
    terrain.sync_heights(TOWNS, TOWNS)
    for town_id in TOWNS:
        write_town(town_id)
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
    write_palmreach_props()
    write(*build_harbor_hall())
    write_ravenholt_props()
    write(*build_marshal_office())
    write(*build_prison())
    write_dustmarch_props()
    write_wheat_tile()
