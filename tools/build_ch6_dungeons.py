"""Membuat dungeon Chapter 6, enam layar berjalan ke timur ditambah dua cabang tiga layar, memakai kerangka
`build_ch4_dungeons.py` dan pembantu `build_ch5_dungeons.py`:
- Rumah Kaca Kelabu (`GrayGreenhouse1-6.tscn`, Sylvanveil): `A1`-`A3` Gudang Benih, `B1`-`B3` Lorong Pipa.
- Makam Penunggang (`RiderTomb1-6.tscn`, Vaelen): `A1`-`A3` Ruang Pelana, `B1`-`B3` Saluran Tua.
- Bengkel Dalam (`InnerWorkshop1-6.tscn`, Aethelgard): `A1`-`A3` Gudang Suku Cadang, `B1`-`B3` Saluran Pendingin.
Juga `VaelenBridge.tscn`, jembatan di luar ujung barat Vaelen, dan tiga menara suar cerita pembagian tim (`ForestBeacon`,
`HillBeacon`, `CoastBeacon`, masing-masing lima layar tanpa cabang), yang dimasuki dari Balairung (`squads.json`).

Jalankan dari root proyek, sesudah data peta layar utamanya ada: python tools/build_ch6_dungeons.py
Sesudahnya: godot --headless --path . -s tools/build_prop_details.gd
`spawns` dan data peta cabangnya ikut ditulis ke maps.json. Koordinat di sini koordinat ruang lurus (lihat `dungeon_bends.py`).
"""
import heapq
import json
import math
import random
import re

import build_ch4_dungeons as dungeon
import build_ch5_dungeons as south
import ch4_branch_layout as branch
import prop_spacing
from build_ch4_dungeons import P, ROAD_Z, boss_room, chest, decorate, prop, tidy, xf

ROOT = dungeon.ROOT
# Semua dungeon dimasuki dari World Map, di dekat kotanya (`WesternDungeons.tscn`). `chapter4` diganti saat ditulis.
WORLD = "res://scenes/world/chapter4/WorldMap.tscn"
GLASS_TABLE = "ch6_gray_greenhouse"

branch.BRANCHES["greenhouse"] = {
    "level": (33, 34), "encounter": "random_ch6_gray_greenhouse", "table": GLASS_TABLE,
    "titles": {"a": "Gudang Benih", "b": "Lorong Pipa"},
    "links": [
        ((1, -0.6), (2, "S"), {"door": "stone"}),
        ((2, -5.0), ("a1", "S"), {"door": "stone"}),
        (("a1", 3.0), ("a2", "S"), {"door": "stone"}),
        (("a1", "E"), ("a3", "W"), {}),
        ((3, 5.6), (4, "S"), {"door": "stone"}),
        ((3, -1.4), ("b1", "S"), {"door": "stone"}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch6_glass_vent_open", "inspect": "inspect_ch6_glass_shortcut_locked"}),
    ],
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "partitions": [(-3.0, -6.0, 0.2)],
               "props": [("PoisonBed", -6.6, -4.6, 0), ("Sack", 7.6, -4.6, 0), ("Sack", 8.8, -4.7, 40), ("Barrel", 11.0, 3.0, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -6.4, 0.2), (4.0, -1.4, 4.6)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.6, "inspect_ch6_glass_orders", "DocumentDesk"),
               "props": [("Sack", -11.4, -4.8, 0), ("Crate", 8.6, -4.8, 10), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch6_glass_lever", "ChainLift"),
               "props": [("PoisonBed", -10.6, 2.8, 0), ("Crate", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "partitions": [(-6.0, -1.8, 4.6)],
               "props": [("PoisonBed", -11.4, 3.0, 0), ("Barrel", 8.0, 3.2, 0), ("Barrel", 9.2, 3.3, 30)]},
        "b2": {"half": 16, "north": 6.4, "partitions": [(-6.0, -6.4, -0.2), (4.6, -1.4, 4.6)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.6, "inspect_ch6_glass_drawing", "Table"),
               "props": [("PoisonBed", 7.4, -4.8, 0), ("Sack", -11.0, 3.2, 80)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Sack", -4.6, -3.8, 0), ("Barrel", 7.6, -3.8, 0)]},
    },
}
dungeon.THEMES["greenhouse"] = {
    "scene": "GrayGreenhouse", "map": "sylvanveil_greenhouse", "land": "res://assets/textures/mat_dirt.tres",
    "base": "res://assets/textures/mat_grass_dark.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "GlassWall.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "dry": True,
    "env": ("Color(0.88, 0.94, 0.86, 1)", 1.05, "Color(0.6, 0.68, 0.64, 1)", "Color(0.26, 0.3, 0.29, 1)", "Color(0.5, 0.56, 0.52, 1)")}
dungeon.PARTITIONS["greenhouse"] = ("GlassWall", 2.0)
dungeon.PARTITION_THICKNESS["greenhouse"] = 0.5
dungeon.LAMPS["greenhouse"] = "Lamp.tscn"

# Kuali di layar 5: X dan warna asapnya. Penawarnya ada di dialog `field_ch6_kettle_*`.
KETTLES = (("red", -7.6), ("blue", -1.6), ("green", 4.4))
FOG_X = 11.0


def glass_screen(n, encounters=True):
    s = south.path_screen(n, encounters, "greenhouse", (WORLD, "sylvanveil_greenhouse"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    return s


def beds(s, places):
    """Petak bunga kelabu, `(x, z)`."""
    for i, (x, z) in enumerate(places, start=1):
        prop(s, f"Bed{i}", P + "PoisonBed.tscn", x, z)


def build_1():
    s = glass_screen(1)
    south.story_area(s, "InsideTrigger", -11.4, "ch6_s17_a_inside")
    beds(s, ((-6.4, -3.2), (4.4, -3.2), (7.4, 3.4)))
    decorate(s, random.Random(901), [("Barrel.tscn", 11.0, -3.4, 0), ("Sack.tscn", -2.0, 3.4, 20)])
    return s


def build_2():
    s = glass_screen(2)
    beds(s, ((3.6, -3.2), (-10.6, 3.4), (8.6, 3.4)))
    chest(s, 2, 14.0, -3.0, GLASS_TABLE)
    decorate(s, random.Random(902), [("Sack.tscn", 1.0, 3.4, 0)])
    return s


def build_3():
    s = glass_screen(3)
    beds(s, ((-7.0, -3.2), (11.0, 3.4), (-2.6, 3.4)))
    chest(s, 3, -13.0, -3.0, GLASS_TABLE)
    decorate(s, random.Random(903), [("Crate.tscn", 10.4, -3.4, 10)])
    return s


def build_4():
    s = glass_screen(4, False)
    beds(s, ((8.4, -3.2),))
    decorate(s, random.Random(904), [("Table.tscn", -6.4, -3.2, 0), ("Barrel.tscn", -4.4, -3.5, 0)])
    south.rest_fire(s, 0.0, "field_ch6_glass_campfire")
    return s


def build_5():
    """Tiga kuali berasap: tiap warna punya penawar sendiri (catatan di dinding barat), dan yang keliru menyalakan semuanya
    lagi. Setelah ketiganya padam kabut di pintu timur hilang. Tanpa pertarungan acak."""
    s = glass_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    visibility = s.res("Script", "res://scripts/world/FlagVisibility.gd")
    for key, x in KETTLES:
        off = f'"ch6_kettle_{key}_off"'
        prop(s, f"Kettle{key.title()}", P + "FumeKettle.tscn", x, -2.9)
        s.node(f'[node name="Fume{key.title()}" type="Node3D" parent="Story"]', transform=xf(x, 0, -2.9), script=visibility, blocked_by_flag=off)
        s.node(f'[node name="Smoke" parent="Story/Fume{key.title()}" instance={s.res("PackedScene", f"{P}Fume{key.title()}.tscn")}]')
        s.node(f'[node name="Pour{key.title()}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.7),
               dialogue_id=f'"field_ch6_kettle_{key}"', blocked_by_flag=off)
    gate = s.sub("BoxShape3D", "FogShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="FogGate" type="StaticBody3D" parent="Story"]', transform=xf(FOG_X, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch6_glass_fog_clear"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/FogGate"]', transform=xf(0, 1.5, 0), shape=gate)
    fume = s.res("PackedScene", P + "GrayFume.tscn")
    for i, z in enumerate((-3.0, 0.0, 3.0), start=1):
        s.node(f'[node name="Fume{i}" parent="Story/FogGate" instance={fume}]', transform=xf(0, 0, z))
    s.node(f'[node name="FogInspect" parent="Story" instance={inspect}]', transform=xf(FOG_X - 1.2, 0, ROAD_Z),
           dialogue_id='"inspect_ch6_glass_fog"', blocked_by_flag='"ch6_glass_fog_clear"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.0, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.0, 0, -2.4), dialogue_id='"field_ch6_glass_note"')
    chest(s, 5, 8.0, 3.0, GLASS_TABLE)
    return s


def build_6():
    s = glass_screen(6, False)
    beds(s, ((-8.6, -3.2), (-4.6, -3.2), (-0.6, -3.2)))
    boss_room(s, "boss_ch6_gray_bloom", 8.0, 2, "ch6_s17_boss_won", "ch6_s17_b_gray_bloom", "ch6_s17_b_gray_bloom")
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    # Varnok di samping bosnya, dan para tawanan di balik palang; semuanya pergi setelah story 17.
    for name, npc_id, x, z in (("Varnok", "npc_ch6_varnok", 6.2, 3.2), ("CaptiveA", "npc_ch6_grower", 12.6, -1.4), ("CaptiveB", "npc_refugee_child", 13.2, 0.4),
                               ("CaptiveC", "npc_ch6_grower", 12.8, 2.4)):
        s.node(f'[node name="{name}" parent="Actors" instance={npc}]', transform=xf(x, 0, z), npc_id=f'"{npc_id}"', facing=2,
               blocked_by_flag='"ch6_s17_done"')
    chest(s, 6, -11.0, 2.9, GLASS_TABLE)
    return s


PLAINS = "res://scenes/world/chapter4/VaelenPlains.tscn"
TOMB_TABLE = "ch6_rider_tomb"
branch.BRANCHES["tomb"] = {
    "level": (34, 35), "encounter": "random_ch6_rider_tomb", "table": TOMB_TABLE,
    "titles": {"a": "Ruang Pelana", "b": "Saluran Tua"},
    "links": [
        ((1, 2.0), ("a1", "S"), {}),
        (("a1", "E"), ("a2", "W"), {}),
        (("a2", "E"), ("a3", "W"), {}),
        ((1, 11.0), (2, "S"), {}),
        ((2, "W"), (3, "E"), {}),
        ((3, 6.0), (4, "S"), {}),
        ((4, 13.6), ("b1", "S"), {}),
        (("b1", 1.6), ("b2", "S"), {}),
        (("b1", "E"), ("b3", "W"), {}),
        (("a3", "E"), ("b2", "W"), {"lock": "ch6_tomb_lever_pulled", "inspect": "inspect_ch6_tomb_shortcut_locked"}),
    ],
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "partitions": [(-3.0, -6.0, 0.2)],
               "props": [("ArmorStand", -8.6, -4.6, 0), ("ArmorStand", 7.6, -4.6, 0), ("StoneCoffin", 11.0, 2.8, 90)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -6.4, 0.2), (4.0, -1.4, 4.6)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.6, "inspect_ch6_tomb_saddle", "Crate"),
               "props": [("ArmorStand", -11.4, -4.8, 0), ("HarvestBale", 8.6, -4.8, 10), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch6_tomb_lever", "ChainLift"),
               "props": [("StoneCoffin", -9.0, 2.8, 90), ("ArmorStand", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 9.0],
               "props": [("Barrel", -11.4, 3.0, 40), ("Sack", 0.0, 3.2, 0)]},
        "b2": {"half": 16, "north": 6.4, "channels": [3.0], "partitions": [(-6.0, -6.4, -0.2)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.6, "inspect_ch6_tomb_roll", "DocumentDesk"),
               "props": [("Crate", 8.0, -4.8, 0), ("Barrel", -11.0, 3.2, 80)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Sack", -4.6, -3.8, 0), ("Crate", 7.6, -3.8, 0)]},
    },
}
# Makam batu di bawah padang: lantai bata, dinding batu, obor, dan cahaya kebiruan.
dungeon.THEMES["tomb"] = {
    "scene": "RiderTomb", "map": "vaelen_tomb", "dry": True, "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(0.7, 0.82, 1, 1)", 0.8, "Color(0.56, 0.6, 0.74, 1)", "Color(0.04, 0.05, 0.09, 1)", "Color(0.18, 0.22, 0.32, 1)")}
dungeon.PARTITIONS["tomb"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["tomb"] = 0.7
dungeon.LAMPS["tomb"] = "Torch.tscn"
# Jembatan batu Vaelen di atas sungai: dermaga musuh di ujung barat, kota di timur.
dungeon.THEMES["vaelenbridge"] = {
    "scene": "VaelenBridge", "map": "vaelen_bridge", "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_stone_brick.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "Fence.tscn", "south": "Fence.tscn", "trees": "Rock.tscn", "cliff_offset": 0.0,
    "env": ("Color(0.78, 0.8, 0.86, 1)", 0.95, "Color(0.6, 0.63, 0.7, 1)", "Color(0.42, 0.45, 0.5, 1)", "Color(0.62, 0.65, 0.7, 1)")}

# Patung kuda di layar 5: X tiap patung. Arah yang benar ada di `field_ch6_tomb_note`.
STATUES = (("white", -7.6), ("black", -1.6), ("red", 4.4))
# Putaran patung menurut arahnya; meshnya menghadap ke timur.
STATUE_YAW = {"east": 0, "south": -90, "west": 180}
TOMB_GATE_X = 11.0
GRASS = "res://assets/textures/mat_grass.tres"


def tomb_screen(n, encounters=True):
    s = south.path_screen(n, encounters, "tomb", (WORLD, "vaelen_tomb"))
    dungeon.lamps(s, "Light", "Torch.tscn")
    south.actor_fill(s)
    return s


def coffins(s, places):
    for i, (x, z) in enumerate(places, start=1):
        prop(s, f"Bed{i}", P + "StoneCoffin.tscn", x, z, 90)


def build_tomb_1():
    s = tomb_screen(1)
    south.story_area(s, "InsideTrigger", -11.4, "ch6_s20_a_inside")
    coffins(s, ((4.4, -3.3), (8.6, 3.5)))
    decorate(s, random.Random(921), [("ArmorStand.tscn", -7.0, -3.5, 0), ("ArmorStand.tscn", -4.0, -3.5, 0)])
    return s


def build_tomb_2():
    s = tomb_screen(2)
    coffins(s, ((3.6, -3.3), (-10.0, 3.5)))
    chest(s, 2, 14.0, -3.0, TOMB_TABLE)
    decorate(s, random.Random(922), [("ArmorStand.tscn", 9.0, -3.5, 0)])
    return s


def build_tomb_3():
    s = tomb_screen(3)
    coffins(s, ((-7.0, -3.3), (10.0, 3.5)))
    chest(s, 3, -13.0, -3.0, TOMB_TABLE)
    decorate(s, random.Random(923), [("ArmorStand.tscn", -2.0, -3.5, 0)])
    return s


def build_tomb_4():
    s = tomb_screen(4, False)
    decorate(s, random.Random(924), [("Table.tscn", -5.4, -3.2, 0), ("ArmorStand.tscn", 6.0, -3.5, 0), ("ArmorStand.tscn", 8.0, -3.5, 0)])
    south.rest_fire(s, 0.0, "field_ch6_tomb_campfire")
    return s


def build_tomb_5():
    """Tiga patung kuda yang bisa diputar ke timur, selatan, atau barat menurut sumpah penunggang di papan sebelah barat.
    Jeruji timur terbuka begitu ketiganya benar. Tanpa pertarungan acak."""
    s = tomb_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    visibility = s.res("Script", "res://scripts/world/FlagVisibility.gd")
    for key, x in STATUES:
        name, scene = key.title(), s.res("PackedScene", f"{P}StoneHorse{key.title()}.tscn")
        poses = [("North", 90, {"blocked_by_flag": f'"ch6_horse_{key}_turned"'})]
        poses += [(way.title(), yaw, {"required_flag": f'"ch6_horse_{key}_{way}"'}) for way, yaw in STATUE_YAW.items()]
        for way, yaw, flags in poses:
            s.node(f'[node name="Statue{name}{way}" type="Node3D" parent="Story"]', transform=xf(x, 0, -2.9), script=visibility, **flags)
            s.node(f'[node name="Horse" parent="Story/Statue{name}{way}" instance={scene}]', transform=xf(0, 0, 0, yaw))
        s.node(f'[node name="Turn{name}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.6),
               dialogue_id=f'"field_ch6_horse_{key}"', blocked_by_flag='"ch6_tomb_gate_open"')
    gate = s.sub("BoxShape3D", "TombGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="TombGate" type="StaticBody3D" parent="Story"]', transform=xf(TOMB_GATE_X, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch6_tomb_gate_open"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/TombGate"]', transform=xf(0, 1.5, 0), shape=gate)
    dungeon.gate_bars(s, "Story/TombGate")
    s.node(f'[node name="GateInspect" parent="Story" instance={inspect}]', transform=xf(TOMB_GATE_X - 1.2, 0, ROAD_Z),
           dialogue_id='"inspect_ch6_tomb_gate"', blocked_by_flag='"ch6_tomb_gate_open"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.0, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.0, 0, -2.4), dialogue_id='"field_ch6_tomb_note"')
    chest(s, 5, 8.0, 3.0, TOMB_TABLE)
    return s


def build_tomb_6():
    s = tomb_screen(6, False)
    coffins(s, ((-8.6, -3.3), (-3.6, -3.3)))
    boss_room(s, "boss_ch6_nameless_rider", 8.0, 2, "ch6_s20_boss_won", "ch6_s20_b_rider", "ch6_s20_b_rider")
    prop(s, "DukeCoffin", P + "StoneCoffin.tscn", 7.6, ROAD_Z - 2.8, 90)
    chest(s, 6, -11.0, 2.9, TOMB_TABLE)
    return s


def build_bridge():
    """Jembatan Vaelen: buntu di barat (pos musuh). `ch6_bridge_dawn` mengubah cahayanya menjadi fajar."""
    s = dungeon.cliff_path(1, None, (PLAINS, "from_bridge"), False, "vaelenbridge", "VaelenBridge", "vaelen_bridge", {"bridge": True})
    s.nodes = [node for node in s.nodes if '[node name="FarTower' not in node]
    # Tepi sungai: sisi kota di timur dan sisi musuh di barat, supaya jembatannya jelas menyambung dua daratan.
    for name, x, width in (("East", 26.0, 28.0), ("West", -28.0, 24.0)):
        dungeon.land(s, f"Bank{name}North", x, -11.5, width, 18, GRASS)
        dungeon.land(s, f"Bank{name}South", x, 11.3, width, 16, GRASS)
    for n, (x, z) in enumerate(((13.6, -5.4), (16.2, -7.8), (19.4, -5.0), (14.6, -11.0), (21.0, -9.4), (-17.6, -5.2), (-20.6, -7.6),
                                (-18.4, -10.6), (-23.0, -4.8)), start=1):
        prop(s, f"Bank{n}", P + "Tree.tscn", x, z, n * 50, 1.2)
    for n, x in enumerate((-9.0, -1.0, 7.0), start=1):
        mesh = s.sub("BoxMesh", "Pier", material=s.res("Material", "res://assets/textures/mat_stone_brick.tres"), size="Vector3(1.8, 1.2, 7.4)")
        s.node(f'[node name="Pier{n}" type="MeshInstance3D" parent="Ground"]', transform=xf(x, -0.64, 0.4), mesh=mesh)
    for n, (x, z, yaw) in enumerate(((-14.6, -1.6, 90), (-14.6, 2.4, 90)), start=1):
        prop(s, f"Barricade{n}", P + "Barricade.tscn", x, z, yaw)
    prop(s, "Crates", P + "Crate.tscn", -15.6, -1.5, 15)
    light = s.res("Script", "res://scripts/world/LightTransition.gd")
    for name, flag, sun, energy, sky, ambient, fog in (
            ("DawnLight", "ch6_bridge_dawn", "1, 0.8, 0.62", 1.15, "0.72, 0.58, 0.56", "0.7, 0.62, 0.7", "0.9, 0.74, 0.68"),
            ("FreedLight", "ch6_s22_free", "1, 0.94, 0.8", 1.4, "0.56, 0.72, 0.84", "0.7, 0.76, 0.84", "0.8, 0.88, 0.94")):
        s.node(f'[node name="{name}" type="Node" parent="." node_paths=PackedStringArray("sun", "world_environment")]', script=light,
               trigger_flag=f'"{flag}"', sun='NodePath("../Sun")', world_environment='NodePath("../WorldEnvironment")', duration_seconds="0.0",
               sun_color=f"Color({sun}, 1)", sun_energy=energy, background_color=f"Color({sky}, 1)", ambient_color=f"Color({ambient}, 1)",
               ambient_energy=0.5, fog_color=f"Color({fog}, 1)", fog_density=0.014)
    return s


FORGE_TABLE = "ch6_inner_workshop"
branch.BRANCHES["forge"] = {
    "level": (35, 36), "encounter": "random_ch6_inner_workshop", "table": FORGE_TABLE,
    "titles": {"a": "Gudang Suku Cadang", "b": "Saluran Pendingin"},
    "links": [
        ((2, -6.0), (3, "S"), {}),
        ((3, 5.0), ("a1", "S"), {}),
        (("a1", "W"), ("a2", "E"), {}),
        (("a1", 2.6), ("a3", "S"), {}),
        (("a2", -4.2), ("b1", "S"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", 12.2), ("b3", "S"), {}),
        (("a3", "E"), ("b1", "W"), {"lock": "ch6_forge_lever_pulled", "inspect": "inspect_ch6_forge_shortcut_locked"}),
    ],
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "partitions": [(-3.0, -6.0, 0.2)],
               "props": [("OrePile", -8.6, -4.4, 0), ("Crate", 7.6, -4.6, 0), ("Crate", 8.8, -4.7, 20), ("Anvil", 11.0, 2.8, 90)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -6.4, 0.2), (4.0, -1.4, 4.6)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.6, "inspect_ch6_forge_ledger", "DocumentDesk"),
               "props": [("CannonBarrel", -11.4, -4.6, 0), ("OrePile", 8.4, -4.8, 10), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch6_forge_lever", "ChainLift"),
               "props": [("ArmorStand", -9.0, -4.4, 0), ("OrePile", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 9.0],
               "props": [("Barrel", -11.4, 3.0, 40), ("Barrel", 0.0, 3.2, 0), ("Crate", 1.4, 3.2, 15)]},
        "b2": {"half": 16, "north": 6.4, "channels": [3.0], "partitions": [(-6.0, -6.4, -0.2)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.6, "inspect_ch6_forge_drawing", "Table"),
               "props": [("AlchemyStill", 8.0, -4.6, 0), ("Barrel", -11.0, 3.2, 80)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Crate", -4.6, -3.8, 0), ("OrePile", 7.6, -3.6, 0)]},
    },
}
# Pabrik meriam di bawah benteng: dinding batu tersusun, tungku, dan cahaya jingga.
dungeon.THEMES["forge"] = {
    "scene": "InnerWorkshop", "map": "aethelgard_workshop", "dry": True, "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "StoneWall.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn",
    "env": ("Color(1, 0.78, 0.56, 1)", 0.85, "Color(0.62, 0.54, 0.52, 1)", "Color(0.08, 0.05, 0.04, 1)", "Color(0.3, 0.2, 0.15, 1)")}
dungeon.PARTITIONS["forge"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["forge"] = 0.7
dungeon.LAMPS["forge"] = "Torch.tscn"
# Tiga peti lensa di layar 5. Lensanya di peti biru: hanya dengan begitu tepat satu tulisan benar.
CRATES = (("red", -6.6), ("blue", -1.6), ("green", 3.4))
FORGE_GATE_X = 11.0


def forge_screen(n, encounters=True):
    s = south.path_screen(n, encounters, "forge", (WORLD, "aethelgard_workshop"))
    dungeon.lamps(s, "Light", "Torch.tscn")
    south.actor_fill(s)
    return s


def furnaces(s, places):
    """Tungku menyala di dinding utara, beserta cahayanya."""
    for i, (x, z) in enumerate(places, start=1):
        prop(s, f"Furnace{i}", P + "Furnace.tscn", x, z)
        s.node(f'[node name="FurnaceGlow{i}" type="OmniLight3D" parent="Props"]', transform=xf(x, 0.9, z + 1.3),
               light_color="Color(1, 0.5, 0.2, 1)", light_energy=1.1, omni_range=4.5)


def part(s, name, x, dialogue):
    """Suku cadang meriam di sisi utara jalan, dengan titik periksa di depannya."""
    prop(s, name, f"{P}{name}.tscn", x, -3.0)
    s.node(f'[node name="Break{name}" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(x, 0, -1.7), dialogue_id=f'"{dialogue}"')


def build_forge_1():
    s = forge_screen(1)
    south.story_area(s, "InsideTrigger", -11.4, "ch6_s24_a_inside")
    furnaces(s, ((4.4, -3.2),))
    decorate(s, random.Random(931), [("Anvil.tscn", 6.6, -3.0, 0), ("Crate.tscn", -6.6, -3.4, 0), ("Crate.tscn", -5.4, -3.4, 20)])
    return s


def build_forge_2():
    s = forge_screen(2)
    part(s, "CannonBarrel", 4.4, "ch6_s24_b_barrel")
    furnaces(s, ((8.4, -3.2),))
    chest(s, 2, 14.0, -3.0, FORGE_TABLE)
    decorate(s, random.Random(932), [("OrePile.tscn", -10.0, 3.2, 0)])
    return s


def build_forge_3():
    s = forge_screen(3)
    furnaces(s, ((-7.0, -3.2),))
    chest(s, 3, -13.0, -3.0, FORGE_TABLE)
    decorate(s, random.Random(933), [("Anvil.tscn", -4.6, -3.0, 0), ("OrePile.tscn", 9.6, 3.2, 0)])
    return s


def build_forge_4():
    s = forge_screen(4, False)
    part(s, "CannonCore", 7.0, "ch6_s24_b_core")
    decorate(s, random.Random(934), [("Table.tscn", -5.4, -3.2, 0), ("Barrel.tscn", -8.0, -3.4, 0)])
    south.rest_fire(s, 0.0, "field_ch6_forge_campfire")
    return s


def build_forge_5():
    """Tiga peti bertulisan; hanya satu tulisan yang benar. Jeruji timur terbuka setelah laras, inti, dan lensa rusak.
    Peti yang salah memanggil penjaga. Tanpa pertarungan acak."""
    s = forge_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for key, x in CRATES:
        prop(s, f"LensCrate{key.title()}", f"{P}LensCrate{key.title()}.tscn", x, -2.9)
        s.node(f'[node name="Open{key.title()}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.6),
               dialogue_id=f'"field_ch6_crate_{key}"')
    shape = s.sub("BoxShape3D", "ForgeGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="ForgeGate" type="StaticBody3D" parent="Story"]', transform=xf(FORGE_GATE_X, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch6_s24_done"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/ForgeGate"]', transform=xf(0, 1.5, 0), shape=shape)
    dungeon.gate_bars(s, "Story/ForgeGate")
    s.node(f'[node name="GateInspect" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(FORGE_GATE_X - 1.2, 0, ROAD_Z), dialogue_ids='Array[String](["ch6_s24_d_gate", "inspect_ch6_forge_gate"])',
           prompt_key='"inspect"', blocked_by_flag='"ch6_s24_done"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.0, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.0, 0, -2.4), dialogue_id='"field_ch6_forge_note"')
    chest(s, 5, 8.0, 3.0, FORGE_TABLE)
    return s


def build_forge_6():
    """Bos, lalu sel Isolde di dinding utara di sampingnya."""
    s = forge_screen(6, False)
    furnaces(s, ((-8.6, -3.2),))
    boss_room(s, "boss_ch6_second_construct", 8.0, 2, "ch6_s25_boss_won", "ch6_s25_a_falk", "ch6_s25_a_falk")
    npc = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    prop(s, "PrisonCell", P + "PrisonCell.tscn", 5.4, -3.2)
    s.node(f'[node name="Isolde" parent="Actors" instance={npc}]', transform=xf(5.4, 0, -3.2), npc_id='"char_ch6_isolde"', facing=0,
           blocked_by_flag='"ch6_s25_boss_won"')
    # Sejak bosnya kalah ia pemeran dialog, supaya bisa melangkah keluar saat pintu selnya dibuka.
    actor = s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")
    s.node(f'[node name="IsoldeFreed" parent="Actors" instance={actor}]', transform=xf(5.4, 0, -3.2), npc_id='"char_ch6_isolde"',
           dialogue_id='"ch6_s25_b_cell"', starts_on_stage="true")
    s.node('[node name="CellRelease" type="Node3D" parent="Story" node_paths=PackedStringArray("actor", "left_door", "right_door")]',
           script=s.res("Script", "res://scripts/world/CellReleaseCutscene.gd"), cutscene_id='"isolde_cell_release"',
           actor='NodePath("../../Actors/IsoldeFreed")', left_door='NodePath("../../Props/PrisonCell/DoorLeft")',
           right_door='NodePath("../../Props/PrisonCell/DoorRight")', opened_flag='"ch6_s25_done"', sound_id='"sfx_chain_lift"',
           spots="Array[Vector3]([Vector3(0, 0, 1.5), Vector3(0.9, 0, 1.3), Vector3(-0.9, 0, 1.3)])")
    s.node(f'[node name="Falk" parent="Actors" instance={npc}]', transform=xf(7.6, 0, -1.6), npc_id='"npc_ch6_falk"', facing=0,
           blocked_by_flag='"ch6_s25_done"')
    s.node(f'[node name="CellInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(5.4, 0, -1.6), dialogue_id='"inspect_ch6_forge_cell"', required_flag='"ch6_s25_done"')
    chest(s, 6, -11.0, 2.9, FORGE_TABLE)
    return s


# Kanal Bawah (story 28): saluran air tua di bawah Misstown. Rakit di layar 5 dinaikkan dengan dua roda.
CANAL_TABLE = "ch6_lower_canal"
branch.BRANCHES["canal"] = {
    "level": (36, 37), "encounter": "random_ch6_lower_canal", "table": CANAL_TABLE,
    "titles": {"a": "Gudang Penyelundup", "b": "Lorong Nama"},
    "links": [
        ((1, 12.0), (2, "S"), {}),
        ((2, -1.0), (3, "S"), {}),
        ((2, -10.0), ("b1", "S"), {}),
        (("b1", 1.6), ("a1", "S"), {}),
        (("a1", "W"), ("a2", "E"), {}),
        (("a2", "W"), ("a3", "E"), {}),
        (("b1", "E"), ("b2", "W"), {}),
        (("b2", "E"), ("b3", "W"), {}),
        ((3, 5.0), (4, "S"), {}),
        ((4, 14.0), ("a3", "S"), {"lock": "ch6_canal_lever_pulled", "inspect": "inspect_ch6_canal_shortcut_locked"}),
    ],
    "rooms": {
        "a1": {"half": 16, "north": 6.0, "channels": [4.0],
               "props": [("Barrel", -8.6, -4.4, 0), ("Barrel", -7.6, -4.6, 0), ("Crate", 9.0, -4.6, 0), ("FishingNet", 11.0, 2.8, 0)]},
        "a2": {"half": 17, "north": 6.4, "partitions": [(-7.0, -6.4, 0.2), (4.0, -1.4, 4.6)], "chest": (12.4, -4.8),
               "note": (-1.0, -4.6, "inspect_ch6_canal_smuggler", "DocumentDesk"),
               "props": [("Crate", -11.4, -4.6, 0), ("Crate", -10.4, -4.8, 15), ("Sack", 8.4, -4.8, 10), ("Barrel", 11.4, 3.2, 0)]},
        "a3": {"half": 13, "north": 6.0, "east": None, "encounter": False, "chest": (9.0, 2.4),
               "lever": (-3.0, -4.2, "field_ch6_canal_lever", "ChainLift"),
               "props": [("Sack", -9.0, -4.4, 0), ("Crate", 9.0, -4.4, 0)]},
        "b1": {"half": 17, "north": 5.6, "channels": [-6.0, 9.0],
               "props": [("Barrel", -11.4, 3.0, 40), ("Barrel", 0.0, 3.2, 0), ("Crate", 1.4, 3.2, 15)]},
        "b2": {"half": 16, "north": 6.4, "channels": [3.0], "partitions": [(-6.0, -6.4, -0.2)], "chest": (11.6, 2.6),
               "note": (-1.6, -4.6, "inspect_ch6_canal_names", "NameWall"),
               "props": [("Barrel", 8.0, -4.6, 0), ("FishingNet", -11.0, 3.0, 0)]},
        "b3": {"half": 11, "north": 5.4, "east": None, "encounter": False, "chest": (7.4, 2.4),
               "props": [("Crate", -4.6, -3.8, 0), ("Barrel", 7.6, -3.6, 0)]},
    },
}
dungeon.THEMES["canal"] = {
    "scene": "LowerCanal", "map": "misstown_canal", "land": "res://assets/textures/mat_stone_brick.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
    "north": "StoneWall.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn",
    "env": ("Color(0.7, 0.86, 1, 1)", 0.75, "Color(0.46, 0.58, 0.68, 1)", "Color(0.03, 0.06, 0.09, 1)", "Color(0.14, 0.24, 0.32, 1)")}
dungeon.PARTITIONS["canal"] = ("StoneWall", 4.0)
dungeon.PARTITION_THICKNESS["canal"] = 0.7
dungeon.LAMPS["canal"] = "Lamp.tscn"
# Kanal di layar 5: titik tengahnya dan lebarnya.
LOCK_X, LOCK_WIDTH = 3.6, 3.0


def canal_screen(n, encounters=True):
    s = south.path_screen(n, encounters, "canal", (WORLD, "misstown_canal"))
    dungeon.lamps(s, "Light", "Lamp.tscn")
    south.actor_fill(s)
    return s


def build_canal_1():
    s = canal_screen(1)
    south.story_area(s, "InsideTrigger", -11.4, "ch6_s28_a_inside")
    decorate(s, random.Random(941), [("Barrel.tscn", -6.6, -3.4, 0), ("Crate.tscn", 6.4, -3.4, 20), ("FishingNet.tscn", 9.6, 3.0, 0)])
    return s


def build_canal_2():
    s = canal_screen(2)
    chest(s, 2, 14.0, -3.0, CANAL_TABLE)
    decorate(s, random.Random(942), [("Barrel.tscn", -10.0, 3.2, 0), ("Crate.tscn", 5.0, -3.4, 0)])
    return s


def build_canal_3():
    s = canal_screen(3)
    chest(s, 3, -13.0, -3.0, CANAL_TABLE)
    prop(s, "SignBoard", P + "RedMarker.tscn", -4.6, -3.3)
    s.node(f'[node name="Sign" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(-4.6, 0, -2.4), dialogue_id='"inspect_ch6_raft_sign"')
    decorate(s, random.Random(943), [("Sack.tscn", 9.6, 3.2, 0)])
    return s


def build_canal_4():
    s = canal_screen(4, False)
    decorate(s, random.Random(944), [("Table.tscn", -5.4, -3.2, 0), ("Barrel.tscn", -8.0, -3.4, 0), ("Crate.tscn", 7.4, -3.4, 0)])
    south.rest_fire(s, 0.0, "field_ch6_canal_campfire")
    return s


def raft(s, parent, z, wood, rope):
    """Rakit kayu melintang kanal, setebal papan supaya bisa diinjak."""
    log = s.sub("BoxMesh", "RaftLog", material=wood, size=f"Vector3({LOCK_WIDTH + 0.1}, 0.16, 0.44)")
    band = s.sub("BoxMesh", "RaftBand", material=rope, size="Vector3(0.12, 0.19, 3.0)")
    for k in range(6):
        s.node(f'[node name="Log{k + 1}" type="MeshInstance3D" parent="{parent}"]', transform=xf(0, 0.02, tidy(z - 1.25 + k * 0.5)), mesh=log)
    for k, dx in enumerate((-1.1, 1.1), start=1):
        s.node(f'[node name="Band{k}" type="MeshInstance3D" parent="{parent}"]', transform=xf(dx, 0.02, z), mesh=band)


def build_canal_5():
    """Kanal berpintu air: buka pintu bawah supaya rakit masuk, tutup lagi, lalu alirkan air sampai rakitnya setinggi jalan.
    Keadaannya di flag `ch6_lock_*`. Tanpa pertarungan acak."""
    s = canal_screen(5, False)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    barrier = s.res("Script", "res://scripts/world/FlagBarrier.gd")
    show = s.res("Script", "res://scripts/world/FlagVisibility.gd")
    water = s.res("Material", "res://assets/textures/mat_water.tres")
    wood = s.sub("StandardMaterial3D", "RaftWood", albedo_color="Color(0.5, 0.35, 0.22, 1)", roughness=0.9)
    rope = s.sub("StandardMaterial3D", "RaftRope", albedo_color="Color(0.76, 0.64, 0.42, 1)", roughness=0.95)
    rim = s.sub("StandardMaterial3D", "RimStone", albedo_color="Color(0.36, 0.4, 0.46, 1)", roughness=0.9)
    # Tepi batu dan air kanal.
    for side in (-1, 1):
        s.node(f'[node name="Rim{"L" if side < 0 else "R"}" type="MeshInstance3D" parent="Props"]',
               transform=xf(tidy(LOCK_X + (LOCK_WIDTH / 2 + 0.1) * side), 0.05, 0), mesh=s.sub("BoxMesh", "RimMesh", material=rim, size="Vector3(0.2, 0.1, 9.8)"))
    s.node('[node name="LockChannel" type="MeshInstance3D" parent="Props"]', transform=xf(LOCK_X, 0.03, 0), cast_shadow=0,
           mesh=s.sub("PlaneMesh", "LockWater", material=water, size=f"Vector2({LOCK_WIDTH}, 9.8)"),
           **{"instance_shader_parameters/half_size": f"Vector2({LOCK_WIDTH / 2}, 4.9)", "instance_shader_parameters/shore_sides": "Vector4(1, 1, 0, 0)"})
    # Jalannya tertutup air sampai rakitnya naik; sisi utara dan selatan rakit selalu tertutup.
    s.node('[node name="LockGap" type="StaticBody3D" parent="Story"]', transform=xf(LOCK_X, 0, ROAD_Z), script=barrier,
           blocked_by_flag='"ch6_lock_raised"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/LockGap"]', transform=xf(0, 1.5, 0),
           shape=s.sub("BoxShape3D", "LockGapShape", size=f"Vector3({LOCK_WIDTH}, 3, 3.0)"))
    side_shape = s.sub("BoxShape3D", "LockSide", size=f"Vector3({LOCK_WIDTH}, 3, 3.6)")
    for name, z in (("North", -2.8), ("South", 3.8)):
        s.node(f'[node name="Lock{name}" type="CollisionShape3D" parent="Walls"]', transform=xf(LOCK_X, 1.5, z), shape=side_shape)
    # Rakit: di sungai, lalu di ujung selatan kanal, lalu rata dengan jalan.
    for name, z, flags in (("Outside", 7.6, {"blocked_by_flag": '"ch6_lock_touched"'}), ("Inside", 3.3, {"required_flag": '"ch6_lock_inside"'}),
                           ("Waiting", 3.3, {"required_flag": '"ch6_lock_wait"'}), ("Raised", ROAD_Z, {"required_flag": '"ch6_lock_raised"'})):
        s.node(f'[node name="LockRaft{name}" type="Node3D" parent="Story"]', transform=xf(LOCK_X, 0.02, 0), script=show, **flags)
        raft(s, f"Story/LockRaft{name}", z, wood, rope)
    # Pintu bawah: terlihat selama tertutup.
    s.node('[node name="LockGate" type="Node3D" parent="Story"]', transform=xf(LOCK_X, 0, 4.9), script=show, blocked_by_flag='"ch6_lock_inside"')
    s.node('[node name="Leaf" type="MeshInstance3D" parent="Story/LockGate"]', transform=xf(0, 0.4, 0),
           mesh=s.sub("BoxMesh", "LockLeaf", material=wood, size=f"Vector3({LOCK_WIDTH}, 0.8, 0.16)"))
    for name, x, tint in (("Red", -4.6, "Color(0.78, 0.2, 0.16, 1)"), ("Blue", -1.4, "Color(0.2, 0.42, 0.82, 1)")):
        south.wheel(s, f"{name}Wheel", x, -2.8)
        s.node(f'[node name="{name}Paint" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.82, -2.68),
               mesh=s.sub("SphereMesh", f"{name}PaintMesh", radius=0.17, height=0.34, material=s.sub(
                   "StandardMaterial3D", f"{name}PaintColor", albedo_color=tint, emission_enabled="true", emission=tint, emission_energy_multiplier=0.5)))
        s.node(f'[node name="Turn{name}" parent="Story" instance={inspect}]', transform=xf(x, 0, -1.7), dialogue_id=f'"field_ch6_lock_{name.lower()}"')
    prop(s, "NoteBoard", P + "RedMarker.tscn", -7.8, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-7.8, 0, -2.4), dialogue_id='"field_ch6_canal_note"')
    s.node(f'[node name="GapInspect" parent="Story" instance={inspect}]', transform=xf(LOCK_X - 2.2, 0, ROAD_Z),
           dialogue_id='"inspect_ch6_lock_gap"', blocked_by_flag='"ch6_lock_raised"')
    chest(s, 5, 9.4, 3.0, CANAL_TABLE)
    return s


def build_canal_6():
    """Bos, dengan Corvin bersembunyi di atas peti di dinding utara, dan roda rantai pelabuhan di sampingnya."""
    s = canal_screen(6, False)
    boss_room(s, "boss_ch6_canal_mother", 8.0, 2, "ch6_s28_boss_won", "ch6_s28_c_corvin", "ch6_s28_c_corvin")
    s.node(f'[node name="Corvin" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]', transform=xf(5.0, 0, -3.2),
           npc_id='"npc_misstown_mayor"', facing=0, blocked_by_flag='"ch6_s28_done"')
    prop(s, "HideCrate", P + "Crate.tscn", 3.8, -3.4)
    prop(s, "HideBarrel", P + "Barrel.tscn", 6.2, -3.4)
    south.wheel(s, "ChainWheel", 7.6, -3.2)
    chest(s, 6, -11.0, 2.9, CANAL_TABLE)
    return s


# Coretan tinta ungu Corvin di dinding utara: jaraknya sepanjang jalan, tingginya, dan jarak terjauh dindingnya dari jalan.
INK_EVERY, INK_Y, INK_REACH = 11.0, 1.25, 7.0
# Muka tembok batu menjorok sejauh ini ke dalam garis `Boundary`.
INK_FACE = 0.12


def back_walls(s):
    """Dinding utara setelah layarnya dibelokkan: `(x awal, x akhir, z)`."""
    walls = []
    for text in s.nodes:
        found = re.search(r"points = PackedVector2Array\(([^)]*)\)", text)
        if found and 'parent="Boundary"' in text and "stonewall" in text and "Partition" not in text:
            v = [float(n) for n in found[1].split(",")]
            spots = list(zip(v[::2], v[1::2]))
            walls += [(a[0], b[0], a[1]) for a, b in zip(spots, spots[1:]) if a[1] == b[1] and b[0] > a[0]]
    return walls


def placed_things(s):
    """Titik semua benda di `Props` dan `Actors`, supaya coretannya tidak tertutup."""
    spots = []
    for text in s.nodes:
        found = re.search(r"^transform = Transform3D\(([^)]*)\)$", text, re.M)
        if found and re.search(r'parent="(Props|Actors)"', text) and "Pebble" not in text:
            v = [float(n) for n in found[1].split(",")]
            spots.append((v[9], v[11], 2.9 if "tunnelmouth" in text else 0.95))
    return spots


def ink_spots(s, size):
    """Tempat kosong selebar `size` di dinding utara yang menghadap jalur yang bisa diinjak."""
    things = placed_things(s)
    spots = []
    for x0, x1, z in back_walls(s):
        x = x0 + size / 2 + 0.3
        while x <= x1 - size / 2 - 0.3:
            is_reachable = all(any(a[0] < side < a[1] and a[2] - 0.1 <= z + 0.6 < a[3] for a in s.frame["areas"])
                               for side in (x - size / 2 - 0.1, x, x + size / 2 + 0.1))
            if is_reachable and not any(abs(px - x) < wide + size / 2 - 0.5 and -1.0 < pz - z < 2.6 for px, pz, wide in things):
                spots.append((round(x, 2), z))
            x += 0.5
    return spots


def paint_arrow(s, name, x, z, turn):
    """Satu panah di dinding utara; `turn` derajat berlawanan jarum jam dari arah kanan."""
    if "InkMesh" not in "".join(s.subs):
        ink = s.sub("StandardMaterial3D", "Ink", transparency=2, alpha_scissor_threshold=0.5, texture_filter=0, emission_enabled="true",
                    albedo_texture=s.res("Texture2D", "res://assets/textures/ink_arrow.png"), emission="Color(0.42, 0.18, 0.85, 1)",
                    emission_energy_multiplier=0.35)
        s.sub("QuadMesh", "InkMesh", material=ink, size="Vector2(1.1, 1.1)")
    c, k = round(math.cos(math.radians(turn))), round(math.sin(math.radians(turn)))
    s.node(f'[node name="{name}" type="MeshInstance3D" parent="Props"]', cast_shadow=0, mesh='SubResource("InkMesh")',
           transform=f"Transform3D({c}, {-k}, 0, {k}, {c}, 0, 0, 0, 1, {tidy(x)}, {INK_Y}, {tidy(round(z + INK_FACE, 3))})")


def walk_line(s, start, goal):
    """Jalur terpendek dari `start` ke `goal` di atas petak 0,5 unit, lewat tengah jalan bila bisa."""
    cell, areas = 0.5, s.frame["areas"]

    def room(i, j):
        x, z = i * cell, j * cell
        return max((min(x - a[0], a[1] - x, z - a[2], a[3] - z) for a in areas), default=-1)

    first, last = (tuple(round(v / cell) for v in p) for p in (start, goal))
    best, came, queue = {first: 0.0}, {}, [(0.0, first)]
    while queue:
        cost, here = heapq.heappop(queue)
        if here == last:
            break
        for di, dj in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            there = (here[0] + di, here[1] + dj)
            space = room(*there)
            if space < 0 or cost + 1 + max(0, 1.6 - space) >= best.get(there, math.inf):
                continue
            best[there], came[there] = cost + 1 + max(0, 1.6 - space), here
            heapq.heappush(queue, (best[there], there))
    assert last in came, f"{s.frame['name']}: tidak ada jalan ke {goal}"
    line = [last]
    while line[-1] != first:
        line.append(came[line[-1]])
    return [(i * cell, j * cell) for i, j in reversed(line)]


def canal_arrows(s, n):
    """Panah Corvin dari pintu masuk sampai jalan keluar layar utama. Dipanggil setelah layarnya dibelokkan."""
    plan, half = dungeon.PLANS[s.frame["map"]][1], s.frame["half"]
    doors = branch.door_spawns("canal", n)
    start = plan.entry or plan.move(-half + 4, ROAD_Z)
    goal = plan.move(5.0, -1.5) if n == 6 else plan.move(half - 4, ROAD_Z) if n >= 4 else plan.move(doors[f"from_{n + 1}"][0], doors[f"from_{n + 1}"][2])
    line, spots = walk_line(s, start, goal), ink_spots(s, 1.3)
    wanted, count = 0.0, 0
    # Layar pertama: panah pertamanya tepat di tempat rombongan membicarakannya.
    talk = plan.move(-11.4, ROAD_Z) if n == 1 else None
    while spots and wanted < len(line) * 0.5 - 3:
        here = talk or line[int(wanted / 0.5)]
        x, z = min(spots, key=lambda p: math.dist(p, here))
        near = min(range(len(line)), key=lambda k: math.dist(line[k], (x, z + 1.6)))
        if math.dist(line[near], (x, z)) <= INK_REACH + (2 if talk else 0) and (talk or near * 0.5 >= wanted - 4):
            ahead = line[min(near + 9, len(line) - 1)]
            dx, dz = ahead[0] - line[near][0], ahead[1] - line[near][1]
            turn = (0 if dx > 0 else 180) if abs(dx) >= abs(dz) else (90 if dz < 0 else 270)
            count += 1
            paint_arrow(s, f"InkArrow{count}", x, z, turn)
            spots = [p for p in spots if math.dist(p, (x, z)) > INK_EVERY * 0.6]
        wanted = near * 0.5 + INK_EVERY if talk else wanted + INK_EVERY * 0.5 if math.dist(line[near], (x, z)) > INK_REACH else max(wanted, near * 0.5) + INK_EVERY
        talk = None
    assert count, f"{s.frame['name']}: tidak ada dinding untuk panahnya"
    print("PANAH", s.frame["name"], count)
    return s


# --- Tiga menara suar (cerita pembagian tim) ---
HALL = "res://scenes/castle/CastleEventHall.tscn"
BEACON_SCREENS = 5
# Nama peta, encounter acak, dan levelnya untuk tiap tema.
BEACONS = {
    "beacon_forest": ("Suar Hutan", "random_ch6_beacon_forest"),
    "beacon_hill": ("Suar Bukit", "random_ch6_beacon_hill"),
    "beacon_coast": ("Suar Pesisir", "random_ch6_beacon_coast"),
}
# Hutan pinus di malam hari, benteng bukit saat senja, dan gua karang di tepi laut.
dungeon.THEMES["beacon_forest"] = {
    "scene": "ForestBeacon", "map": "west_beacon_forest", "dry": True, "land": "res://assets/textures/mat_grass_dark.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "Cliff.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "cliff_offset": dungeon.CLIFF_OFFSET,
    "env": ("Color(0.66, 0.78, 1, 1)", 0.85, "Color(0.5, 0.6, 0.78, 1)", "Color(0.06, 0.1, 0.16, 1)", "Color(0.24, 0.34, 0.42, 1)")}
dungeon.THEMES["beacon_hill"] = {
    "scene": "HillBeacon", "map": "west_beacon_hill", "dry": True, "land": "res://assets/textures/mat_cobble.tres",
    "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
    "north": "StoneWall.tscn", "south": "Fence.tscn", "trees": "Pine.tscn",
    "env": ("Color(1, 0.74, 0.54, 1)", 1.2, "Color(0.66, 0.58, 0.66, 1)", "Color(0.5, 0.34, 0.34, 1)", "Color(0.7, 0.5, 0.46, 1)")}
dungeon.THEMES["beacon_coast"] = {
    "scene": "CoastBeacon", "map": "west_beacon_coast", "land": "res://assets/textures/mat_sand.tres",
    "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_planks.tres",
    "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
    "env": ("Color(0.74, 0.92, 1, 1)", 0.8, "Color(0.46, 0.6, 0.7, 1)", "Color(0.03, 0.07, 0.11, 1)", "Color(0.14, 0.28, 0.36, 1)")}
for beacon, lamp in (("beacon_forest", "Lamp.tscn"), ("beacon_hill", "Torch.tscn"), ("beacon_coast", "Lamp.tscn")):
    dungeon.LAMPS[beacon] = lamp
# X ketiga benda teka-teki di layar 4, dan gerbang yang dibukanya.
RIDDLE_X = (-7.0, -1.0, 5.0)
RIDDLE_GATE_X = 11.0


def beacon_screen(n, theme, encounters=True):
    """Layar ke-`n` dari lima. Pintu selatan layar pertama pulang ke Balairung, dan timnya bubar di sana (WorldMap)."""
    west = None if n == 1 else (south.screen(n - 1, theme), "from_east")
    east = (south.screen(n + 1, theme), "from_west") if n < BEACON_SCREENS else None
    s = dungeon.cliff_path(n, west, east, encounters, theme, south_entry=(HALL, "entry") if n == 1 else None)
    dungeon.lamps(s, "Light", dungeon.LAMPS[theme])
    south.actor_fill(s)
    return s


def beacon_start(theme, key, seed, items):
    """Layar 1: mata air (pulih, simpan, pulang) dan kalimat pembuka pemimpin tim."""
    s = beacon_screen(1, theme, False)
    south.story_area(s, "InsideTrigger", -9.6, f"ch6_split_{key}_a_inside")
    s.node(f'[node name="RestorationSpring" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]', transform=xf(3.4, 0, -2.6),
           dialogue_ids='Array[String](["field_ch6_split_spring"])', prompt_key='"spring"')
    s.node('[node name="CollisionShape3D" parent="Actors/RestorationSpring" index="0"]',
           shape=s.sub("SphereShape3D", "spring_reach", radius=2.0))
    s.node(f'[node name="Spring" parent="Actors/RestorationSpring" instance={s.res("PackedScene", P + "RestorationSpring.tscn")}]')
    s.node(f'[node name="InnUI" parent="." instance={s.res("PackedScene", "res://scenes/ui/InnUI.tscn")}]', save_title_key='"save_point"', allows_menu_save="true")
    decorate(s, random.Random(seed), items)
    return s


def beacon_path(n, theme, key, seed, items, chest_x=14.0):
    s = beacon_screen(n, theme)
    chest(s, n, chest_x, -3.0, f"ch6_beacon_{key}")
    decorate(s, random.Random(seed), items)
    return s


def beacon_gate(s, key, body):
    """Gerbang timur layar 4, terbuka sejak `ch6_split_{key}_gate_open`; `body` mengisi bentuknya."""
    opened = f'"ch6_split_{key}_gate_open"'
    s.node('[node name="RiddleGate" type="StaticBody3D" parent="Story"]', transform=xf(RIDDLE_GATE_X, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=opened)
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/RiddleGate"]', transform=xf(0, 1.5, 0),
           shape=s.sub("BoxShape3D", "RiddleGateShape", size="Vector3(0.8, 3, 9.2)"))
    body()
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="GateInspect" parent="Story" instance={inspect}]', transform=xf(RIDDLE_GATE_X - 1.2, 0, ROAD_Z),
           dialogue_id=f'"inspect_ch6_split_{key}_gate"', blocked_by_flag=opened)
    prop(s, "NoteBoard", P + "RedMarker.tscn", -13.0, -3.3)
    s.node(f'[node name="Note" parent="Story" instance={inspect}]', transform=xf(-13.0, 0, -2.4), dialogue_id=f'"field_ch6_split_{key}_note"')


def riddle_point(s, name, x, dialogue, key):
    s.node(f'[node name="{name}" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(x, 0, -1.6),
           dialogue_id=f'"{dialogue}"', blocked_by_flag=f'"ch6_split_{key}_gate_open"')


def flag_prop(s, name, path, x, z, scale=1.0, **flags):
    """Benda yang tampil menurut flag, beserta tabrakannya."""
    s.node(f'[node name="{name}" type="Node3D" parent="Story"]', transform=xf(x, 0, z), script=s.res("Script", "res://scripts/world/FlagVisibility.gd"),
           **{key: f'"{value}"' for key, value in flags.items()})
    s.node(f'[node name="Body" parent="Story/{name}" instance={s.res("PackedScene", P + path)}]', transform=xf(0, 0, 0, 0, scale))


def beacon_riddle_forest():
    """Ngengat berkumpul di lentera yang menyala. Gerbangnya bersih bila hanya lentera barat yang menyala."""
    s = beacon_screen(4, "beacon_forest", False)
    for name, x, flag, lit in (("West", RIDDLE_X[0], "ch6_moth_west_lit", True), ("Middle", RIDDLE_X[1], "ch6_moth_middle_out", False),
                               ("East", RIDDLE_X[2], "ch6_moth_east_out", False)):
        on, off = ("required_flag", "blocked_by_flag") if lit else ("blocked_by_flag", "required_flag")
        flag_prop(s, f"Lit{name}", "SignalBrazierLit.tscn", x, -2.9, **{on: flag})
        flag_prop(s, f"Dark{name}", "SignalBrazier.tscn", x, -2.9, **{off: flag})
        riddle_point(s, f"Use{name}", x, f"field_ch6_moth_{name.lower()}", "forest")
    fume = s.res("PackedScene", P + "GrayFume.tscn")
    beacon_gate(s, "forest", lambda: [s.node(f'[node name="Fume{i}" parent="Story/RiddleGate" instance={fume}]', transform=xf(0, 0, z))
                                      for i, z in enumerate((-3.0, 0.0, 3.0), start=1)])
    decorate(s, random.Random(954), [("Stump.tscn", 8.0, 3.4, 0)])
    return s


def beacon_riddle_hill():
    """Tiga tuas gerbang yang ditarik menurut urutan jaga di papan: gerbang, gudang, menara."""
    s = beacon_screen(4, "beacon_hill", False)
    for name, x in zip(("Tower", "Gate", "Store"), RIDDLE_X):
        prop(s, f"{name}Lever", P + "ChainLift.tscn", x, -3.1)
        riddle_point(s, f"Pull{name}", x, f"field_ch6_watch_{name.lower()}", "hill")
    beacon_gate(s, "hill", lambda: dungeon.gate_bars(s, "Story/RiddleGate"))
    decorate(s, random.Random(964), [("ArmorStand.tscn", 8.0, -3.5, 0), ("Crate.tscn", 2.0, 3.4, 10)])
    return s


def beacon_riddle_coast():
    """Bak air: roda merah menambah dua garis, roda biru membuang satu, dan pelampungnya membuka gerbang tepat di garis tiga."""
    s = beacon_screen(4, "beacon_coast", False)
    for name, x, tint in (("Red", RIDDLE_X[0], "Color(0.78, 0.2, 0.16, 1)"), ("Blue", RIDDLE_X[1], "Color(0.2, 0.42, 0.82, 1)")):
        south.wheel(s, f"{name}Wheel", x, -2.8)
        s.node(f'[node name="{name}Paint" type="MeshInstance3D" parent="Props"]', transform=xf(x, 0.82, -2.68),
               mesh=s.sub("SphereMesh", f"{name}PaintMesh", radius=0.17, height=0.34, material=s.sub(
                   "StandardMaterial3D", f"{name}PaintColor", albedo_color=tint, emission_enabled="true", emission=tint, emission_energy_multiplier=0.5)))
        riddle_point(s, f"Turn{name}", x, f"field_ch6_float_{name.lower()}", "coast")
    # Papan ukur: empat garis, yang ketiga dari bawah emas, dan kolom air setinggi garis sekarang.
    stone = s.sub("StandardMaterial3D", "GaugeStone", albedo_color="Color(0.34, 0.4, 0.46, 1)", roughness=0.9)
    gold = s.sub("StandardMaterial3D", "GaugeGold", albedo_color="Color(1, 0.8, 0.3, 1)", emission_enabled="true", emission="Color(1, 0.7, 0.2, 1)", emission_energy_multiplier=0.8)
    pale = s.sub("StandardMaterial3D", "GaugePale", albedo_color="Color(0.86, 0.9, 0.92, 1)")
    blue = s.sub("StandardMaterial3D", "GaugeWater", albedo_color="Color(0.24, 0.62, 0.92, 1)", emission_enabled="true", emission="Color(0.16, 0.5, 0.86, 1)", emission_energy_multiplier=0.9)
    x = RIDDLE_X[2]
    s.node('[node name="Gauge" type="StaticBody3D" parent="Props"]', transform=xf(x, 0, -3.0))
    s.node('[node name="Back" type="MeshInstance3D" parent="Props/Gauge"]', transform=xf(0, 0.9, 0), mesh=s.sub("BoxMesh", "GaugeBack", material=stone, size="Vector3(1.1, 1.8, 0.24)"))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Props/Gauge"]', transform=xf(0, 0.9, 0), shape=s.sub("BoxShape3D", "GaugeShape", size="Vector3(1.1, 1.8, 0.5)"))
    for level in range(1, 5):
        s.node(f'[node name="Line{level}" type="MeshInstance3D" parent="Props/Gauge"]', transform=xf(0.26, tidy(0.1 + 0.4 * level), 0.15),
               mesh=s.sub("BoxMesh", f"GaugeLine{level}", material=gold if level == 3 else pale, size="Vector3(0.44, 0.07, 0.06)"))
        s.node(f'[node name="Water{level}" type="Node3D" parent="Story"]', transform=xf(x, 0, -3.0), script=s.res("Script", "res://scripts/world/FlagVisibility.gd"),
               required_flag=f'"ch6_float_{level}"')
        s.node(f'[node name="Column" type="MeshInstance3D" parent="Story/Water{level}"]', transform=xf(-0.22, tidy(0.1 + 0.2 * level), 0.16),
               mesh=s.sub("BoxMesh", f"GaugeColumn{level}", material=blue, size=f"Vector3(0.34, {tidy(0.4 * level)}, 0.1)"))
    riddle_point(s, "ReadGauge", x, "field_ch6_float_gauge", "coast")
    beacon_gate(s, "coast", lambda: dungeon.gate_bars(s, "Story/RiddleGate"))
    decorate(s, random.Random(974), [("Coral.tscn", 8.0, 3.4, 0)])
    return s


def beacon_top(theme, key, boss, seed, items):
    """Layar 5: bos di depan suar besar, yang padam setelah ia kalah. Di sebelah timurnya jalan pulang ke Balairung."""
    s = beacon_screen(5, theme, False)
    won, scene = f"ch6_split_{key}_boss_won", f"ch6_split_{key}_b_boss"
    boss_room(s, boss, 7.0, 2, won, scene, scene)
    if key == "hill":
        # Edrun menyerah: ia tetap berdiri di sana selama percakapan sesudah pertarungan, lalu pergi.
        s.node(f'[node name="EdrunAfter" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]', transform=xf(7.0, 0, ROAD_Z),
               npc_id=f'"{boss}"', facing=2, required_flag=f'"{won}"', blocked_by_flag='"ch6_split_hill_done"',
               dialogue_ids='Array[String](["ch6_split_hill_c_dark"])')
    flag_prop(s, "BeaconLit", "SignalBrazierLit.tscn", 12.4, -2.7, 1.7, blocked_by_flag=won)
    flag_prop(s, "BeaconDark", "SignalBrazier.tscn", 12.4, -2.7, 1.7, required_flag=won)
    s.node(f'[node name="LeaveInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(12.4, 0, -0.9),
           dialogue_id='"field_ch6_split_leave"', required_flag=f'"{won}"')
    chest(s, 5, 14.6, 2.9, f"ch6_beacon_{key}")
    decorate(s, random.Random(seed), items)
    return s


BEACON_BUILDERS = {
    "beacon_forest": (
        lambda: beacon_start("beacon_forest", "forest", 951, [("Stump.tscn", 6.0, -3.2, 0), ("LogPile.tscn", 9.0, 3.4, 0)]),
        lambda: beacon_path(2, "beacon_forest", "forest", 952, [("FallenLog.tscn", 2.0, -3.0, 0), ("Stump.tscn", -9.0, 3.4, 40)]),
        lambda: beacon_path(3, "beacon_forest", "forest", 953, [("Tent.tscn", 4.0, -3.2, 0), ("Barrel.tscn", 9.6, 3.2, 0)], -13.0),
        beacon_riddle_forest,
        lambda: beacon_top("beacon_forest", "forest", "boss_ch6_moth_queen", 955, [("Stump.tscn", -8.0, -3.2, 0), ("LogPile.tscn", -3.0, 3.4, 0)])),
    "beacon_hill": (
        lambda: beacon_start("beacon_hill", "hill", 961, [("Crate.tscn", 6.0, -3.4, 0), ("Barrel.tscn", 9.0, 3.2, 0)]),
        lambda: beacon_path(2, "beacon_hill", "hill", 962, [("Barricade.tscn", 2.0, 3.4, 0), ("ArmorStand.tscn", -9.0, -3.5, 0)]),
        lambda: beacon_path(3, "beacon_hill", "hill", 963, [("Tent.tscn", 4.0, -3.2, 0), ("Crate.tscn", 9.6, 3.2, 15)], -13.0),
        beacon_riddle_hill,
        lambda: beacon_top("beacon_hill", "hill", "boss_ch6_edrun", 965, [("ArmorStand.tscn", -8.0, -3.5, 0), ("ArmorStand.tscn", -5.0, -3.5, 0)])),
    "beacon_coast": (
        lambda: beacon_start("beacon_coast", "coast", 971, [("Coral.tscn", 6.0, -3.5, 0), ("FishingNet.tscn", 9.0, 3.0, 0)]),
        lambda: beacon_path(2, "beacon_coast", "coast", 972, [("Crate.tscn", 2.0, -3.4, 0), ("Coral.tscn", -9.0, 3.3, 40)]),
        lambda: beacon_path(3, "beacon_coast", "coast", 973, [("Rowboat.tscn", 4.0, -3.0, 0), ("Barrel.tscn", 9.6, 3.2, 0)], -13.0),
        beacon_riddle_coast,
        lambda: beacon_top("beacon_coast", "coast", "boss_ch6_lantern_giant", 975, [("Coral.tscn", -8.0, -3.5, 0), ("Crate.tscn", -3.0, 3.4, 0)])),
}


def write_beacon_maps(maps):
    """Data peta kelima belas layar; titik masuknya dihitung ulang `dungeon.write_spawns()`."""
    for theme, (title, encounter) in BEACONS.items():
        for n in range(1, BEACON_SCREENS + 1):
            entry = {"display_name": f"{title} ({n}/{BEACON_SCREENS})", "bgm": "bgm_dungeon_tension", "player_spawn": [0, 0, ROAD_Z],
                     "spawns": {"from_south" if n == 1 else "from_west": [0, 0, ROAD_Z], "from_east": [0, 0, ROAD_Z]}}
            entry["objectives"] = BEACON_OBJECTIVES[theme]
            if n in (2, 3):
                entry["random_encounters"] = {"encounter_id": encounter, "min_distance": 26, "max_distance": 44, "level_range": {"min": 36, "max": 37}}
            maps[f"{dungeon.THEMES[theme]['map']}_{n}"] = entry


def beacon_objectives(key, riddle, boss):
    return [{"text": "Menara ini sudah direbut. Periksa suar yang padam untuk pulang ke Balairung.", "condition": {"required_flag": f"ch6_split_{key}_boss_won"}},
            {"text": boss, "condition": {"required_flag": f"ch6_split_{key}_gate_open"}},
            {"text": riddle, "condition": {}}]


BEACON_OBJECTIVES = {
    "beacon_forest": beacon_objectives("forest", "Terus ke timur menuju menara. Ngengat di gerbangnya mengikuti lentera yang menyala.", "Gerbang sudah bersih. Padamkan suar di ujung timur."),
    "beacon_hill": beacon_objectives("hill", "Terus ke timur menuju menara. Petunjuk tuas gerbangnya tertulis di papan.", "Gerbang sudah terbuka. Padamkan suar di ujung timur."),
    "beacon_coast": beacon_objectives("coast", "Terus ke timur menuju menara. Gerbangnya terbuka bila air tepat di garis tiga.", "Gerbang sudah terbuka. Padamkan suar di ujung timur."),
}


def write(name, scene):
    text = prop_spacing.clear(scene).text()
    text = text.replace("chapter4/WorldMap", "WorldMap").replace("chapter4/VaelenPlains", "chapter2/VaelenPlains")
    path = ROOT / f"scenes/world/chapter6/{name}.tscn"
    path.write_text(text.replace("scenes/world/chapter4/", "scenes/world/chapter6/"), encoding="utf-8", newline="\n")
    print("TULIS", path.name)


def write_maps(themes):
    path = ROOT / "data/json/maps.json"
    table = json.loads(path.read_text(encoding="utf-8"))
    maps = table.get("maps", table)
    for theme in themes:
        data, prefix = branch.BRANCHES[theme], dungeon.THEMES[theme]["map"]
        parent = maps[f"{prefix}_1"]["objectives_of"]
        for room, spec in data["rooms"].items():
            edge = tidy(spec["half"] - 4)
            sides = {side for side, *_ in branch.ends(theme, room)}
            points = {name: [x, 0, ROAD_Z] for side, name, x in (("S", "from_south", 0), ("W", "from_west", -edge), ("E", "from_east", edge)) if side in sides}
            points.update(branch.door_spawns(theme, room))
            entry = {"display_name": f"{data['titles'][room[0]]} ({room[1]}/3)", "bgm": "bgm_dungeon_tension",
                     "player_spawn": next(iter(points.values())), "spawns": points, "objectives_of": parent}
            if spec.get("encounter", True):
                low, high = data["level"]
                entry["random_encounters"] = {"encounter_id": data["encounter"], "min_distance": 26, "max_distance": 44,
                                              "level_range": {"min": low, "max": high}}
            maps[f"{prefix}_{room}"] = entry
    write_beacon_maps(maps)
    dungeon.write_spawns(maps)
    path.write_text(json.dumps(table, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    DUNGEONS = {"greenhouse": (build_1, build_2, build_3, build_4, build_5, build_6),
                "tomb": (build_tomb_1, build_tomb_2, build_tomb_3, build_tomb_4, build_tomb_5, build_tomb_6),
                "forge": (build_forge_1, build_forge_2, build_forge_3, build_forge_4, build_forge_5, build_forge_6),
                "canal": (build_canal_1, build_canal_2, build_canal_3, build_canal_4, build_canal_5, build_canal_6)}
    for theme_id, builders in DUNGEONS.items():
        prefix_name = dungeon.THEMES[theme_id]["scene"]
        for number, build in enumerate(builders, start=1):
            bent = dungeon.bend_screen(build())
            write(f"{prefix_name}{number}", canal_arrows(bent, number) if theme_id == "canal" else bent)
        for room_id in branch.BRANCHES[theme_id]["rooms"]:
            write(f"{prefix_name}{room_id.upper()}", dungeon.bend_screen(dungeon.build_branch(theme_id, room_id)))
    for theme_id, builders in BEACON_BUILDERS.items():
        for number, build in enumerate(builders, start=1):
            write(f"{dungeon.THEMES[theme_id]['scene']}{number}", dungeon.bend_screen(build()))
    write("VaelenBridge", build_bridge())
    write_maps(DUNGEONS)
