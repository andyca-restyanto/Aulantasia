"""Membuat scene awal Chapter 4: EasternConvoy.tscn (pelayaran), EastwatchFord.tscn beserta dua interiornya,
HollowRoad.tscn (pinggir Oakhaven Hollow), dan kuda Timur.

Jalankan dari root proyek: python tools/build_ch4_scenes.py
Kota-kota Timur lainnya dibuat tools/build_ch4_towns.py, Peta Benua Timur tools/build_eastern_map.py."""
import math
import random
import sys
from pathlib import Path

ROOT = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
OUT = ROOT / "scenes/world/chapter4"
SUN = "Transform3D(0.6428, 0.5693, -0.5126, 0, 0.6691, 0.7431, 0.766, -0.4777, 0.4301, 0, 12, 0)"


class Scene:
    def __init__(self):
        self.ext = []
        self.ext_ids = {}
        self.subs = []
        self.nodes = []

    def res(self, kind, path):
        if path not in self.ext_ids:
            self.ext_ids[path] = Path(path).stem.lower()
            self.ext.append(f'[ext_resource type="{kind}" path="{path}" id="{self.ext_ids[path]}"]')
        return f'ExtResource("{self.ext_ids[path]}")'

    def sub(self, kind, sid, **props):
        lines = [f'[sub_resource type="{kind}" id="{sid}"]']
        lines += [f"{k} = {v}" for k, v in props.items()]
        self.subs.append("\n".join(lines))
        return f'SubResource("{sid}")'

    def node(self, header, **props):
        lines = [header] + [f"{k} = {v}" for k, v in props.items()]
        self.nodes.append("\n".join(lines))

    def text(self):
        parts = ["[gd_scene format=3]", "\n".join(self.ext)] + self.subs + self.nodes
        return "\n\n".join(parts) + "\n"


def xf(x, y, z, yaw=0.0, scale=1.0):
    c, s = math.cos(math.radians(yaw)) * scale, math.sin(math.radians(yaw)) * scale
    return (f"Transform3D({c:.4f}, 0, {s:.4f}, 0, {scale:.4f}, 0, {-s:.4f}, 0, {c:.4f}, "
            f"{x:.3f}, {y:.3f}, {z:.3f})")


def prop(scene, name, scene_path, x, z, yaw=0.0, scale=1.0, parent="Props", y=0.0):
    scene.node(f'[node name="{name}" parent="{parent}" instance={scene.res("PackedScene", scene_path)}]',
               transform=xf(x, y, z, yaw, scale))


P = "res://scenes/world/props/"


def patch(scene, name, material, x, z, w, d, y=0.01, parent="Ground"):
    mesh = scene.sub("PlaneMesh", f"Patch_{name}", material=scene.res("Material", material),
                     size=f"Vector2({w}, {d})")
    scene.node(f'[node name="{name}" type="MeshInstance3D" parent="{parent}"]', transform=xf(x, y, z),
               cast_shadow=0, mesh=mesh,
               **{"instance_shader_parameters/half_size": f"Vector2({w / 2}, {d / 2})"})


def water(scene, name, x, z, w, d, shores="Vector4(1, 1, 0, 0)"):
    mesh = scene.sub("PlaneMesh", f"Water_{name}", material=scene.res(
        "Material", "res://assets/textures/mat_water.tres"), size=f"Vector2({w}, {d})")
    scene.node(f'[node name="{name}" type="MeshInstance3D" parent="Ground"]', transform=xf(x, -0.428, z),
               cast_shadow=0, mesh=mesh,
               **{"instance_shader_parameters/half_size": f"Vector2({w / 2}, {d / 2})",
                  "instance_shader_parameters/shore_sides": shores})


def land(scene, name, x, z, w, d, material="res://assets/textures/mat_grass.tres"):
    mesh = scene.sub("BoxMesh", f"Land_{name}", material=scene.res("Material", material),
                     size=f"Vector3({w}, 1.2, {d})")
    scene.node(f'[node name="{name}" type="MeshInstance3D" parent="Ground"]', transform=xf(x, -0.6, z),
               mesh=mesh)


def environment(scene, sun_color, sun_energy, ambient, background, fog):
    scene.node('[node name="WorldEnvironment" type="WorldEnvironment" parent="."]',
               script=scene.res("Script", "res://scripts/world/HD2DWorldEnvironment.gd"),
               background_color=background, ambient_color=ambient, ambient_energy=0.46,
               fog_color=fog, fog_density=0.008, glow_intensity=0.6)
    scene.node('[node name="Sun" type="DirectionalLight3D" parent="."]', transform=SUN,
               light_color=sun_color, light_energy=sun_energy, shadow_enabled="true", shadow_blur=1.5,
               directional_shadow_mode=2, directional_shadow_max_distance="60.0")


def scatter(scene, rng, prefix, items, x0, x1, z0, z1, count, avoid=lambda x, z: False):
    placed = 0
    tries = 0
    while placed < count and tries < count * 40:
        tries += 1
        x, z = rng.uniform(x0, x1), rng.uniform(z0, z1)
        if avoid(x, z):
            continue
        path = rng.choice(items)
        prop(scene, f"{prefix}{placed + 1}", path, round(x, 2), round(z, 2), rng.uniform(0, 360),
             round(rng.uniform(0.85, 1.15), 2))
        placed += 1


# --------------------------------------------------------------------------------------------
# EasternConvoy.tscn: pelayaran Sungai Timur dari dermaga markas ke Eastwatch Ford, dengan dialog.
def build_convoy():
    s = Scene()
    s.node(f'[node name="EasternConvoy" instance={s.res("PackedScene", "res://scenes/world/chapter2/WestwardVoyage.tscn")}]',
           script=s.res("Script", "res://scripts/world/VoyageCutscene.gd"),
           dialogue_id='"ch4_s1_01_eastern_landing"', bgm_track='"bgm_eastward_trail"',
           target_scene_path='"res://scenes/world/chapter4/EastwatchFord.tscn"',
           spawn_id='"river_dock_eastwatch"', helm_character_id='"char_ch3_toby"')
    # Cahaya pagi menjelang sore, bukan senja Chapter 1.
    s.node('[node name="WorldEnvironment" parent="."]', background_color="Color(0.78, 0.8, 0.86, 1)",
           ambient_color="Color(0.76, 0.76, 0.84, 1)", fog_color="Color(0.92, 0.86, 0.8, 1)")
    s.node('[node name="Sun" parent="."]', light_color="Color(1, 0.86, 0.68, 1)")
    return s


# --------------------------------------------------------------------------------------------
# EastwatchFord.tscn: tepi barat arungan (sisi Central). Rakit ke seberang lewat pos tarif.
RIVER_X = -14.0


def build_ford():
    s = Scene()
    rng = random.Random(7)
    s.node(f'[node name="EastwatchFord" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id='"eastern_ford"')
    environment(s, "Color(1, 0.86, 0.68, 1)", 1.4, "Color(0.76, 0.76, 0.84, 1)",
                "Color(0.82, 0.74, 0.66, 1)", "Color(0.92, 0.84, 0.76, 1)")
    s.node('[node name="Ground" type="StaticBody3D" parent="."]')
    for name in ("Props", "Actors", "Story"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    s.node('[node name="Walls" type="StaticBody3D" parent="."]')
    s.node('[node name="Boundary" type="Node3D" parent="."]')

    floor = s.sub("BoxShape3D", "FloorShape", size="Vector3(110, 1, 110)")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground"]',
           transform=xf(0, -0.5, 0), shape=floor)
    land(s, "LandEast", 10, 0, 44, 40)
    land(s, "LandWest", -38, -10, 44, 60)
    land(s, "LandNorth", 10, -30, 44, 20)
    water(s, "River", RIVER_X, 0, 4, 70)
    patch(s, "MainRoad", "res://assets/textures/mat_patch_dirt.tres", 6.5, 0.5, 37, 3.2)
    patch(s, "Square", "res://assets/textures/mat_patch_cobble.tres", 1, -2.2, 12, 2.4, 0.014)
    # Dermaga rakit (di balik pos tarif) dan dermaga perahu konvoi di utaranya.
    patch(s, "Landing", "res://assets/textures/mat_planks.tres", -12.2, 0.5, 2.6, 3.6, 0.016)
    patch(s, "ConvoyPier", "res://assets/textures/mat_planks.tres", -11.8, -5.0, 4.0, 2.4, 0.016)

    # Sungai tidak bisa diinjak; rakit hanya lewat pos tarif.
    river = s.sub("BoxShape3D", "RiverShape", size="Vector3(40, 3, 80)")
    s.node('[node name="River" type="CollisionShape3D" parent="Walls"]', transform=xf(-32.2, 1.5, 0),
           shape=river)

    boundary = s.res("Script", "res://scripts/world/TownBoundary.gd")
    fence, bush = s.res("PackedScene", P + "Fence.tscn"), s.res("PackedScene", P + "Bush.tscn")
    tree, pine = s.res("PackedScene", P + "Tree.tscn"), s.res("PackedScene", P + "Pine.tscn")
    s.node('[node name="North" type="Node3D" parent="Boundary"]', script=boundary,
           points="PackedVector2Array(-12, -7.6, 24, -7.6)", piece=fence, piece_length=2,
           trees=f"Array[PackedScene]([{tree}, {pine}])", tree_rows=2, tree_distance=1.8,
           tree_spacing=2.4)
    # Pagar timur bercelah di jalan utama: jalan tebing ke pos rantai (dungeon tahap 1).
    for name, points in (("EastNorth", "24, -7.6, 24, -1.2"), ("EastSouth", "24, 2.2, 24, 6.6")):
        s.node(f'[node name="{name}" type="Node3D" parent="Boundary"]', script=boundary,
               points=f"PackedVector2Array({points})", piece=fence, piece_length=2,
               trees=f"Array[PackedScene]([{tree}])", tree_rows=2, tree_distance=1.8, tree_spacing=2.4)
    s.node('[node name="South" type="Node3D" parent="Boundary"]', script=boundary,
           points="PackedVector2Array(24, 6.6, -12, 6.6)", piece=bush, piece_length=1.3,
           trees=f"Array[PackedScene]([{tree}])", tree_rows=2, tree_distance=6.2, tree_spacing=2.5)

    # Bangunan di sisi utara jalan, pintunya menghadap kamera.
    prop(s, "Inn", P + "Tavern.tscn", -2.5, -5.2)
    prop(s, "ItemShop", P + "ShopItem.tscn", 5.6, -5.6)
    prop(s, "House", P + "House.tscn", 12, -5.6)
    prop(s, "HouseSlate", P + "HouseSlate.tscn", 18.4, -5.6)
    prop(s, "TollTower", P + "WatchTower.tscn", -7.7, -5.9)
    door = s.res("PackedScene", "res://scenes/world/DoorPortal3D.tscn")
    s.node(f'[node name="DoorInn" parent="Story" instance={door}]', transform=xf(-2.5, 0, -3.32),
           target_scene_path='"res://scenes/world/chapter4/interiors/EastwatchFordInn.tscn"')
    s.node(f'[node name="DoorItemShop" parent="Story" instance={door}]', transform=xf(5.0, 0, -4.23),
           target_scene_path='"res://scenes/world/chapter4/interiors/EastwatchFordItemShop.tscn"')
    # Rumah pompa: ujung Terowongan Rantai (`ch4_branch_layout.py`), terkunci dari dalam sampai palangnya diangkat.
    s.node(f'[node name="DoorPumpHouse" parent="Story" instance={door}]', transform=xf(17.6, 0, -3.98),
           target_scene_path='"res://scenes/world/chapter4/ChainPostB4.tscn"', spawn_id='"from_town"',
           required_flag='"ch4_chain_post_exit_open"')
    s.node(f'[node name="PumpHouseLocked" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(17.6, 0, -3.98), dialogue_id='"inspect_ch4_ford_pump_house_locked"',
           blocked_by_flag='"ch4_chain_post_exit_open"')

    for i, (path, x, z, yaw) in enumerate((
            ("Lamp.tscn", 1.4, -2.9, 0), ("Lamp.tscn", 9.4, -2.9, 0), ("Lamp.tscn", -6.2, -2.6, 0),
            ("Tent.tscn", 3.2, 4.8, 180), ("Tent.tscn", 8.6, 4.9, 180), ("Campfire.tscn", 5.9, 3.5, 0),
            ("Crate.tscn", -9.4, 4.4, 10), ("Barrel.tscn", -8.6, 4.9, 0), ("Sack.tscn", -10.2, 3.8, 30),
            ("FishingNet.tscn", -4.6, 5.4, 0),
            ("Rowboat.tscn", RIVER_X - 0.1, -5.0, 85), ("Rowboat.tscn", RIVER_X + 0.1, 0.5, 92),
            ("Rowboat.tscn", RIVER_X + 0.1, 4.6, 95),
            ("FarmCart.tscn", 19.6, 4.3, 0), ("Handcart.tscn", 15.4, 4.4, 160), ("Sack.tscn", 13.6, 4.8, 0),
            ("Stall.tscn", 11.8, -2.8, 0), ("Barrel.tscn", 20.9, -3.6, 0), ("Barrel.tscn", 21.6, -4.2, 0),
            ("LogPile.tscn", 21.8, -6.2, 90))):
        prop(s, f"Prop{i + 1}", P + path, x, z, yaw, y=-0.3 if path == "Rowboat.tscn" else 0.0)
    scatter(s, rng, "FarTree", [P + "Tree.tscn", P + "Pine.tscn"], -40, -18, -14, 10, 16)
    s.node(f'[node name="FarTower" parent="Props" instance={s.res("PackedScene", P + "WatchTower.tscn")}]',
           transform=xf(-21, 0, -4, 180))

    # Pos tarif: palang di jalan menuju rakit, terbuka setelah cerita tahap 1 berlanjut.
    shape = s.sub("BoxShape3D", "TollShape", size="Vector3(0.8, 3, 4.4)")
    s.node('[node name="TollBarrier" type="StaticBody3D" parent="Story"]', transform=xf(-10.9, 0, 0.5),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_ford_arrived"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/TollBarrier"]',
           transform=xf(0, 1.5, 0), shape=shape)
    prop(s, "Bar1", P + "Barricade.tscn", 0, -1.0, 90, parent="Story/TollBarrier")
    prop(s, "Bar2", P + "Barricade.tscn", 0, 1.6, 90, parent="Story/TollBarrier")

    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="TollInspect" parent="Story" instance={inspect}]', transform=xf(-10.0, 0, 0.5),
           dialogue_id='"inspect_ch4_ford_toll"', blocked_by_flag='"ch4_ford_arrived"')
    # Rakit ke seberang: menunggu Edda dulu, lalu dialog pilihan (tidak ada area yang memicu bolak-balik).
    s.node(f'[node name="RaftWait" parent="Story" instance={inspect}]', transform=xf(-11.8, 0, -0.6),
           dialogue_id='"inspect_ch4_ford_raft_wait"', required_flag='"ch4_ford_arrived"',
           blocked_by_flag='"ch4_edda_joined"')
    s.node(f'[node name="RaftInspect" parent="Story" instance={inspect}]', transform=xf(-11.8, 0, -0.6),
           dialogue_id='"field_ch4_ford_raft"', required_flag='"ch4_edda_joined"')
    # Pembuka tahap 1: diputar begitu peta dimuat; syaratnya di `trigger_condition` dialognya.
    trigger = s.sub("BoxShape3D", "OpeningShape", size="Vector3(0.2, 2, 0.2)")
    s.node('[node name="OpeningTrigger" type="Area3D" parent="Story"]', transform=xf(-6, 0, -12),
           collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_s1_02_ford_toll"', triggers_on_map_entered="true")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/OpeningTrigger"]',
           transform=xf(0, 1, 0), shape=trigger)
    # Edda berdiri di dermaga rakit sejak pagi pertama, hilang setelah bergabung.
    s.node(f'[node name="Edda" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(-12.3, 0, 1.8), script=s.res("Script", "res://scripts/world/RecruitableNPC.gd"),
           npc_id='"char_ch4_edda"', dialogue_ids='Array[String](["ch4_join_edda"])', facing=6,
           required_flag='"ch4_started"')
    s.node(f'[node name="ConvoyInspect" parent="Story" instance={inspect}]', transform=xf(-11.5, 0, -5.0),
           dialogue_id='"field_ch4_ford_convoy"')

    # Jalan tebing ke pos rantai: palang sampai Tetua Hollow memberi kantong perak (4.1.4).
    gate = s.sub("BoxShape3D", "ChainGateShape", size="Vector3(0.8, 3, 3.6)")
    s.node('[node name="ChainGate" type="StaticBody3D" parent="Story"]', transform=xf(23.4, 0, 0.5),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_hollow_council_done"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/ChainGate"]',
           transform=xf(0, 1.5, 0), shape=gate)
    prop(s, "Bar1", P + "Barricade.tscn", 0, -0.9, 90, parent="Story/ChainGate")
    prop(s, "Bar2", P + "Barricade.tscn", 0, 1.5, 90, parent="Story/ChainGate")
    s.node(f'[node name="ChainGateInspect" parent="Story" instance={inspect}]', transform=xf(22.4, 0, 0.5),
           dialogue_id='"inspect_ch4_chain_gate_locked"', blocked_by_flag='"ch4_hollow_council_done"')
    exit_shape = s.sub("BoxShape3D", "ChainExitShape", size="Vector3(1, 2, 3.4)")
    s.node('[node name="ChainPostExit" type="Area3D" parent="Story"]', transform=xf(24.8, 0, 0.5),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
           target_scene_path='"res://scenes/world/chapter4/ChainPost1.tscn"', spawn_id='"from_west"',
           required_flag='"ch4_hollow_council_done"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/ChainPostExit"]',
           transform=xf(0, 1, 0), shape=exit_shape)
    # Story 4.1.6: begitu pemain kembali dengan buku pemeriksa; syaratnya di `trigger_condition`.
    river_trigger = s.sub("BoxShape3D", "RiverTriggerShape", size="Vector3(0.2, 2, 0.2)")
    s.node('[node name="UnchainTrigger" type="Area3D" parent="Story"]', transform=xf(-6, 0, -12),
           collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_s1_06_river_unchained"', triggers_on_map_entered="true")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/UnchainTrigger"]',
           transform=xf(0, 1, 0), shape=river_trigger)

    # Cerita kota "Gema di Balik Bendungan" (`ch4_town_ford_*`): bendungan tua di tepi sungai, selatan dermaga rakit.
    # Pemberi ceritanya Warga Arungan (npcs.json), jadi tidak ada pemicu otomatis.
    for n, z in enumerate((4.6, 5.9)):
        prop(s, f"DamGate{n + 1}", P + "GateLeaf.tscn", -12.6, z, 90, 0.45)
    s.node(f'[node name="DamInspect" parent="Story" instance={inspect}]', transform=xf(-11.2, 0, 5.2),
           dialogue_id='"ch4_town_ford_02_dam"', required_flag='"ch4_town_ford_started"',
           blocked_by_flag='"ch4_town_ford_archive"')
    s.node(f'[node name="DamQuiet" parent="Story" instance={inspect}]', transform=xf(-11.2, 0, 5.2),
           dialogue_id='"inspect_ch4_town_ford_dam_quiet"', required_flag='"ch4_town_ford_archive"')
    s.node(f'[node name="DamBoard" parent="Story" instance={inspect}]', transform=xf(17.4, 0, 3.6),
           dialogue_id='"ch4_town_ford_board"', required_flag='"ch4_town_ford_started"',
           blocked_by_flag='"ch4_town_ford_archive"')
    prop(s, "DamSign", P + "RedMarker.tscn", 17.4, 4.6)

    # Kuda beban Brineport milik konvoi, dan kuda perang Dawnspire di pos tarif.
    s.node(f'[node name="ConvoyHorse" parent="Actors" instance={s.res("PackedScene", P + "HorseBrineport.tscn")}]',
           transform=xf(21.6, 0, 4.6))
    s.node(f'[node name="TollHorse" parent="Actors" instance={s.res("PackedScene", P + "HorseDawnspire.tscn")}]',
           transform=xf(-6.4, 0, 4.4), starts_grazing="true")

    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")')
    return s


# HollowRoad.tscn: pinggir Oakhaven Hollow di Peta Benua Timur. Timur (kanan) ke Peta Benua Timur,
# barat (kiri) ke desa Hollow lewat palang pemeriksaan wabah yang terbuka sejak `ch4_hollow_arrived`.
def build_hollow_road():
    s = Scene()
    rng = random.Random(11)
    s.node(f'[node name="HollowRoad" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id='"eastern_hollow_road"')
    environment(s, "Color(1, 0.88, 0.72, 1)", 1.35, "Color(0.7, 0.76, 0.74, 1)",
                "Color(0.72, 0.76, 0.7, 1)", "Color(0.8, 0.84, 0.76, 1)")
    s.node('[node name="Ground" type="StaticBody3D" parent="."]')
    for name in ("Props", "Actors", "Story"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    s.node('[node name="Walls" type="StaticBody3D" parent="."]')
    s.node('[node name="Boundary" type="Node3D" parent="."]')
    floor = s.sub("BoxShape3D", "FloorShape", size="Vector3(110, 1, 110)")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground"]',
           transform=xf(0, -0.5, 0), shape=floor)
    land(s, "LandMain", 0, -4, 70, 52)
    patch(s, "Road", "res://assets/textures/mat_patch_dirt.tres", -1.5, 0.5, 35, 3.0)

    boundary = s.res("Script", "res://scripts/world/TownBoundary.gd")
    bush = s.res("PackedScene", P + "Bush.tscn")
    tree, pine = s.res("PackedScene", P + "Tree.tscn"), s.res("PackedScene", P + "Pine.tscn")
    trees = f"Array[PackedScene]([{tree}, {pine}])"
    for name, points, distance in (("North", "-18, -6, 16, -6", 1.8), ("EastNorth", "16, -6, 16, -1.4", 1.8),
                                   ("EastSouth", "16, 2.4, 16, 5.6", 1.8), ("South", "16, 5.6, -18, 5.6", 6.2),
                                   ("WestSouth", "-18, 5.6, -18, 2.4", 1.8), ("WestNorth", "-18, -1.4, -18, -6", 1.8)):
        s.node(f'[node name="{name}" type="Node3D" parent="Boundary"]', script=boundary,
               points=f"PackedVector2Array({points})", piece=bush, piece_length=1.3, trees=trees,
               tree_rows=2, tree_distance=distance, tree_spacing=2.4)

    for i, (path, x, z, yaw) in enumerate((
            ("Tent.tscn", -14.4, -3.6, 90), ("Tent.tscn", -14.6, 3.9, 90), ("RedMarker.tscn", -15.4, -2.4, 90),
            ("Campfire.tscn", -11.6, 3.6, 0), ("LogPile.tscn", 7.4, -2.4, 0), ("Stump.tscn", -2.4, -3.4, 0),
            ("Rock.tscn", 3.6, 3.4, 40), ("Crate.tscn", 11.2, -2.4, 0), ("Sack.tscn", 10.6, 3.2, 20))):
        prop(s, f"Prop{i + 1}", P + path, x, z, yaw)
    scatter(s, rng, "Tree", [P + "Tree.tscn", P + "Pine.tscn"], -16, 13, -5.4, -2.4, 7,
            avoid=lambda x, z: abs(x - 7.4) < 2 or abs(x + 14.5) < 3 or abs(x - 11.2) < 1.6)

    # Palang pemeriksaan wabah: jalan ke Hollow tertutup sampai adegan tenda (`ch4_s1_03`).
    shape = s.sub("BoxShape3D", "CheckpointShape", size="Vector3(0.8, 3, 4.4)")
    s.node('[node name="Checkpoint" type="StaticBody3D" parent="Story"]', transform=xf(-16.6, 0, 0.5),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_hollow_arrived"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Checkpoint"]',
           transform=xf(0, 1.5, 0), shape=shape)
    # Palang jalan berbendera Dewan: batang melintang dari tiang selatan (engsel) ke tiang utara, diikat tali
    # di sana, di samping penjaga. Panah Wren di `ch4_s1_03` memutus talinya dan ujung utara palang jatuh ke
    # tanah (lihat `hidden_archer()`). Batang yang berputar memakai bahan UV, bukan triplanar dunia.
    wood = s.sub("StandardMaterial3D", "BoomWood", albedo_texture=s.res("Texture2D", "res://assets/textures/tex_wood.png"),
                 texture_filter=0, uv1_scale="Vector3(2, 2, 2)")
    post = s.sub("BoxMesh", "PostMesh", size="Vector3(0.2, 1.4, 0.2)", material=wood)
    for name, z in (("PostNorth", -1.9), ("PostSouth", 2.3)):
        s.node(f'[node name="{name}" type="MeshInstance3D" parent="Story/Checkpoint"]', transform=xf(0, 0.7, z),
               mesh=post)
    s.node('[node name="Boom" type="Node3D" parent="Story/Checkpoint"]', transform=xf(0, 1.12, 2.3))
    pole = s.sub("BoxMesh", "BoomMesh", size="Vector3(0.13, 0.13, 4.3)", material=wood)
    s.node('[node name="Pole" type="MeshInstance3D" parent="Story/Checkpoint/Boom"]', transform=xf(0, 0, -2.15),
           mesh=pole)
    cloth = s.sub("StandardMaterial3D", "ClothMaterial", albedo_color="Color(0.5, 0.18, 0.55, 1)")
    stripe = s.sub("BoxMesh", "StripeMesh", size="Vector3(0.14, 0.14, 0.35)", material=cloth)
    for i, z in enumerate((-1.2, -2.4, -3.6)):
        s.node(f'[node name="Stripe{i + 1}" type="MeshInstance3D" parent="Story/Checkpoint/Boom"]',
               transform=xf(0, 0, z), mesh=stripe)
    banner = s.sub("BoxMesh", "BannerMesh", size="Vector3(0.03, 0.4, 0.45)", material=cloth)
    s.node('[node name="Banner" type="MeshInstance3D" parent="Story/Checkpoint/Boom"]', transform=xf(0.04, -0.27, -0.85),
           mesh=banner)
    rope = s.sub("BoxMesh", "RopeMesh", size="Vector3(0.26, 0.34, 0.26)",
                 material=s.sub("StandardMaterial3D", "RopeMaterial", albedo_color="Color(0.78, 0.66, 0.44, 1)"))
    s.node('[node name="Rope" type="MeshInstance3D" parent="Story/Checkpoint"]', transform=xf(0, 1.15, -1.9),
           mesh=rope)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="CheckpointInspect" parent="Story" instance={inspect}]', transform=xf(-15.6, 0, 0.5),
           dialogue_id='"inspect_ch4_hollow_checkpoint"', blocked_by_flag='"ch4_hollow_arrived"')
    # Story 3 (`ch4_s1_03_plague_tents`): selebar jalan di depan tenda, lebih dari 1,5 unit dari kedua spawn.
    # Syarat dan penjaga anti-ulangnya (`blocked_by_flag` `ch4_hollow_arrived`) ada di `trigger_condition`.
    tents = s.sub("BoxShape3D", "TentsShape", size="Vector3(1.2, 2, 3.8)")
    s.node('[node name="TentsTrigger" type="Area3D" parent="Story"]', transform=xf(-10.4, 0, 0.5),
           collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_s1_03_plague_tents"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/TentsTrigger"]',
           transform=xf(0, 1, 0), shape=tents)
    exit_script = s.res("Script", "res://scripts/world/MapExit.gd")
    exit_shape = s.sub("BoxShape3D", "ExitShape", size="Vector3(1, 2, 3.8)")
    for name, x, target, spawn, flag in (
            ("WorldExit", 17.4, "res://scenes/world/chapter4/EasternMap.tscn", "eastern_hollow", ""),
            ("HollowExit", -19.4, "res://scenes/world/chapter4/OakhavenHollow.tscn", "from_road", "ch4_hollow_arrived")):
        props = dict(transform=xf(x, 0, 0.5), collision_layer=0, monitorable="false", script=exit_script,
                     target_scene_path=f'"{target}"', spawn_id=f'"{spawn}"')
        if flag:
            props["required_flag"] = f'"{flag}"'
        s.node(f'[node name="{name}" type="Area3D" parent="Story"]', **props)
        s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}"]',
               transform=xf(0, 1, 0), shape=exit_shape)
    hidden_archer(s)
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")')
    return s


# Wren di `ch4_s1_03_plague_tents`: panah dari dahan pinus di atas jalan memutus tali palang (baris `l06`),
# Wren tampak berdiri di dahan (`l07`), lalu melompat turun ke jalan (`l09`). Setelah dialog ia pergi ke
# hutan utara. Tempat mendaratnya (posisi `DialogueActor`) dihindari PartyStage, jadi tidak tertimpa rombongan.
def hidden_archer(s):
    actor = s.res("PackedScene", "res://scenes/world/DialogueActor.tscn")
    s.node(f'[node name="Wren" parent="Actors" instance={actor}]', transform=xf(-12.0, 0, -0.9),
           npc_id='"char_ch4_wren"', dialogue_id='"ch4_s1_03_plague_tents"', leaves_after_dialogue="true",
           exit_offset="Vector3(-1.4, 0, -3.4)", move_speed=4.5, facing=6)
    for name, (x, y, z) in (("WrenPerch", (-10.4, 1.6, -1.5)), ("RopeTarget", (-16.6, 1.15, -1.4))):
        s.node(f'[node name="{name}" type="Marker3D" parent="Story"]', transform=xf(x, y, z))
    script = s.res("Script", "res://scripts/world/HiddenArcherCutscene.gd")
    dust = s.res("PackedScene", P + "StepDust.tscn")
    paths = ["archer", "perch", "camera_rig", "player"]
    common = dict(archer='NodePath("../../Actors/Wren")', perch='NodePath("../WrenPerch")',
                  camera_rig='NodePath("../../CameraRig")', player='NodePath("../../Player")')
    for name, stage, cutscene, extra in (
            ("WrenShot", 0, "ch4_wren_arrow_shot", dict(
                target='NodePath("../RopeTarget")',
                struck_rope='NodePath("../Checkpoint/Rope")', struck_prop='NodePath("../Checkpoint/Boom")',
                prop_fall_degrees=-15.5,
                camera_shift="Vector3(-2.6, 0, 0)")),
            ("WrenReveal", 1, "ch4_wren_reveal", {}),
            ("WrenLeap", 2, "ch4_wren_leap", dict(dust_scene=dust))):
        node_paths = paths + [k for k in extra if k not in ("camera_shift", "dust_scene", "prop_fall_degrees")]
        listed = ", ".join(f'"{k}"' for k in node_paths)
        s.node(f'[node name="{name}" type="Node3D" parent="Story" node_paths=PackedStringArray({listed})]',
               script=script, cutscene_id=f'"{cutscene}"', stage=stage, **common, **extra)


# Meja konter templat (0,9 unit) hampir setinggi sprite dan menutupi siapa pun di belakangnya, jadi di interior
# Chapter 4 meja dan buku tamunya diturunkan setinggi pinggang; sisanya terbenam di lantai.
COUNTER_DROP = 0.35


def lower_counter(s, has_ledger):
    s.node('[node name="Counter" parent="Props"]', transform=xf(-1.6, -COUNTER_DROP, -1.2))
    if has_ledger:
        s.node('[node name="GuestLedger" parent="."]', transform=xf(-1.9, -COUNTER_DROP, -1.1))


def build_interior(kind, name, town_facility):
    s = Scene()
    template = "res://scenes/world/InnInterior.tscn" if kind == "inn" else "res://scenes/world/ShopInterior.tscn"
    map_id = "eastern_ford_inn" if kind == "inn" else "eastern_ford_item_shop"
    s.node(f'[node name="{name}" instance={s.res("PackedScene", template)}]', map_id=f'"{map_id}"')
    lower_counter(s, kind == "inn")
    if kind == "inn":
        s.node('[node name="Innkeeper" parent="."]', town_id='"eastern_ford"')
        for i, (path, x, z) in enumerate((("Shelf.tscn", -2.4, -2.7), ("Hearth.tscn", 0.4, -2.6),
                                          ("Bed.tscn", 3.8, 0.5), ("Bed.tscn", 2.4, 0.5),
                                          ("Table.tscn", -2.6, 1.2), ("Stool.tscn", -1.5, 1.2),
                                          ("FishingNet.tscn", -4, -2.4))):
            prop(s, f"Furniture{i + 1}", P + path, x, z)
    else:
        s.node('[node name="Shopkeeper" parent="."]', town_id='"eastern_ford"', facility_id='"item_shop"')
        for i, (path, x, z) in enumerate((("Shelf.tscn", -3, -2.7), ("Shelf.tscn", -1.3, -2.7),
                                          ("Sack.tscn", 1.7, -2.5), ("Barrel.tscn", -4, 0.5),
                                          ("Crate.tscn", -3.8, 1.9))):
            prop(s, f"Furniture{i + 1}", P + path, x, z)
    s.node('[node name="ResidentSpawn" parent="."]', transform=xf(0.7, 0, -1.1))
    s.node('[node name="ExitDoor" parent="."]',
           target_scene_path='"res://scenes/world/chapter4/EastwatchFord.tscn"',
           spawn_id=f'"{town_facility}"')
    return s


def horse(name, sheet):
    template = (ROOT / "scenes/world/props/HorseWhite.tscn").read_text(encoding="utf-8")
    text = template.replace("prop_horse_white", f"prop_horse_{sheet}").replace(
        '[node name="HorseWhite"', f'[node name="{name}"')
    (ROOT / f"scenes/world/props/{name}.tscn").write_text(text, encoding="utf-8", newline="\n")


if __name__ == "__main__":
    (OUT / "interiors").mkdir(parents=True, exist_ok=True)
    horse("HorseDawnspire", "dawnspire")
    horse("HorseBrineport", "brineport")
    for path, scene in (("EasternConvoy.tscn", build_convoy()), ("EastwatchFord.tscn", build_ford()),
                        ("HollowRoad.tscn", build_hollow_road()),
                        ("interiors/EastwatchFordInn.tscn", build_interior("inn", "EastwatchFordInn", "from_inn")),
                        ("interiors/EastwatchFordItemShop.tscn",
                         build_interior("shop", "EastwatchFordItemShop", "from_item_shop"))):
        (OUT / path).write_text(scene.text(), encoding="utf-8", newline="\n")
        print("TULIS", OUT / path)
