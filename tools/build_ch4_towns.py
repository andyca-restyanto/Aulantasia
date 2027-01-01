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
        # Ek raksasa hanya di utara (`ch4_looks.py`): di selatan jalan batang dan akarnya menutupi pemain.
        "decor": [("ElfHouse", 1.0, 19.0, 0, 0.8),
                  ("Tent", 24.0, -9.0, 0, 1.0), ("RedMarker", 21.6, -7.4, 0, 1.0), ("Stump", -27.0, 17.0, 0, 1.0),
                  ("LogPile", -28.0, -9.0, 0, 1.0), ("Well", -9.0, 5.9, 0, 0.8), ("FallenLog", 24.0, 18.0, 20, 1.0)],
        # Sub-story Wren (missable, terkunci saat `ch4_ledger_found`): Wren menunggu di jalan utama, tali busur
        # ayahnya di peti tenda pemeriksa dekat gerbang timur (dijaga patroli `towns.eastern_hollow`).
        "story": [
            {"kind": "recruit", "name": "Wren", "npc_id": "char_ch4_wren", "position": (8.6, 5.6),
             "dialogue_ids": ["ch4_sub_wren_done", "ch4_sub_wren_01_treehouse"], "required_flag": "ch4_sub_wren_open"},
            {"kind": "inspect", "name": "WrenTent", "dialogue_id": "ch4_sub_wren_02_tent", "position": (24.0, -6.8),
             "required_flag": "ch4_sub_wren_open", "blocked_by_flag": "ch4_sub_wren_active"},
            {"kind": "inspect", "name": "WrenTentEmpty", "dialogue_id": "inspect_ch4_wren_tent_done",
             "position": (24.0, -6.8), "required_flag": "ch4_sub_wren_active"},
            {"kind": "inspect", "name": "WrenTreeEmpty", "dialogue_id": "inspect_ch4_wren_treehouse_empty",
             "position": (8.6, 5.6), "required_flag": "ch4_sub_wren_locked"},
        ],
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
                  ("Stall", -9.0, 5.8, 0, 1.0), ("Stall", 9.0, 5.8, 0, 1.0),
                  ("Crate", 17.0, 16.1, 0, 1.0), ("Crate", 18.9, 16.1, 20, 1.0), ("FishingNet", 18.0, 16.4, 0, 0.8),
                  ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Barrel", -1.4, 9.0, 0, 0.9)],
        # Tahap 2: balai Serikat di gudang landmark (pintu di depannya), kantor bea di belakang balai, dan
        # gudang garam bawah (`SaltVault1-5.tscn`) dari kantor bea; jalan pintasnya naik ke dermaga (`from_salt_vault`).
        "extra_spawns": {"from_guild_hall": [23.0, 0, -6.56], "from_salt_vault": [-8.0, 0, 14.6]},
        "story": [
            # Pintu cabang dungeon (`ch4_branch_layout.py`): terkunci dari dalam sampai palangnya diangkat dari sana.
            {"kind": "door", "name": "DoorBranch", "target": "res://scenes/world/chapter4/SaltVaultB4.tscn", "spawn": "from_town",
             "position": (0.3, 11.0), "required_flag": "ch4_salt_vault_exit_open"},
            {"kind": "inspect", "name": "DoorBranchLocked", "dialogue_id": "inspect_ch4_brineport_hatch_locked", "position": (0.3, 11.0),
             "blocked_by_flag": "ch4_salt_vault_exit_open"},
            {"kind": "trigger", "name": "FogTrigger", "dialogue_id": "ch4_s2_01_brineport_fog", "position": (-27.0, -12.0)},
            # Nerys berlari dari arah dermaga ke rombongan yang baru masuk gerbang timur (`from_world`).
            {"kind": "actor", "name": "NerysFog", "npc_id": "char_ch4_nerys", "dialogue_id": "ch4_s2_01_brineport_fog",
             "position": (23.2, 3.4), "enter_node_id": "l03", "enter_offset": (-4.5, 0.0, 3.0),
             "exit_offset": (-7.0, 0.0, 4.0), "leaves": True, "facing": "right"},
            {"kind": "trigger", "name": "BlockadeTrigger", "dialogue_id": "ch4_s2_06_harbor_blockade", "position": (-27.5, -12.5)},
            {"kind": "door", "name": "DoorGuildHall", "position": (23.0, -7.56),
             "target": "res://scenes/world/chapter4/interiors/BrineportGuildHall.tscn"},
            # Sub-story Nerys (missable, terkunci saat `ch4_brineport_sealed`).
            {"kind": "recruit", "name": "Nerys", "npc_id": "char_ch4_nerys", "position": (-19.0, 15.2),
             "dialogue_ids": ["ch4_sub_nerys_done", "ch4_sub_nerys_01_pier"], "required_flag": "ch4_sub_nerys_open"},
            {"kind": "inspect", "name": "NerysShed", "dialogue_id": "ch4_sub_nerys_02_shed", "position": (18.0, 15.0),
             "required_flag": "ch4_sub_nerys_open", "blocked_by_flag": "ch4_sub_nerys_dockhands_beaten"},
            {"kind": "inspect", "name": "NerysShedOpen", "dialogue_id": "inspect_ch4_nerys_shed_open",
             "position": (18.0, 15.0), "required_flag": "ch4_sub_nerys_dockhands_beaten"},
            {"kind": "inspect", "name": "NerysMooringCut", "dialogue_id": "inspect_ch4_nerys_mooring_cut",
             "position": (-19.0, 15.2), "required_flag": "ch4_sub_nerys_locked"},
        ],
        # Marlow muncul di penginapan setelah 4.2.2 dan hilang sendiri setelah direkrut.
        "interior_story": {"inn": [
            {"kind": "recruit", "name": "Marlow", "npc_id": "char_ch4_marlow", "position": (2.6, -1.5),
             "dialogue_ids": ["ch4_join_marlow"], "required_flag": "ch4_inn_refugees_seen"},
            {"kind": "trigger", "name": "LanternTrigger", "dialogue_id": "ch4_s2_02_rusty_lantern", "position": (0.0, -20.0)},
        ]},
        "extra_interiors": ["guild_hall", "customs"],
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
        # Penjaga Klan dan Induk Kawanan menatap rombongan Raiden selama 4.3.1, bukan saling menoleh.
        "npcs_face_party": True,
        "ponds": [(-14.0, 18.5, 7.0, 3.2), (12.0, 18.5, 8.0, 3.0), (-26.0, -9.0, 4.0, 3.0)],
        "decor": [("Rock", -2.0, 17.2, 0, 1.2), ("Rock", 2.0, 19.6, 60, 1.0), ("Rock", -4.4, 20.2, 120, 1.1),
                  ("Rock", 0.0, 15.6, 200, 0.9), ("Campfire", -1.0, 18.2, 0, 1.0), ("WatchTower", 23.0, -9.0, 0, 1.0),
                  ("Stump", 8.8, -8.4, 0, 1.0), ("Lamp", -9.0, 0.4, 0, 1.0), ("Lamp", 9.0, 0.4, 0, 1.0),
                  ("Lamp", -9.0, 11.2, 0, 1.0), ("Lamp", 17.0, 11.2, 0, 1.0), ("WoodcutterHut", -21.0, -9.4, 0, 1.0),
                  ("NorthGate", 14.0, -12.3, 0, 1.0), ("GateLeaf", 14.0, -12.3, 0, 1.0), ("Lamp", 10.2, -10.8, 0, 1.0)],
        # Tahap 3: lingkar batu (Fenrik) di selatan, pondok Ulva di barat laut, gerbang barat ke Kolam Bulan
        # Tenggelam (`SunkenPool1-5.tscn`), tertutup kabut sampai `ch4_howlfen_full_moon`.
        "west_exit": {"target": "res://scenes/world/chapter4/SunkenPool1.tscn", "spawn": "from_east",
                      "flag": "ch4_howlfen_full_moon", "inspect": "inspect_ch4_pool_path_fog"},
        "extra_spawns": {"from_pool": [-27.4, 0, 2.6]},
        "story": [
            # Pintu cabang dungeon (`ch4_branch_layout.py`): terkunci dari dalam sampai palangnya diangkat dari sana.
            {"kind": "door", "name": "DoorBranch", "target": "res://scenes/world/chapter4/SunkenPoolB4.tscn", "spawn": "from_town",
             "position": (14.0, -10.8), "required_flag": "ch4_sunken_pool_exit_open"},
            {"kind": "inspect", "name": "DoorBranchLocked", "dialogue_id": "inspect_ch4_howlfen_north_gate_locked", "position": (14.0, -10.8),
             "blocked_by_flag": "ch4_sunken_pool_exit_open"},
            {"kind": "trigger", "name": "SwampTrigger", "dialogue_id": "ch4_s3_01_swamp_edge", "position": (27.0, -12.0)},
            # Pemeran 4.3.1 di depan gerbang timur (`from_world` 25,4, 2,6), di dalam layar dan cahaya `GateFill`, sebaris
            # dengan rombongan supaya arah ke titik tengahnya `right` (menyamping), bukan `down_right` (tampak menatap kamera).
            # Penjaga Klan sudah berjaga di sana (NPC) sampai dialognya selesai; Induk Kawanan datang dari dalam
            # desa pada `l02` (tepat di luar tepi kiri layar) lalu pulang lagi (rumahnya punya penghuni sendiri, jadi tidak kembar).
            {"kind": "npc", "name": "SwampGuard", "npc_id": "npc_ch4_howlfen_villager", "position": (22.8, 2.4),
             "facing": "right", "required_flag": "ch4_brineport_sealed", "blocked_by_flag": "ch4_howlfen_entered"},
            {"kind": "actor", "name": "PackmotherGate", "npc_id": "npc_ch4_howlfen_packmother",
             "dialogue_id": "ch4_s3_01_swamp_edge", "position": (22.6, 3.6), "enter_node_id": "l02",
             "enter_offset": (-6.0, 0.0, 0.0), "exit_offset": (-9.0, 0.0, 0.0), "leaves": True, "facing": "right",
             "move_speed": 4.5},
            {"kind": "trigger", "name": "SiegeTrigger", "dialogue_id": "ch4_s3_06_howlfen_siege", "position": (27.5, -12.5)},
            {"kind": "area", "name": "RingTrigger", "dialogue_id": "ch4_s3_02_stone_ring", "position": (-0.6, 14.9),
             "size": (6.0, 1.0)},
            {"kind": "area", "name": "MoonTrigger", "dialogue_id": "ch4_s3_04_moonmad_night", "position": (-24.0, 2.6),
             "size": (1.0, 3.4)},
            {"kind": "recruit", "name": "Fenrik", "npc_id": "char_ch4_fenrik", "position": (1.2, 17.4),
             "dialogue_ids": ["ch4_join_fenrik"], "required_flag": "ch4_howlfen_entered"},
            # Sub-story Ulva (missable, terkunci saat `ch4_howlfen_siege_won`): tiap kolam punya daun tenggelam
            # (benar) dan daun mengapung (salah) berdampingan.
            {"kind": "recruit", "name": "Ulva", "npc_id": "char_ch4_ulva", "position": (-19.4, -6.2),
             "dialogue_ids": ["ch4_sub_ulva_done", "ch4_sub_ulva_01_hut"], "required_flag": "ch4_sub_ulva_open"},
            {"kind": "inspect", "name": "UlvaHutBarred", "dialogue_id": "inspect_ch4_ulva_hut_barred",
             "position": (-19.4, -6.2), "required_flag": "ch4_sub_ulva_locked"},
        ] + [entry for n, (sunk, floating) in enumerate((((-26.8, -6.9), (-25.0, -6.9)),
                                                         ((-15.0, 16.3), (-13.0, 16.3)),
                                                         ((12.8, 16.4), (11.0, 16.4))), start=1)
             for entry in (
                 {"kind": "inspect", "name": f"UlvaLeaf{n}", "dialogue_id": f"ch4_sub_ulva_leaf_{n}", "position": sunk,
                  "required_flag": "ch4_sub_ulva_open", "blocked_by_flag": f"ch4_sub_ulva_leaf_{n}"},
                 {"kind": "inspect", "name": f"UlvaLeafFloating{n}", "dialogue_id": "inspect_ch4_ulva_leaf_floating",
                  "position": floating, "required_flag": "ch4_sub_ulva_open", "blocked_by_flag": f"ch4_sub_ulva_leaf_{n}"})],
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
                  ("Stall", -9.0, 18.6, 0, 1.0), ("Stall", 24.0, 18.0, 0, 1.0), ("VillageHall", 5.0, -9.0, 0, 1.0),
                  ("CellarHatch", 0.3, 9.6, 0, 1.0), ("Minecart", -1.5, 8.6, 0, 1.0), ("OrePile", 0.6, 7.2, 30, 0.8)],
        # Tahap 4: balai musyawarah (`BurrowdeepMoot.tscn`) di slot kosong deret utara, gerbang lorong empat
        # puluh di barat ke Tambang Kelabu (`GreyMine1-7.tscn`), runtuh sejak `ch4_cannon_damaged`, dan lorong
        # sembilan (sub-story Skrit) di mulut tambang tua sampai `ch4_mine_sealed`.
        "west_exit": {"target": "res://scenes/world/chapter4/GreyMine1.tscn", "spawn": "from_east",
                      "flag": "ch4_burrow_moot_done", "inspect": "inspect_ch4_mine_gate_closed", "barricade": True,
                      "closed_by": "ch4_cannon_damaged", "closed_inspect": "inspect_ch4_mine_collapsed"},
        "extra_spawns": {"from_mine": [-27.4, 0, 2.6], "from_moot": [5.0, 0, -5.9], "from_tunnel_nine": [23.0, 0, -6.4]},
        "extra_interiors": ["moot"],
        # Penjaga Kacamata dan Skrit menatap rombongan Raiden di gerbang (4.4.1).
        "npcs_face_party": True,
        "story": [
            # Pintu cabang dungeon (`ch4_branch_layout.py`): terkunci dari dalam sampai palangnya diangkat dari sana.
            {"kind": "door", "name": "DoorBranch", "target": "res://scenes/world/chapter4/GreyMineB4.tscn", "spawn": "from_town",
             "position": (0.3, 11.0), "required_flag": "ch4_grey_mine_exit_open",
             "blocked_by_flag": "ch4_cannon_damaged"},
            {"kind": "inspect", "name": "DoorBranchLocked", "dialogue_id": "inspect_ch4_burrowdeep_hatch_locked", "position": (0.3, 11.0),
             "blocked_by_flag": "ch4_grey_mine_exit_open"},
            {"kind": "inspect", "name": "DoorBranchSealed", "dialogue_id": "inspect_ch4_burrowdeep_hatch_sealed",
             "position": (0.3, 11.0), "required_flag": "ch4_cannon_damaged"},
            # Pemeran 4.4.1 di depan gerbang timur (`from_world` 25,4, 2,6): sudah berdiri sejak peta dimuat, lalu
            # berjalan pergi ke luar tepi kiri layar. Skrit masih punya NPC di pasar dan Squint di rumahnya,
            # tetapi keduanya jauh dari layar ini, dan `trigger_condition` yang sekali jalan mencegah mereka kembar.
            # Jangan digeser ke z 3,7 atau lebih: di sana mereka tertutup atap rumah juru masak yang memudar.
            {"kind": "actor", "name": "GogglerGate", "npc_id": "npc_ch4_burrowdeep_goggler",
             "dialogue_id": "ch4_s4_01_burrowdeep_gate", "position": (22.9, 2.6), "on_stage": True,
             "exit_offset": (-9.5, 0.0, 0.0), "leaves": True, "facing": "right"},
            {"kind": "actor", "name": "SkritGate", "npc_id": "char_ch4_skrit",
             "dialogue_id": "ch4_s4_01_burrowdeep_gate", "position": (21.9, 1.5), "on_stage": True,
             "exit_offset": (-9.0, 0.0, 0.0), "leaves": True, "facing": "right", "move_speed": 5.5},
            {"kind": "trigger", "name": "GateTrigger", "dialogue_id": "ch4_s4_01_burrowdeep_gate", "position": (0.0, -20.0)},
            # 4.4.6 di gerbang barat (`from_mine` -27,4, 2,6): areanya memuat titik tibanya, jadi dialognya langsung mulai.
            # Bukan `triggers_on_map_entered`, supaya setelah "Siapkan dulu" ia tidak terulang di tiap pintu kota, jauh
            # dari Kepala Lorong. Ia menunggu di sana sampai War Battle dimenangkan dan bisa diajak bicara untuk memulai.
            {"kind": "area", "name": "ExodusTrigger", "dialogue_id": "ch4_s4_06_exodus_tunnels", "position": (-26.6, 2.6),
             "size": (4.0, 4.0)},
            {"kind": "npc", "name": "ForemanExodus", "npc_id": "npc_ch4_burrowdeep_foreman", "position": (-24.8, 3.0),
             "dialogue_ids": ["ch4_s4_06_exodus_tunnels"], "facing": "left", "required_flag": "ch4_cannon_damaged",
             "blocked_by_flag": "ch4_mine_war_won"},
            # 4.4.6b setelah menang: Kepala Lorong masih di tempat yang sama, Ren naik bersama pengungsi.
            {"kind": "actor", "name": "ForemanSealed", "npc_id": "npc_ch4_burrowdeep_foreman",
             "dialogue_id": "ch4_s4_06b_sealed", "position": (-24.8, 3.0), "on_stage": True,
             "exit_offset": (9.5, 0.0, 0.0), "leaves": True, "facing": "left"},
            {"kind": "actor", "name": "RenSealed", "npc_id": "npc_ch3_ren",
             "dialogue_id": "ch4_s4_06b_sealed", "position": (-23.5, 1.8), "on_stage": True,
             "exit_offset": (9.5, 0.0, 0.0), "leaves": True, "facing": "left"},
            {"kind": "door", "name": "DoorMoot", "target": "res://scenes/world/chapter4/interiors/BurrowdeepMoot.tscn",
             "position": (5.0, -6.9)},
            {"kind": "recruit", "name": "Corvina", "npc_id": "char_ch4_corvina", "position": (-9.0, 16.9),
             "dialogue_ids": ["ch4_s4_02_gravel_market"], "required_flag": "ch4_burrowdeep_arrived"},
            # Sub-story Skrit (missable, terkunci saat `ch4_mine_sealed`).
            {"kind": "recruit", "name": "Skrit", "npc_id": "char_ch4_skrit", "position": (20.6, 16.6),
             "dialogue_ids": ["ch4_sub_skrit_done", "ch4_sub_skrit_01_market"], "required_flag": "ch4_sub_skrit_open"},
            {"kind": "door", "name": "DoorTunnelNine", "target": "res://scenes/world/chapter4/BurrowdeepTunnelNine.tscn",
             "spawn": "from_east", "position": (23.0, -7.4), "required_flag": "ch4_sub_skrit_open",
             "blocked_by_flag": "ch4_mine_sealed"},
            {"kind": "inspect", "name": "TunnelNineSealed", "dialogue_id": "inspect_ch4_tunnel_nine_sealed",
             "position": (23.0, -7.4), "required_flag": "ch4_mine_sealed"},
        ],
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
        "decor": [("Windmill", 24.0, -9.0, 0, 0.8), ("Furnace", -27.2, 10.4, 0, 1.0), ("Crystal", -9.0, 5.8, 0, 0.8),
                  ("Crystal", 9.0, 5.8, 30, 0.8), ("Sack", 16.0, 16.2, 0, 1.0), ("Sack", 16.8, 16.4, 30, 1.0),
                  ("Crate", 19.5, 16.3, 0, 1.0), ("Crate", 21.0, 16.3, 15, 1.0), ("Crate", 22.5, 16.3, 0, 1.0)],
        # Tahap 5: Amara direkrut di adegan kedatangan (cadangannya di depan kuil, `VillageHall`); sub-story Aurel
        # (missable, terkunci saat `ch4_dawnspire_march`): Aurel di tungku kaca barat, tiga peti matahari di
        # gudang garam timur, yang asli di tengah. Tungkunya di ujung barat jalan selatan, bukan di dermaga: di sana
        # ia dan Aurel tertutup pagar dermaga.
        "npcs_face_party": True,
        "story": [
            # Pemeran 4.5.1 sudah berdiri sejak peta dimuat. Dialognya mulai di pintu mana pun pemain tiba, jadi ada
            # satu susunan di gerbang timur (`from_world`) dan satu di dermaga (`from_harbor`); yang jauh dibuang.
            *[{"kind": "actor", "name": name + suffix, "npc_id": npc_id, "dialogue_id": "ch4_s5_01_salt_terraces",
               "position": (x + dx, z + dz), "on_stage": True, "facing": "right", "entrance_radius": 9.0,
               "exit_offset": (-9.5, 0.0, 0.0) if leaves else (0.0, 0.0, 0.0), "leaves": leaves}
              for suffix, x, z in (("Gate", 25.4, 2.6), ("Harbor", -4.0, 14.6))
              for name, npc_id, dx, dz, leaves in (("Lensgrinder", "npc_ch4_sunscar_lensgrinder", -3.5, -1.0, True),
                                                   ("Amara", "char_ch4_amara", -2.6, 0.2, False))],
            {"kind": "trigger", "name": "SunTrigger", "dialogue_id": "ch4_s5_01_salt_terraces", "position": (0.0, -20.0)},
            {"kind": "recruit", "name": "Amara", "npc_id": "char_ch4_amara", "position": (-4.0, -5.6),
             "dialogue_ids": ["ch4_join_amara"], "required_flag": "ch4_sunscar_arrived"},
            {"kind": "recruit", "name": "Aurel", "npc_id": "char_ch4_aurel", "position": (-25.6, 12.4),
             "dialogue_ids": ["ch4_sub_aurel_done", "ch4_sub_aurel_01_furnace"], "required_flag": "ch4_sub_aurel_open"},
            {"kind": "inspect", "name": "FurnaceCold", "dialogue_id": "inspect_ch4_aurel_furnace_cold",
             "position": (-27.2, 12.2), "required_flag": "ch4_sub_aurel_locked"},
            {"kind": "inspect", "name": "SunCrate1", "dialogue_id": "inspect_ch4_aurel_crate_warm", "position": (19.5, 15.1),
             "required_flag": "ch4_sub_aurel_open", "blocked_by_flag": "ch4_sub_aurel_active"},
            {"kind": "inspect", "name": "SunCrate2", "dialogue_id": "ch4_sub_aurel_02_crate", "position": (21.0, 15.1),
             "required_flag": "ch4_sub_aurel_open", "blocked_by_flag": "ch4_sub_aurel_active"},
            {"kind": "inspect", "name": "SunCrate3", "dialogue_id": "inspect_ch4_aurel_crate_warm", "position": (22.5, 15.1),
             "required_flag": "ch4_sub_aurel_open", "blocked_by_flag": "ch4_sub_aurel_active"},
        ],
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
                  ("Lamp", -9.0, 5.0, 0, 1.0), ("Lamp", 9.0, 5.0, 0, 1.0), ("Well", 6.0, 16.4, 0, 1.0),
                  ("StoneDoorway", 19.0, -8.8, 0, 1.0)],
        # Tahap 5: Aldric di pos gerbang dalam (depan benteng selatan), balai Dewan (`DawnspireBastionCouncil.tscn`) di
        # balai kota landmark, dan gerbang barat ke Tujuh Menara (`SevenTowers1-6.tscn`) sejak `ch4_dawnspire_march`.
        "west_exit": {"target": "res://scenes/world/chapter4/SevenTowers1.tscn", "spawn": "from_east",
                      "flag": "ch4_dawnspire_march", "inspect": "inspect_ch4_tower_gate_closed", "barricade": True},
        "extra_spawns": {"from_council": [5.0, 0, -5.9], "from_towers": [-27.4, 0, 2.6]},
        "extra_interiors": ["council"],
        "npcs_face_party": True,
        "story": [
            # Pintu cabang dungeon (`ch4_branch_layout.py`): terkunci dari dalam sampai palangnya diangkat dari sana.
            {"kind": "door", "name": "DoorBranch", "target": "res://scenes/world/chapter4/SevenTowersB4.tscn", "spawn": "from_town",
             "position": (19.0, -7.6), "required_flag": "ch4_seven_towers_exit_open"},
            {"kind": "inspect", "name": "DoorBranchLocked", "dialogue_id": "inspect_ch4_dawnspire_court_door_locked", "position": (19.0, -7.6),
             "blocked_by_flag": "ch4_seven_towers_exit_open"},
            # 4.5.2 di gerbang timur: Penjaga Bastion (`npcs.json`) sudah berjaga, Aldric berjalan turun dari kota lalu
            # kembali ke posnya. Jangan memasang NPC Aldric lain sebelum `ch4_regent_order_seen`, supaya tidak kembar.
            {"kind": "actor", "name": "AldricGate", "npc_id": "char_ch4_aldric", "dialogue_id": "ch4_s5_02_bastion_gate",
             "position": (22.6, 2.3), "enter_node_id": "l01", "enter_offset": (-7.0, 0.0, 0.0),
             "exit_offset": (-9.5, 0.0, 0.0), "leaves": True, "facing": "right"},
            # 4.5.3 di jalan sebelah timur benteng selatan; tepat di depan benteng, pemerannya tertutup temboknya
            # dan bayangannya. Percival menyelinap dari sisi benteng.
            {"kind": "actor", "name": "PercivalSneak", "npc_id": "char_ch4_percival", "dialogue_id": "ch4_s5_03_aldric_choice",
             "position": (2.3, 14.6), "enter_node_id": "p01", "enter_offset": (-3.0, 0.0, 1.9), "facing": "up"},
            {"kind": "trigger", "name": "GateTrigger", "dialogue_id": "ch4_s5_02_bastion_gate", "position": (0.0, -20.0)},
            {"kind": "trigger", "name": "DawnTrigger", "dialogue_id": "ch4_s5_06_dawn_over_east", "position": (3.0, -20.0)},
            # Simpanan yang menamatkan epilog sebelum layar akhir Chapter 4 ada.
            {"kind": "trigger", "name": "ChapterEndTrigger", "dialogue_id": "ch4_s5_06c_chapter_end", "position": (3.4, -20.0)},
            # 4.5.6b di gerbang barat (`return_spawn_id` War Battle), sudah menunggu saat peta dimuat setelah menang.
            # Yumi punya pemeran sendiri karena bisa sedang di cadangan atau bar; Cassian (Guest) dari PartyStage.
            {"kind": "actor", "name": "MargravineDawn", "npc_id": "npc_ch4_margravine_isadora",
             "dialogue_id": "ch4_s5_06b_epilogue", "position": (-25.1, 1.5), "on_stage": True,
             "exit_offset": (8.0, 0.0, 0.0), "leaves": True, "move_speed": 2.5, "facing": "left"},
            {"kind": "actor", "name": "RenDawn", "npc_id": "npc_ch3_ren", "dialogue_id": "ch4_s5_06b_epilogue",
             "position": (-24.0, 2.8), "on_stage": True, "exit_offset": (8.0, 0.0, 0.0), "leaves": True, "facing": "left"},
            {"kind": "actor", "name": "YumiDawn", "npc_id": "char_02", "dialogue_id": "ch4_s5_06b_epilogue",
             "position": (-26.8, 1.4), "on_stage": True, "facing": "right"},
            {"kind": "recruit", "name": "Aldric", "npc_id": "char_ch4_aldric", "position": (3.4, 14.0),
             "dialogue_ids": ["ch4_s5_03_aldric_choice"], "required_flag": "ch4_regent_order_seen"},
            {"kind": "door", "name": "DoorCouncil", "target": "res://scenes/world/chapter4/interiors/DawnspireBastionCouncil.tscn",
             "position": (5.0, -6.9)},
        ],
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
    "home": [("Hearth", -2.1, -2.6, 0), ("Bed", -3.8, -1.7, 0), ("Table", -2.8, 1.2, 0), ("Stool", -1.892, 1.2, 0),
             ("Barrel", 4.0, 0.9, 0)],
}
# Inn dengan meja tamu: pengunjung duduk di kursi menghadap kamera (lihat towns.{map_id}_inn di ambient_npcs.json).
INN_TABLE = (-2.6, 1.7)
INN_CHAIRS = [(-3.2, 1.101), (-2.0, 1.101)]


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
    spawns.update(data.get("extra_spawns", {}))
    return spawns


def interior_path(town, kind, home=""):
    name = TOWNS[town]["scene"] + (home.title() + "Home" if kind == "home" else SUFFIX[kind])
    return f"res://scenes/world/chapter4/interiors/{name}.tscn", name


def interior_map_id(town, kind, home=""):
    base = TOWNS[town]["map_id"]
    return f"{base}_{home}_home" if kind == "home" else f"{base}_{kind}"


FACING = {"down": 0, "left": 2, "up": 4, "right": 6}


def story_nodes(s, entries, actors, story):
    """Node cerita (rekrutan, tokoh, benda yang diperiksa, pemicu, pintu), syaratnya lewat flag.

    `kind`: `recruit` (RecruitableNPC), `npc` (NPC.tscn, `npc_id` boleh ID monster atau karakter),
    `inspect` (Inspectable, `prop` opsional), `glow` (lampu menurut flag), `trigger` (StoryTrigger yang berjalan saat peta dimuat), `door` (DoorPortal3D).
    """
    for entry in entries:
        x, z = entry.get("position", (0.0, -40.0))
        flags = {key: f'"{entry[key]}"' for key in ("required_flag", "blocked_by_flag") if entry.get(key)}
        kind = entry["kind"]
        if kind in ("recruit", "npc"):
            extra = dict(flags)
            if kind == "recruit":
                extra["script"] = s.res("Script", "res://scripts/world/RecruitableNPC.gd")
            if entry.get("dialogue_ids"):
                ids = ", ".join(f'"{d}"' for d in entry["dialogue_ids"])
                extra["dialogue_ids"] = f"Array[String]([{ids}])"
            if entry.get("facing"):
                extra["facing"] = FACING[entry["facing"]]
            s.node(f'[node name="{entry["name"]}" parent="{actors}" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
                   transform=xf(x, 0, z), npc_id=f'"{entry["npc_id"]}"', **extra)
        elif kind == "inspect":
            s.node(f'[node name="{entry["name"]}" parent="{story}" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
                   transform=xf(x, 0, z), dialogue_id=f'"{entry["dialogue_id"]}"', **flags)
            if entry.get("prop"):
                # Bendanya ikut muncul dan hilang (beserta tabrakannya) bersama titik periksanya.
                name, dx, dz, yaw, scale = entry["prop"]
                prop(s, "Prop", P + name + ".tscn", dx, dz, yaw, scale, parent=f"{story}/{entry['name']}")
        elif kind == "glow":
            # Cahaya yang menyala menurut flag, mis. suar yang sudah lurus.
            s.node(f'[node name="{entry["name"]}" type="Node3D" parent="{story}"]', transform=xf(x, 0, z),
                   script=s.res("Script", "res://scripts/world/FlagVisibility.gd"), **flags)
            s.node(f'[node name="Light" type="OmniLight3D" parent="{story}/{entry["name"]}"]',
                   transform=xf(0, entry["height"], 0), light_color=entry["color"], light_energy=entry["energy"],
                   omni_range=entry["range"])
        elif kind == "door":
            s.node(f'[node name="{entry["name"]}" parent="{story}" instance={s.res("PackedScene", "res://scenes/world/DoorPortal3D.tscn")}]',
                   transform=xf(x, 0, z), target_scene_path=f'"{entry["target"]}"', spawn_id=f'"{entry.get("spawn", "")}"',
                   **flags)
        elif kind == "trigger":
            # Area kecil jauh dari jalan: hanya `triggers_on_map_entered`; syarat dan penjaga di `trigger_condition`.
            shape = s.sub("BoxShape3D", f"{entry['name']}Shape", size="Vector3(0.2, 2, 0.2)")
            s.node(f'[node name="{entry["name"]}" type="Area3D" parent="{story}"]', transform=xf(x, 0, z),
                   collision_layer=0, monitorable="false",
                   script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
                   dialogue_id=f'"{entry["dialogue_id"]}"', triggers_on_map_entered="true")
            s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="{story}/{entry["name"]}"]',
                   transform=xf(0, 1, 0), shape=shape)
        elif kind == "area":
            # Pemicu yang dilewati pemain; `size` = (lebar x, dalam z).
            w, d = entry["size"]
            shape = s.sub("BoxShape3D", f"{entry['name']}Shape", size=f"Vector3({w}, 2, {d})")
            s.node(f'[node name="{entry["name"]}" type="Area3D" parent="{story}"]', transform=xf(x, 0, z),
                   collision_layer=0, monitorable="false",
                   script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
                   dialogue_id=f'"{entry["dialogue_id"]}"')
            s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="{story}/{entry["name"]}"]',
                   transform=xf(0, 1, 0), shape=shape)
        elif kind == "actor":
            # DialogueActor: hanya tampil selama `dialogue_id`, masuk dari `enter_offset` pada `enter_node_id`
            # lalu pergi ke `exit_offset` dan hilang. Dengan `on_stage` ia sudah berdiri di tempatnya sejak peta
            # dimuat (selama dialognya masih bisa dimulai). Dialognya sekali jalan, jadi tidak kembar.
            ex, ey, ez = entry.get("enter_offset", (0.0, 0.0, 0.0))
            gx, gy, gz = entry.get("exit_offset", (0.0, 0.0, 0.0))
            s.node(f'[node name="{entry["name"]}" parent="{actors}" instance={s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")}]',
                   transform=xf(x, 0, z), npc_id=f'"{entry["npc_id"]}"', dialogue_id=f'"{entry["dialogue_id"]}"',
                   enter_node_id=f'"{entry.get("enter_node_id", "")}"',
                   enter_offset=f"Vector3({ex}, {ey}, {ez})", exit_offset=f"Vector3({gx}, {gy}, {gz})",
                   leaves_after_dialogue="true" if entry.get("leaves") else "false",
                   brake_distance=entry.get("brake_distance", 0.6), move_speed=entry.get("move_speed", 4.5),
                   facing=FACING[entry.get("facing", "down")],
                   **({"starts_on_stage": "true"} if entry.get("on_stage") else {}),
                   **({"waiting_line": f'"{entry["waiting_line"]}"'} if entry.get("waiting_line") else {}),
                   **({"entrance_radius": entry["entrance_radius"]} if entry.get("entrance_radius") else {}))
        elif kind == "prop":
            prop(s, entry["name"], P + entry["prop"] + ".tscn", x, z, entry.get("yaw", 0.0), entry.get("scale", 1.0),
                 parent=actors if actors != "Actors" else "Props")
        else:
            raise ValueError(kind)


def _town_story(town):
    """Node cerita kota opsional (`ch4_town_*`): tiap langkah satu titik periksa yang hilang begitu selesai.

    Pemberi ceritanya warga yang sudah berdiri di jalan (`dialogues` di npcs.json), jadi tidak ada pemicu otomatis
    dan tidak ada yang menghalangi cerita utama.
    """
    p = f"ch4_town_{town}"

    def step(name, dialogue, position, after, until, prop_=None):
        entry = {"kind": "inspect", "name": name, "dialogue_id": dialogue, "position": position,
                 "required_flag": after, "blocked_by_flag": until}
        return {**entry, "prop": prop_} if prop_ else entry

    def cast(name, npc_id, dialogue, position, offset, **extra):
        return {"kind": "actor", "name": name, "npc_id": npc_id, "dialogue_id": dialogue, "position": position,
                "enter_node_id": "start", "enter_offset": (offset[0], 0.0, offset[1]),
                "exit_offset": (offset[0], 0.0, offset[1]), "leaves": True, **extra}

    if town == "hollow":
        return [
            step("SeedLogPile", f"{p}_seed_1", (-26.0, -7.6), f"{p}_started", f"{p}_seed_1", ("Sack", -0.2, -0.9, 20, 1.0)),
            step("SeedOldTree", f"{p}_seed_2", (8.4, 15.4), f"{p}_started", f"{p}_seed_2", ("Sack", 0.0, -0.9, 0, 1.0)),
            step("SeedFallenLog", f"{p}_seed_3", (22.0, 16.4), f"{p}_started", f"{p}_scarecrows_beaten",
                 ("Sack", 0.2, -0.9, 0, 1.0)),
            cast("MarlowGranary", "char_ch4_marlow", f"{p}_01_granary", (-4.9, 5.2), (8.5, -1.8), enter_node_id="l01"),
            cast("MarlowRain", "char_ch4_marlow", f"{p}_02_first_rain", (-4.9, 5.2), (8.5, -1.8)),
        ]
    if town == "brineport":
        return [
            step("SmugglerLantern", f"{p}_02_lantern", (-24.0, 15.4), f"{p}_started", f"{p}_lantern_read",
                 ("PaperLantern", 0.0, -0.8, 0, 1.0)),
            {"kind": "inspect", "name": "GuardedLantern", "dialogue_id": f"inspect_{p}_lantern", "position": (-24.0, 15.4),
             "required_flag": f"{p}_lantern_read", "prop": ("PaperLantern", 0.0, -0.8, 0, 1.0)},
            step("SmugglerCrate", f"{p}_03_signal", (22.4, 15.2), f"{p}_lantern_read", f"{p}_smugglers_beaten",
                 ("Crate", 1.2, 0.2, 10, 1.0)),
            cast("Smuggler", "npc_ch4_howlfen_siege_soldier", f"{p}_03_signal", (20.4, 15.0), (-8.0, 0.0),
                 enter_node_id="right", facing="right"),
            # Kapten Ilse keluar dari toko Rune-nya (pintu di 4,4, -7,6) menyeberangi jalan utama.
            cast("IlseCaptains", "npc_ch4_brineport_rune_seller", f"{p}_04_captains", (3.2, 5.6), (1.2, -9.0)),
        ]
    if town == "howlfen":
        return [step(name, f"{p}_stone_{n}", position, f"{p}_started", f"{p}_stone_3", ("Rock", dx, dz, n * 80, 0.7))
                for n, (name, position, dx, dz) in enumerate((("StoneFog", (-9.0, 16.6), 0.0, 1.0),
                                                              ("StoneMoon", (6.4, 16.6), 0.0, 1.0),
                                                              ("StoneWater", (18.6, 16.6), 0.0, 1.0)), start=1)] + [
            # Thane datang dari rumahnya di jalan selatan (pintu di 11,7, 11).
            cast("ThaneSong", "npc_ch4_howlfen_drummer", f"{p}_02_fog_song", (4.4, 13.6), (7.0, -1.2), facing="left"),
        ]
    if town == "burrowdeep":
        return [
            step("DrillCart", f"{p}_piece_1", (-18.0, 16.6), f"{p}_started", f"{p}_piece_1"),
            step("DrillOre", f"{p}_piece_2", (-25.0, 16.0), f"{p}_started", f"{p}_piece_2"),
            step("DrillStall", f"{p}_piece_3", (24.0, 16.2), f"{p}_started", f"{p}_foremen_beaten"),
        ]
    if town == "sunscar":
        return [
            step("BeaconLandMark", f"{p}_mark_land", (-10.3, 5.9), f"{p}_started", f"{p}_mark_land"),
            step("BeaconSeaMark", f"{p}_mark_sea", (14.4, 15.4), f"{p}_started", f"{p}_mark_sea"),
            {"kind": "prop", "name": "BeaconStand", "prop": "RuneStand", "position": (21.4, -6.6)},
            step("BeaconLens", f"{p}_02_windpeak", (21.4, -5.6), f"{p}_ready", f"{p}_lit"),
            {"kind": "inspect", "name": "BeaconLit", "dialogue_id": f"inspect_{p}_beacon", "position": (21.4, -5.6),
             "required_flag": f"{p}_lit"},
            {"kind": "glow", "name": "BeaconGlow", "position": (21.4, -6.2), "required_flag": f"{p}_lit", "height": 2.0,
             "color": "Color(1, 0.86, 0.56, 1)", "energy": 2.4, "range": 7.0},
            cast("PrismBeacon", "npc_ch4_sunscar_lensgrinder", f"{p}_02_windpeak", (19.6, -5.0), (-7.0, 0.0),
                 enter_node_id="l01", facing="right"),
        ]
    if town == "dawnspire":
        accord = f"{p}_02_dawn_accord"
        return [
            step("NamesWell", f"{p}_names_1", (6.0, 14.7), f"{p}_started", f"{p}_names_1"),
            step("NamesTower", f"{p}_names_2", (-24.0, 15.2), f"{p}_started", f"{p}_names_2"),
            step("NamesLamp", f"{p}_names_3", (9.0, 5.9), f"{p}_started", f"{p}_names_3"),
            {"kind": "prop", "name": "NameWall1", "prop": "StoneWall", "position": (20.6, 15.6)},
            {"kind": "prop", "name": "NameWall2", "prop": "StoneWall", "position": (24.6, 15.6)},
            step("WallBlank", f"inspect_{p}_wall_blank", (22.6, 16.8), "ch4_completed", f"{p}_ready"),
            step("WallAccord", accord, (22.6, 16.8), f"{p}_ready", f"{p}_done"),
            {"kind": "inspect", "name": "WallNames", "dialogue_id": f"inspect_{p}_wall", "position": (22.6, 16.8),
             "required_flag": f"{p}_done"},
            {"kind": "glow", "name": "WallGlow", "position": (22.6, 17.4), "required_flag": f"{p}_done", "height": 1.8,
             "color": "Color(1, 0.84, 0.6, 1)", "energy": 1.6, "range": 6.0},
            # Wakil tujuh kota sudah menunggu di dinding sejak semua nama terkumpul. Kapten Ilse pergi ke arah kamera
            # karena gambar menyampingnya belum ada.
        ] + [{"kind": "actor", "name": name, "npc_id": npc_id, "dialogue_id": accord, "position": position,
              "on_stage": True, "exit_offset": exit_offset, "leaves": True, "facing": "up",
              "waiting_line": line}
             for name, npc_id, position, exit_offset, line in (
            ("AccordMargravine", "npc_ch4_margravine_isadora", (20.7, 17.0), (-8.0, 0.0, 0.0),
             "Semua wakil sudah datang. Periksalah dinding nama itu kalau kau sudah siap."),
            ("AccordFord", "npc_ch4_eastwatch_ford_raftman", (19.4, 17.8), (-8.0, 0.0, 0.0),
             "Aku membawa catatan nama dari Eastwatch. Kita mulai begitu kau memeriksa dindingnya."),
            ("AccordHollow", "npc_ch4_hollow_elder", (20.3, 18.8), (-8.0, 0.0, 0.0),
             "Hollow juga ingin menulis nama di sini. Silakan mulai dari dindingnya."),
            ("AccordBrineport", "npc_ch4_brineport_rune_seller", (21.7, 19.3), (0.0, 0.0, 3.0),
             "Serikat Nakhoda mengirimku membawa cap yang asli. Aku siap menandatangani."),
            ("AccordHowlfen", "npc_ch4_howlfen_fenris", (23.5, 19.3), (-10.0, 0.0, 0.0),
             "Klan kami datang untuk mengenang yang hilang. Kami menunggumu di dinding ini."),
            ("AccordBurrowdeep", "npc_ch4_burrowdeep_skitter", (24.9, 18.8), (-11.0, 0.0, 0.0),
             "Tujuh kota, tujuh wakil! Sudah kuhitung, semuanya lengkap!"),
            ("AccordSunscar", "npc_ch4_sunscar_lensgrinder", (25.8, 17.8), (-12.0, 0.0, 0.0),
             "Perjalanan dari Sunscar cukup jauh. Aku senang bisa ikut menulis nama di sini."))]
    return []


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
    # `"exit": None`: kota tanpa gerbang timur, jalan keluarnya dipasang sendiri (lift Deepanvil).
    closed = data.get("exit", ()) is None
    if data.get("west_exit"):
        west_sides = [("WestSouth", f"{WEST}, {south}, {WEST}, {gate_high}", piece, piece_length, 2.4),
                      ("WestNorth", f"{WEST}, {gate_low}, {WEST}, {NORTH}", piece, piece_length, 2.4)]
    else:
        west_sides = [("West", f"{WEST}, {south}, {WEST}, {NORTH}", piece, piece_length, 2.4)]
    sides = west_sides + [
             ("North", f"{WEST}, {NORTH}, {EAST}, {NORTH}", piece, piece_length, 2.4),
             *([("East", f"{EAST}, {NORTH}, {EAST}, {south}", piece, piece_length, 2.4)] if closed else
               [("EastNorth", f"{EAST}, {NORTH}, {EAST}, {gate_low}", piece, piece_length, 2.4),
                ("EastSouth", f"{EAST}, {gate_high}, {EAST}, {south}", piece, piece_length, 2.4)])]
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

    # Gerbang barat ke dungeon (Howlfen): kabut (`FlagBarrier`) menutupnya sampai `flag` menyala.
    west = data.get("west_exit")
    if west:
        fog = s.sub("BoxShape3D", "WestFogShape", size="Vector3(0.8, 3, 4)")
        s.node('[node name="WestFog" type="StaticBody3D" parent="Story"]', transform=xf(WEST + 0.6, 0, MAIN_STREET_Z),
               script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{west["flag"]}"')
        s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/WestFog"]',
               transform=xf(0, 1.5, 0), shape=fog)
        if west.get("barricade"):
            prop(s, "Bar1", P + "Barricade.tscn", 0, -1.0, 90, parent="Story/WestFog")
            prop(s, "Bar2", P + "Barricade.tscn", 0, 1.0, 90, parent="Story/WestFog")
        else:
            prop(s, "FogVeil", P + "FogWallNight.tscn", 0, 0, 90, 0.5, parent="Story/WestFog")
        if west.get("closed_by"):
            # Runtuhan yang menutup gerbang lagi sejak `closed_by`.
            rubble = s.sub("BoxShape3D", "WestRubbleShape", size="Vector3(0.8, 3, 4)")
            s.node('[node name="WestRubble" type="StaticBody3D" parent="Story"]', transform=xf(WEST + 0.6, 0, MAIN_STREET_Z),
                   script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), required_flag=f'"{west["closed_by"]}"')
            s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/WestRubble"]',
                   transform=xf(0, 1.5, 0), shape=rubble)
            for n, (z, scale) in enumerate(((-1.2, 1.3), (0.2, 1.5), (1.4, 1.2))):
                prop(s, f"Rock{n + 1}", P + "Rock.tscn", 0, z, n * 70, scale, parent="Story/WestRubble")
            s.node(f'[node name="WestRubbleInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
                   transform=xf(WEST + 1.6, 0, MAIN_STREET_Z), dialogue_id=f'"{west["closed_inspect"]}"',
                   required_flag=f'"{west["closed_by"]}"')
        s.node(f'[node name="WestFogInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
               transform=xf(WEST + 1.6, 0, MAIN_STREET_Z), dialogue_id=f'"{west["inspect"]}"',
               blocked_by_flag=f'"{west["flag"]}"')
        west_shape = s.sub("BoxShape3D", "WestExitShape", size="Vector3(1, 2, 4)")
        s.node('[node name="WestExit" type="Area3D" parent="Story"]', transform=xf(WEST - 1.0, 0, MAIN_STREET_Z),
               collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
               target_scene_path=f'"{west["target"]}"', spawn_id=f'"{west["spawn"]}"', required_flag=f'"{west["flag"]}"',
               **({"blocked_by_flag": f'"{west["closed_by"]}"'} if west.get("closed_by") else {}))
        s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/WestExit"]',
               transform=xf(0, 1, 0), shape=west_shape)
    # Gerbang timur ke Peta Benua Timur.
    if not closed:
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
    story_nodes(s, data.get("story", []) + _town_story(town), "Actors", "Story")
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
        # `ActorFill` di tengah hampir habis di gerbang timur, tempat rombongan datang dan adegan 4.3.1.
        s.node('[node name="GateFill" type="OmniLight3D" parent="."]', transform=xf(EAST - 5.0, 3.5, MAIN_STREET_Z + 3.0),
               light_color="Color(0.75, 0.8, 1, 1)", light_energy=0.9, omni_range=10.0, light_cull_mask=2)
    facing_extra = {"npcs_face_party": "true"} if data.get("npcs_face_party") else {}
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")',
           **facing_extra)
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
    story_nodes(s, data.get("interior_story", {}).get(kind, []), ".", ".")
    return path, s


EXTRA_SUFFIX = {"guild_hall": "GuildHall", "customs": "Customs", "moot": "Moot", "council": "Council"}


def build_extra_interior(town, kind):
    """Interior cerita di luar deret baku: balai Serikat dan kantor bea (Brineport), balai musyawarah (Burrowdeep),
    dan balai Dewan Enam Kota (Dawnspire)."""
    data = TOWNS[town]
    s = Scene()
    name = data["scene"] + EXTRA_SUFFIX[kind]
    path = f"res://scenes/world/chapter4/interiors/{name}.tscn"
    interiors = "res://scenes/world/chapter4/interiors/"
    s.node(f'[node name="{name}" instance={s.res("PackedScene", "res://scenes/world/HouseInterior.tscn")}]',
           map_id=f'"{data["map_id"]}_{kind}"')
    chest = f'"{data["map_id"]}_{kind}"'
    if kind == "guild_hall":
        # Kursi ketua (Ondine) dan mimbar (Percival) di depan dinding belakang; bangku pedagang di depan pintu.
        prop(s, "Table", P + "TavernTable.tscn", 0.0, -2.3)
        for n, x in enumerate((-3.2, -2.2, 2.2, 3.2)):
            prop(s, f"Bench{n + 1}", P + "Chair.tscn", x, 0.8, 180)
        s.node('[node name="LootChest" parent="."]', transform=xf(-3.8, 0, -2.4), chest_id=chest, loot_table_id=chest)
        s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"res://scenes/world/chapter4/{data["scene"]}.tscn"',
               spawn_id='"from_guild_hall"')
        entries = [
            {"kind": "npc", "name": "Ondine", "npc_id": "boss_ch4_ondine_vass", "position": (-1.4, -1.6),
             "dialogue_ids": ["field_ch4_ondine_hall"], "blocked_by_flag": "ch4_guild_heard"},
            {"kind": "npc", "name": "Percival", "npc_id": "char_ch4_percival", "position": (1.2, -1.6),
             "dialogue_ids": ["field_ch4_percival_hall"], "blocked_by_flag": "ch4_guild_heard"},
            {"kind": "trigger", "name": "HearingTrigger", "dialogue_id": "ch4_s2_03_guild_hearing", "position": (0.0, -20.0)},
            {"kind": "inspect", "name": "CustomsDoorLocked", "dialogue_id": "inspect_ch4_customs_door_locked",
             "position": (3.6, -2.6), "blocked_by_flag": "ch4_guild_heard"},
            {"kind": "inspect", "name": "CustomsDoor", "dialogue_id": "field_ch4_customs_door",
             "position": (3.6, -2.6), "required_flag": "ch4_guild_heard"},
        ]
    elif kind == "council":
        # Meja Dewan: Regent di kursi ketua sampai `ch4_dawnspire_march`, enam kursi wakil, kas Dewan di pojok.
        prop(s, "Table", P + "FeastTable.tscn", 0.0, -1.0)
        for n, (x, z, yaw) in enumerate(((-2.4, -1.8, 90), (-2.4, -0.2, 90), (2.4, -1.8, 270), (2.4, -0.2, 270),
                                         (-1.0, 0.6, 180), (1.0, 0.6, 180))):
            prop(s, f"Seat{n + 1}", P + "Chair.tscn", x, z, yaw)
        s.node('[node name="LootChest" parent="."]', transform=xf(3.8, 0, -2.4), chest_id=chest, loot_table_id=chest)
        s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"res://scenes/world/chapter4/{data["scene"]}.tscn"',
               spawn_id='"from_council"')
        entries = [
            {"kind": "npc", "name": "Regent", "npc_id": "boss_ch4_regent_thorne", "position": (0.0, -2.6),
             "blocked_by_flag": "ch4_dawnspire_march"},
            # Saksi kota yang petarung bisa sedang di cadangan atau bar markas, jadi mereka punya pemeran sendiri;
            # saksi lain (spesialis markas) dimunculkan PartyStage.
            {"kind": "actor", "name": "FenrikWitness", "npc_id": "char_ch4_fenrik", "dialogue_id": "ch4_s5_04_six_cities",
             "position": (3.2, 1.0), "on_stage": True, "facing": "up"},
            {"kind": "actor", "name": "AmaraWitness", "npc_id": "char_ch4_amara", "dialogue_id": "ch4_s5_04_six_cities",
             "position": (-3.2, 1.0), "on_stage": True, "facing": "up"},
            {"kind": "trigger", "name": "CouncilTrigger", "dialogue_id": "ch4_s5_04_six_cities", "position": (0.0, -20.0)},
        ]
    elif kind == "moot":
        # Meja bundar musyawarah; Kepala Lorong dan Juru Hitung di belakangnya. Adegan 4.4.3 saat masuk.
        prop(s, "Table", P + "TavernTable.tscn", 0.0, -1.0)
        for n, (x, z, yaw) in enumerate(((-1.6, -1.0, 90), (1.6, -1.0, 270), (0.0, 0.4, 180))):
            prop(s, f"Stool{n + 1}", P + "Chair.tscn", x, z, yaw)
        prop(s, "Lantern", P + "Torch.tscn", -3.8, -2.6)
        s.node('[node name="LootChest" parent="."]', transform=xf(3.8, 0, -2.4), chest_id=chest, loot_table_id=chest)
        s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"res://scenes/world/chapter4/{data["scene"]}.tscn"',
               spawn_id='"from_moot"')
        entries = [
            # Selama 4.4.6 Kepala Lorong ada di gerbang barat (`ForemanExodus`), jadi kursinya di sini kosong.
            {"kind": "npc", "name": "Foreman", "npc_id": "npc_ch4_burrowdeep_foreman", "position": (-0.8, -2.4),
             "dialogue_ids": ["field_ch4_burrow_foreman"], "blocked_by_flag": "ch4_cannon_damaged"},
            {"kind": "npc", "name": "ForemanReturned", "npc_id": "npc_ch4_burrowdeep_foreman", "position": (-0.8, -2.4),
             "dialogue_ids": ["field_ch4_burrow_foreman"], "required_flag": "ch4_mine_sealed"},
            {"kind": "npc", "name": "TallyClerk", "npc_id": "npc_ch4_burrowdeep_tallyclerk", "position": (1.2, -2.4),
             "dialogue_ids": ["field_ch4_burrow_tallyclerk"]},
            {"kind": "trigger", "name": "MootTrigger", "dialogue_id": "ch4_s4_03_burrow_moot", "position": (0.0, -20.0)},
        ]
    else:
        prop(s, "Desk", P + "DocumentDesk.tscn", 1.6, -2.5)
        prop(s, "Archive", P + "Shelf.tscn", -0.8, -2.7)
        # Kertasnya berketinggian meja (0,557), jadi selalu di atas DocumentDesk (permukaan 0,547).
        prop(s, "Papers", P + "ManifestPapers.tscn", 1.6, -2.45)
        hatch = s.sub("BoxMesh", "HatchMesh", material=s.res("Material", "res://assets/textures/mat_wood.tres"),
                      size="Vector3(1.1, 0.04, 1.1)")
        s.node('[node name="Hatch" type="MeshInstance3D" parent="."]', transform=xf(-3.0, 0.02, -2.2), mesh=hatch)
        s.node('[node name="LootChest" parent="."]', chest_id=chest, loot_table_id=chest)
        s.node('[node name="ExitDoor" parent="."]', target_scene_path=f'"{interiors}{data["scene"]}GuildHall.tscn"',
               spawn_id='"from_customs"')
        entries = [
            {"kind": "inspect", "name": "ArchiveCabinet", "dialogue_id": "ch4_s2_04_false_manifest",
             "position": (-0.8, -2.0), "blocked_by_flag": "ch4_manifest_compared"},
            {"kind": "inspect", "name": "ArchiveEmpty", "dialogue_id": "inspect_ch4_customs_archive",
             "position": (-0.8, -2.0), "required_flag": "ch4_manifest_compared"},
            {"kind": "inspect", "name": "HatchLocked", "dialogue_id": "inspect_ch4_salt_vault_hatch_locked",
             "position": (-3.0, -2.2), "blocked_by_flag": "ch4_manifest_compared"},
            {"kind": "inspect", "name": "VaultHatch", "dialogue_id": "field_ch4_salt_vault_hatch",
             "position": (-3.0, -2.2), "required_flag": "ch4_manifest_compared"},
        ]
    story_nodes(s, entries, ".", ".")
    return path, s


def all_interiors(town):
    data = TOWNS[town]
    result = [(kind, "") for _, kind in data["facilities"]]
    result += [("home", home) for home in data["homes"]]
    return result


if __name__ == "__main__":
    import ch4_looks
    import ch5_terrain
    INTERIORS.mkdir(parents=True, exist_ok=True)
    styled = ch4_looks.styled_towns()
    ch5_terrain.sync_heights(styled, styled)
    for town, data in styled.items():
        (OUT / f"{data['scene']}.tscn").write_text(ch4_looks.build(town, data), encoding="utf-8", newline="\n")
        print("TULIS", OUT / f"{data['scene']}.tscn")
        for kind, home in all_interiors(town):
            path, scene = build_interior(town, kind, home)
            (ROOT / path.replace("res://", "")).write_text(scene.text(), encoding="utf-8", newline="\n")
        for kind in data.get("extra_interiors", []):
            path, scene = build_extra_interior(town, kind)
            (ROOT / path.replace("res://", "")).write_text(scene.text(), encoding="utf-8", newline="\n")
    print("OK")
