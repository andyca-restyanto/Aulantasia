"""Membuat dungeon Chapter 4: Rantai Sungai Timur (tahap 1, `ChainPost1-4.tscn`), Gudang Garam Bawah
(tahap 2, `SaltVault1-5.tscn`), Kolam Bulan Tenggelam (tahap 3, `SunkenPool1-5.tscn`, berjalan ke barat),
Tambang Kelabu (tahap 4, `GreyMine1-7.tscn`, berjalan ke barat), Lorong Sembilan (sub-story Skrit,
`BurrowdeepTunnelNine.tscn`, buntu di barat), dan Tujuh Menara (tahap 5, `SevenTowers1-6.tscn`, berjalan ke barat).

Jalankan dari root proyek: python tools/build_ch4_dungeons.py
Tiap layar adalah jalan tebing dari barat ke timur: tebing di utara, sungai di selatan. Layar 1 kembali ke
Eastwatch Ford (spawn `from_chain_post`); layar 4 berisi pos rantai, bos tahap 1, dan jalan pintas turun ke
Eastwatch yang terbuka sejak `ch4_ledger_found`. Tiap dungeon juga punya delapan layar cabang
(`{Scene}A1`-`A4`, `B1`-`B4`), jalan pintas bertuas, dan pintu keluar kota menurut `ch4_branch_layout.py`;
`spawns` semua layar itu ditulis ke `maps.json` dari tata letak yang sama. Spawn `from_west` dan `from_east` sama dengan `maps.json`
(`eastern_chain_post_{n}`). Data, dialog, dan peti ditulis bersama naskah tahap 1 (`docs/ch4_story_complete.md`).
"""
import json
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_ch4_scenes import Scene, xf, prop, patch, water, land, environment, P  # noqa: E402
import ch4_branch_layout as branch  # noqa: E402
import dungeon_bends  # noqa: E402
import prop_spacing  # noqa: E402

ROOT = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
OUT = ROOT / "scenes/world/chapter4"
EAST_FORD = "res://scenes/world/chapter4/EastwatchFord.tscn"
WEST_X, EAST_X = -20.0, 20.0
# Kedalaman kantong di belakang celah pintu; `MapExit` (x 18,9-19,9) tetap di dalamnya.
CAP_DEPTH = 1.4
EXIT_INSET = 0.6
# Kamera berhenti sejauh ini dari tepi barat dan timur ruang (setengah lebar layarnya sekitar 7,5 unit).
CAMERA_MARGIN = 5.0
ROAD_Z = 0.5


def chain_scene(n):
    return f"res://scenes/world/chapter4/ChainPost{n}.tscn"


def vault_scene(n):
    return f"res://scenes/world/chapter4/SaltVault{n}.tscn"


# Ukuran `Cliff.tscn` (diukur dari mesh-nya): kakinya menjorok 2,53 ke dalam garis, dan sepanjang garis dari
# -3,83 sampai +4,18 dari pusatnya. Geserannya harus melebihi 2,53: pemain bisa berdiri 0,35 unit dari garis
# tabrakan, jadi tebing yang masih menjorok menutupinya sampai tampak menembus dinding.
CLIFF_OFFSET = 2.6
# Tampilan tiap dungeon: tanah, dinding utara, tepi selatan, dan air di selatan.
THEMES = {
    "chain": {"scene": "ChainPost", "map": "eastern_chain_post", "land": "res://assets/textures/mat_grass_dark.tres",
              "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
              "north": "Cliff.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "cliff_offset": CLIFF_OFFSET,
              "env": ("Color(1, 0.88, 0.74, 1)", 1.4, "Color(0.7, 0.74, 0.82, 1)", "Color(0.72, 0.78, 0.86, 1)",
                      "Color(0.82, 0.86, 0.9, 1)")},
    # `cliff_offset`: tebing digeser ke luar garis tabrakannya supaya pintu, peti, dan pemain di dekat dinding
    # tidak tertimbun; lihat `CLIFF_OFFSET`.
    # `rock_offset`: batu gua digeser ke luar garis tabrakannya; lihat `CAVE_*` di atas `cliff_path()`.
    # Gudang di bawah tanah: lantai papan, dinding batu, kanal garam di selatan, cahaya obor redup.
    "vault": {"scene": "SaltVault", "map": "eastern_salt_vault", "land": "res://assets/textures/mat_stone_brick.tres",
              "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_planks.tres",
              "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
              "env": ("Color(1, 0.8, 0.6, 1)", 0.7, "Color(0.5, 0.52, 0.6, 1)", "Color(0.06, 0.07, 0.09, 1)",
                      "Color(0.18, 0.2, 0.24, 1)")},
    # Tambang Kobold: lantai gua, rel tanah, dinding batu, sungai bawah tanah di selatan, cahaya tungku jingga.
    "mine": {"scene": "GreyMine", "map": "eastern_grey_mine", "land": "res://assets/textures/mat_cave.tres",
             "base": "res://assets/textures/mat_cave_rock.tres", "road": "res://assets/textures/mat_patch_dirt.tres",
             "north": "CaveRock.tscn", "south": "Fence.tscn", "trees": "CaveCliff.tscn", "rock_offset": 2.0,
             "env": ("Color(1, 0.76, 0.5, 1)", 0.75, "Color(0.56, 0.5, 0.46, 1)", "Color(0.05, 0.04, 0.04, 1)",
                     "Color(0.2, 0.15, 0.12, 1)")},
    # Menara Dawnspire: lantai bata, tembok batu di utara, parit di selatan, cahaya pagi.
    "tower": {"scene": "SevenTowers", "map": "eastern_seven_towers", "land": "res://assets/textures/mat_stone_brick.tres",
              "base": "res://assets/textures/mat_cliff.tres", "road": "res://assets/textures/mat_patch_cobble.tres",
              "north": "StoneWall.tscn", "south": "Fence.tscn", "trees": "Pine.tscn",
              "env": ("Color(1, 0.86, 0.7, 1)", 1.3, "Color(0.72, 0.7, 0.76, 1)", "Color(0.7, 0.66, 0.7, 1)",
                      "Color(0.8, 0.76, 0.78, 1)")},
    # Rawa malam purnama: jalan papan, semak dan pinus, cahaya bulan kebiruan, cahaya pemeran (`ActorFill`).
    "pool": {"scene": "SunkenPool", "map": "eastern_sunken_pool", "land": "res://assets/textures/mat_grass_dark.tres",
             "base": "res://assets/textures/mat_mound_grass.tres", "road": "res://assets/textures/mat_planks.tres",
             "north": "Bush.tscn", "south": "Fence.tscn", "trees": "Pine.tscn", "fill": True,
             "env": ("Color(0.62, 0.7, 0.96, 1)", 0.8, "Color(0.52, 0.58, 0.82, 1)", "Color(0.08, 0.1, 0.2, 1)",
                     "Color(0.26, 0.32, 0.46, 1)")},
}


def map_exit(s, name, x, target, spawn, required_flag=""):
    shape = s.sub("BoxShape3D", f"{name}Shape", size="Vector3(1, 2, 3.8)")
    props = dict(transform=xf(x, 0, ROAD_Z), collision_layer=0, monitorable="false",
                 script=s.res("Script", "res://scripts/world/MapExit.gd"),
                 target_scene_path=f'"{target}"', spawn_id=f'"{spawn}"')
    if required_flag:
        props["required_flag"] = f'"{required_flag}"'
    s.node(f'[node name="{name}" type="Area3D" parent="Story"]', **props)
    s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}"]',
           transform=xf(0, 1, 0), shape=shape)


def south_exit(s, target, spawn, flag=""):
    """Pintu di ujung bawah lorong masuk selatan; letaknya diisi `dungeon_bends.bend()`. Dengan `flag` terkunci dulu."""
    shape = s.sub("BoxShape3D", "SouthExitShape", size="Vector3(3.8, 2, 1)")
    s.node('[node name="SouthExit" type="Area3D" parent="Story"]', transform=xf(0, 0, 0), collision_layer=0, monitorable="false",
           script=s.res("Script", "res://scripts/world/MapExit.gd"), target_scene_path=f'"{target}"', spawn_id=f'"{spawn}"',
           **({"required_flag": f'"{flag}"'} if flag else {}))
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/SouthExit"]', transform=xf(0, 1, 0), shape=shape)


def side_bar(s, side, half, flag, locked_dialogue):
    """Palang di celah pintu barat atau timur sampai tuasnya (`flag`) ditarik, dan bisa diperiksa."""
    sign = 1 if side == "E" else -1
    bars = s.sub("BoxShape3D", "SideBarShape", size="Vector3(0.4, 3, 4.2)")
    s.node('[node name="SideBar" type="StaticBody3D" parent="Story"]', transform=xf(sign * (half - 0.1), 0, ROAD_Z),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{flag}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/SideBar"]', transform=xf(0, 1.5, 0), shape=bars)
    for i, z in enumerate((-1.05, 1.05), start=1):
        prop(s, f"Bar{i}", P + "Barricade.tscn", 0, z, 90, 0.7, parent="Story/SideBar")
    s.node(f'[node name="SideBarLocked" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(sign * (half - 1.3), 0, ROAD_Z), dialogue_id=f'"{locked_dialogue}"', blocked_by_flag=f'"{flag}"')


def south_bar(s, flag, locked_dialogue):
    """Palang di ujung lorong masuk selatan sampai `flag` menyala; letaknya diisi `dungeon_bends.bend()`."""
    bars = s.sub("BoxShape3D", "SouthBarShape", size="Vector3(4, 3, 0.4)")
    s.node('[node name="SouthBar" type="StaticBody3D" parent="Story"]', transform=xf(0, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{flag}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/SouthBar"]', transform=xf(0, 1.5, 0), shape=bars)
    for i, x in enumerate((-1.0, 1.0), start=1):
        prop(s, f"Bar{i}", P + "Barricade.tscn", x, 0, 0, 0.7, parent="Story/SouthBar")
    s.node(f'[node name="SouthBarLocked" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(0, 0, 0), dialogue_id=f'"{locked_dialogue}"', blocked_by_flag=f'"{flag}"')


def chest(s, n, x, z, table="ch4_chain_post"):
    s.node(f'[node name="Chest" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/RandomLootChest.tscn")}]',
           transform=xf(x, 0, z), chest_id=f'"{table}_{n}"', loot_table_id=f'"{table}_{n}"')


# Ukuran `CaveRock.tscn` (diukur dari mesh-nya): menjorok 2,1 ke dalam garis, dan sepanjang garis dari -2,36
# sampai +2,84 dari pusatnya. `CaveCliff.tscn` sebagai "pohon" berputar acak, skala sampai 1,2, dan bergeser
# 0,3, jadi jangkauannya sampai sekitar 5,7 ke segala arah; barisnya harus lebih jauh dari itu supaya tidak
# melewati tembok. Di sisi pintu, batunya dipasang sebagai node tampilan terpisah (tabrakannya tetap di garis
# asli) yang pusatnya diatur supaya ujungnya berhenti tepat di tepi utara celah pintu (z -1,6). Sisi
# selatan pintu memakai pagar seperti tepi selatan: batu setinggi 4 unit di sana berdiri di antara kamera
# dan pemain, sehingga menutupinya di ambang pintu.
CAVE_TREE_DISTANCE = 5.8
CAVE_DOOR_ROCKS = {
    "EastNorth": "20.0, -5.24, 20.0, -3.64",   # arah +z: ujung +2,84 di z -1,6
    "WestNorth": "-20.0, -3.16, -20.0, -4.76",  # arah -z: ujung -2,36 di z -1,6
}
CAVE_DOOR_FENCES = ("EastSouth", "WestSouth")


def tidy(value):
    """Bilangan bulat ditulis tanpa `.0`, seperti angka yang ditulis tangan."""
    return int(value) if float(value).is_integer() else round(value, 3)


def cave_door_rocks(half, north):
    """Batu tampilan di sisi utara celah pintu: ujungnya tetap berhenti di z -1,6, dan jumlahnya mengikuti
    kedalaman ruang (satu batu tiap 1,6 unit)."""
    extra = 1.6 * max(0, round((north - branch.DEFAULT_NORTH) / 1.6))
    if half == EAST_X and not extra:
        return CAVE_DOOR_ROCKS
    return {"EastNorth": f"{half}, {round(-5.24 - extra, 2)}, {half}, -3.64",
            "WestNorth": f"-{half}, -3.16, -{half}, {round(-4.76 - extra, 2)}"}


def cliff_door_rocks(half):
    """Seperti `cave_door_rocks()` untuk `Cliff.tscn`: satu tebing di tiap sisi, ujungnya berhenti di z -1,6
    supaya celah pintunya tidak tertutup. Panjangnya cukup sampai z -9,6, melewati ruang terdalam."""
    return {"EastNorth": f"{half}, -6.58, {half}, -4.98", "WestNorth": f"-{half}, -4.63, -{half}, -6.23"}


# Terowongan cabang (`tunnel()`): setengah lebar kantong tabrakannya, kedalamannya, dan jarak pohon di
# belakangnya, yang harus melewati ujung belakang mulutnya (3,2 unit).
TUNNEL_HALF, TUNNEL_DEPTH, TUNNEL_TREES = 1.2, 1.7, 5.4
# Tebing `Cliff.tscn` melewati ujung garisnya sekitar 3,4 unit (lihat `CLIFF_OFFSET`), jadi dindingnya dibuka
# lebih lebar supaya tebingnya tidak menonjol di dalam mulut terowongan.
CLIFF_TUNNEL_GAP = 4.7


def split_north(half, north, doors, tunnels, gap_pieces):
    """Dinding utara dibagi di tiap pintu dan terowongan: (nama, titik, pakai potongan). Tabrakannya tetap
    menyambung; di terowongan ia menjorok ke luar menjadi kantong yang bisa dimasuki."""
    doors = [(x, gap, False) for x, gap in doors if gap_pieces] + [(x, gap, True) for x, gap in tunnels]
    if not doors:
        return [("North", f"{-half}, {-north}, {half}, {-north}", True)]
    sides, x = [], -half
    for n, (door_x, gap, is_tunnel) in enumerate(sorted(doors), start=1):
        assert door_x - gap > x, f"pintu utara di x {door_x} terlalu dekat dengan tepi atau pintu lain"
        sides.append((f"North{n}", f"{x}, {-north}, {door_x - gap}, {-north}", True))
        if is_tunnel:
            left, right, back = tidy(door_x - TUNNEL_HALF), tidy(door_x + TUNNEL_HALF), tidy(-north - TUNNEL_DEPTH)
            sides.append((f"NorthTunnel{n}", f"{door_x - gap}, {-north}, {left}, {-north}, {left}, {back}, "
                          f"{right}, {back}, {right}, {-north}, {door_x + gap}, {-north}", None))
            sides.append((f"NorthDoor{n}", f"{door_x - gap}, {back}, {door_x + gap}, {back}", False))
        else:
            sides.append((f"NorthDoor{n}", f"{door_x - gap}, {-north}, {door_x + gap}, {-north}", False))
        x = door_x + gap
    sides.append((f"North{len(doors) + 1}", f"{x}, {-north}, {half}, {-north}", True))
    return sides


def channel(s, n, x, north):
    """Kanal selebar 3 unit yang memotong ruang; hanya jembatannya yang bisa dilewati."""
    water(s, f"Channel{n}", x, round((5 - north - 3.4) / 2, 3), 3, round(north + 8.4, 3), shores="Vector4(1, 1, 0, 0)")
    # Jembatannya di jalan utama, dilebarkan dari 2 ke 3 unit supaya menyambung selebar jalannya.
    wide = "Transform3D(0, 0, 1, 0, 1, 0, -1.5, 0, 0, %s, 0, %s)" % (tidy(x), tidy(ROAD_Z))
    s.node(f'[node name="Bridge{n}" parent="Props" instance={s.res("PackedScene", P + "CanalBridge.tscn")}]', transform=wide)
    for side, z0, z1 in (("North", -north, ROAD_Z - 1.5), ("South", ROAD_Z + 1.5, 4.6)):
        shape = s.sub("BoxShape3D", f"Channel{n}{side}Shape", size=f"Vector3(2.6, 3, {round(z1 - z0, 3)})")
        s.node(f'[node name="Channel{n}{side}" type="CollisionShape3D" parent="Walls"]',
               transform=xf(x, 1.5, round((z0 + z1) / 2, 3)), shape=shape)


def cliff_path(n, west, east, encounters, theme="chain", name="", map_id="", spec=None, south_entry=None):
    """Kerangka satu layar lorong barat-timur; `west`/`east` = (scene, spawn[, required_flag]).

    `west` atau `east` `None` = buntu: tepinya tertutup penuh. `name`/`map_id` mengganti nama scene dan peta
    tema. `n` boleh ID layar cabang, dengan ukuran, kanal, dan sekatnya di `spec` (`ch4_branch_layout.py`).
    `south_entry` = (scene, spawn) jalan masuk di dinding selatan, untuk layar yang didatangi dengan berjalan ke
    atas; lorongnya dibentuk `dungeon_bends.bend()`, titik masuknya `from_south`."""
    t, spec = THEMES[theme], spec or {}
    half, bridge = float(spec.get("half", EAST_X)), spec.get("bridge", False)
    if name:
        north = branch.BRIDGE_NORTH if bridge else branch.DEFAULT_NORTH
    else:
        north = branch.room_north(theme, n)
    south = 3.0 if bridge else 4.6
    links = [] if name else [link for link in branch.ends(theme, n) if isinstance(link[0], float)]
    town = {} if name else branch.BRANCHES.get(theme, {}).get("town", {})
    kinds = [(side, options.get("door", "mine")) for side, _, _, options in links]
    s = Scene()
    tunnels = [(x, branch.TUNNEL_GAPS[kind]) for x, kind in kinds]
    doors = []
    if town.get("room") == n:
        kind = town.get("door", "mine")
        doors.append((town["x"], branch.DOOR_KINDS[kind]["gap"]))
    s.door_gaps = tunnels + doors
    # Dibaca `bend_screen()` untuk membuat ulang tanah dan dindingnya mengikuti jalur yang berbelok.
    s.frame = {
        "name": name or f"{t['scene']}{str(n).upper()}", "map": map_id or f"{t['map']}_{n}", "theme": theme, "room": n,
        "half": half, "north": north, "south": south, "bridge": bridge, "channels": sorted(spec.get("channels", [])),
        "west": bool(west), "east": bool(east), "entry": bool(south_entry), "encounters": encounters, "rail": spec.get("rail", False), "dry": t.get("dry", False),
        "doors": [(x, kind, True) for x, kind in kinds] + ([(town["x"], town.get("door", "mine"), False)] if doors else []),
        "land": t["land"], "base": t["base"], "road": t["road"], "wall": t["north"], "fence": t["south"], "fence_length": 2.0,
        "backdrop": t["trees"], "offset": t.get("rock_offset", 0.0), "thick": bool(t.get("rock_offset") or t.get("cliff_offset")),
        "lamp": LAMPS.get(theme), "fill": ("Color(0.75, 0.8, 1, 1)", 0.8, 16.0) if t.get("fill") else None}
    s.node(f'[node name="{name or t["scene"] + str(n).upper()}" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id=f'"{map_id or t["map"] + "_" + str(n)}"')
    # Kamera berhenti sebelum tepi ruang, jadi bagian luar tembok tidak memenuhi layar.
    reach = max(half - CAMERA_MARGIN, 0.0)
    s.node('[node name="CameraRig" parent="."]',
           follow_limits=f"Rect2({tidy(-reach)}, {tidy(-north + 2.6)}, {tidy(reach * 2)}, {tidy(north - 0.6)})")
    environment(s, *t["env"])
    s.node('[node name="Ground" type="StaticBody3D" parent="."]')
    for part in ("Props", "Actors", "Story"):
        s.node(f'[node name="{part}" type="Node3D" parent="."]')
    s.node('[node name="Walls" type="StaticBody3D" parent="."]')
    s.node('[node name="Boundary" type="Node3D" parent="."]')
    floor = s.sub("BoxShape3D", "FloorShape", size="Vector3(110, 1, 110)")
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Ground"]',
           transform=xf(0, -0.5, 0), shape=floor)
    # Daratan dari kaki tebing (z -8) sampai z 5; di selatannya sungai yang tidak bisa diinjak. Kedua kotak
    # bersambung tanpa tumpang tindih: permukaan atasnya sama tinggi (y 0), jadi bagian yang menumpuk
    # berkedip (z-fighting), paling jelas di Kolam Bulan Tenggelam. Kanal memotong `LandMain`, dan airnya
    # berhenti tepat di tepi sungai (z 5) dengan alasan yang sama.
    channels = sorted(spec.get("channels", []))
    if bridge:
        land(s, "LandMain", 0, 0.4, 52, 5.8, t["land"])
        patch(s, "Road", t["road"], 0, ROAD_Z, tidy(half * 2 + 2), 3.0)
        water(s, "River", 0, 9, 52, 11.4)
        water(s, "Moat", 0, -9.5, 52, 14)
        for i, x in enumerate((-17.0, -3.0, 12.0)):
            prop(s, f"FarTower{i + 1}", P + "FortTower.tscn", x, -9.5 - i % 2, 0, 1.2, y=-1.2)
    else:
        top = -(north + 3.4)
        edges = [-26.0] + [x + side for x in channels for side in (-1.5, 1.5)] + [26.0]
        for i, (x0, x1) in enumerate(zip(edges[::2], edges[1::2]), start=1):
            suffix = "" if not channels else str(i)
            land(s, f"LandMain{suffix}", tidy((x0 + x1) / 2), tidy((top + 5) / 2), tidy(x1 - x0), tidy(5 - top), t["land"])
            r0, r1 = max(x0, -half - 1.0), min(x1, half + 1.0)
            patch(s, f"Road{suffix}", t["road"], tidy((r0 + r1) / 2), ROAD_Z, tidy(r1 - r0), 3.0)
        land(s, "CliffBase", 0, tidy(top - 3), 52, 6, t["base"])
        if t.get("dry"):
            # Tanpa sungai: daratannya berlanjut ke selatan pagar.
            land(s, "FarBank", 0, 9, 52, 8, t["land"])
        else:
            water(s, "River", 0, 9, 52, 8)
        for i, x in enumerate(channels, start=1):
            channel(s, i, x, north)
    river = s.sub("BoxShape3D", "RiverShape", size="Vector3(60, 3, 8)")
    s.node('[node name="River" type="CollisionShape3D" parent="Walls"]', transform=xf(0, 1.5, 9.6), shape=river)

    boundary = s.res("Script", "res://scripts/world/TownBoundary.gd")
    cliff, fence = s.res("PackedScene", P + t["north"]), s.res("PackedScene", P + t["south"])
    pine = s.res("PackedScene", P + t["trees"])
    offset, cliff_offset = t.get("rock_offset", 0.0), t.get("cliff_offset", 0.0)
    # Potongan tebal menutupi celah pintu bila berjajar sampai tepinya, jadi sisi pintunya ditata sendiri.
    is_thick = bool(offset or cliff_offset)
    rocks = cave_door_rocks(half, north) if offset else cliff_door_rocks(half)
    # Batu gua sudah berada di belakang bingkai pintu kota, jadi dindingnya hanya dibuka di terowongan.
    if cliff_offset:
        tunnels = [(x, CLIFF_TUNNEL_GAP) for x, _ in tunnels]
    north_sides = split_north(half, north, doors, tunnels, not offset)
    tree_rows = 0 if bridge else 2
    for side, points, piece, length, rows in (
            *((side, points, cliff if solid else None, 1.6, tree_rows) for side, points, solid in north_sides),
            *((("EastNorth", f"{half}, {-north}, {half}, -1.6", cliff, 1.6, 0 if bridge else 1),
               ("EastSouth", f"{half}, 2.6, {half}, {south}", cliff, 1.6, 0)) if east else
              (("East", f"{half}, {-north}, {half}, {south}", cliff, 1.6, 0 if bridge else 1),)),
            ("South", f"{half}, {south}, {-half}, {south}", fence, 2.0, 0),
            *((("WestSouth", f"{-half}, {south}, {-half}, 2.6", cliff, 1.6, 0),
               ("WestNorth", f"{-half}, -1.6, {-half}, {-north}", cliff, 1.6, 0 if bridge else 1)) if west else
              (("West", f"{-half}, {south}, {-half}, {-north}", cliff, 1.6, 0 if bridge else 1),))):
        if side.startswith("NorthTunnel"):
            s.node(f'[node name="{side}" type="Node3D" parent="Boundary"]', script=boundary,
                   points=f"PackedVector2Array({points})")
            continue
        if is_thick and side in rocks:
            # Tabrakan saja di garis asli, lalu batunya sendiri tanpa tebing atau pohon di belakang.
            s.node(f'[node name="{side}" type="Node3D" parent="Boundary"]', script=boundary,
                   points=f"PackedVector2Array({points})")
            s.node(f'[node name="{side}Rocks" type="Node3D" parent="Boundary"]', script=boundary,
                   points=f"PackedVector2Array({rocks[side]})", piece=piece, piece_length=length,
                   piece_offset=offset or cliff_offset)
            continue
        if is_thick and side in CAVE_DOOR_FENCES:
            piece, length, rows = fence, 2.0, 0
        shift = offset or cliff_offset
        extra = {"piece_offset": shift} if shift and piece == cliff else {}
        distance = CAVE_TREE_DISTANCE if offset else 2.2 + shift
        if piece is None:
            # Celah di belakang pintu: tabrakan dan pohon saja; pohonnya di belakang bingkai pintu.
            distance = max(distance, 3.6)
            if any(points.startswith(f"{x - gap}, {tidy(-north - TUNNEL_DEPTH)},") for x, gap in tunnels):
                distance = max(distance, TUNNEL_TREES) - TUNNEL_DEPTH + (1.6 if offset else 0.0)
        else:
            extra = {"piece": piece, "piece_length": length, **extra}
        s.node(f'[node name="{side}" type="Node3D" parent="Boundary"]', script=boundary,
               points=f"PackedVector2Array({points})", trees=f"Array[PackedScene]([{pine}])", tree_rows=rows,
               tree_distance=distance, tree_spacing=2.4, **extra)

    # Celah pintu di tepi timur/barat ditutup kantong tabrakan berbentuk U di belakangnya, supaya pemain
    # tidak berjalan keluar tembok selama `MapExit`-nya belum aktif (flag belum menyala, baru muncul di
    # atasnya, atau sekembali dari pertarungan). Tanpa `piece`, jadi hanya tabrakan.
    for side, sign, used in (("EastCap", 1.0, bool(east)), ("WestCap", -1.0, bool(west))):
        if not used:
            continue
        edge, back = half * sign, (half + CAP_DEPTH) * sign
        points = f"{edge}, -1.6, {back}, -1.6, {back}, 2.6, {edge}, 2.6"
        if sign < 0:
            points = f"{edge}, 2.6, {back}, 2.6, {back}, -1.6, {edge}, -1.6"
        s.node(f'[node name="{side}" type="Node3D" parent="Boundary"]', script=boundary,
               points=f"PackedVector2Array({points})")
    if west:
        map_exit(s, "WestExit", -(half - EXIT_INSET), *west)
    if east:
        map_exit(s, "EastExit", half - EXIT_INSET, *east)
    if south_entry:
        south_exit(s, *south_entry)
    for side, other, spawn, options in ([] if name else branch.ends(theme, n)):
        if side in ("W", "E") and "lock" in options:
            side_bar(s, side, half, options["lock"], options["inspect"])
        elif side == "S" and "lock" in options:
            south_bar(s, options["lock"], options["inspect"])
    for side, other, spawn, options in links:
        tunnel(s, f"Tunnel{str(other).upper()}", side, north, options.get("door", "mine"), room_scene(theme, other),
               spawn, options.get("lock", ""), options.get("inspect", ""))
    if town.get("room") == n:
        north_door(s, "DoorTown", town["x"], north, town.get("door", "mine"),
                   f"res://scenes/world/chapter4/{town['scene']}.tscn", town["spawn"], town["flag"], town["bar"])
    if encounters:
        s.node('[node name="EncounterManager" type="Node" parent="."]',
               script=s.res("Script", "res://scripts/world/EncounterManager.gd"))
    if t.get("fill"):
        s.node('[node name="ActorFill" type="OmniLight3D" parent="."]', transform=xf(0, 4, 4),
               light_color="Color(0.75, 0.8, 1, 1)", light_energy=0.8, omni_range=30.0, light_cull_mask=2)
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")')
    return s


# Jarak langkah antarpertarungan acak di jalan utama; di layar yang berbelok diperpanjang menurut panjang jalurnya.
MAIN_STEPS, BRANCH_STEPS = (22, 38), (26, 44)
PLANS = {}
# Tema dungeon Timur; layar utamanya selalu punya `from_west` dan `from_east`.
EASTERN = ("chain", "vault", "pool", "mine", "tower")


def bend_screen(s):
    """Membelokkan satu layar dungeon. Bentuknya dicatat supaya `write_spawns()` memakai posisi yang sama."""
    frame = s.frame
    if s.nodes and '"ActorFill1"' in "".join(s.nodes):
        frame["fill"] = ("Color(0.8, 0.84, 1, 1)", 0.7, 14.0)
    plan = dungeon_bends.bend(s, land, patch, water, xf)
    if plan is None:
        assert not frame["entry"], f"{frame['name']}: jalan masuk selatan butuh layar yang bisa dibelokkan"
        print("LURUS", frame["name"])
    else:
        PLANS[frame["map"]] = (frame, plan)
    return prop_spacing.clear(s)


def write_spawns(maps):
    """Titik masuk dan jarak pertarungan acak semua layar yang dibelokkan, dihitung dari letak lurusnya."""
    for map_id, (frame, plan) in PLANS.items():
        theme, room, edge = frame["theme"], frame["room"], tidy(frame["half"] - 4)
        is_named = map_id == "eastern_burrowdeep_tunnel_nine"
        spawns = {name: [x, 0, ROAD_Z] for name, x, used in (("from_west", -edge, frame["west"]), ("from_east", edge, frame["east"]))
                  if used or (theme in EASTERN and isinstance(room, int) and not is_named)}
        if not is_named:
            spawns.update(branch.door_spawns(theme, room))
        entry = maps[map_id]
        if theme not in EASTERN:
            # Susunan layarnya hanya di `links`, jadi titik masuk yang tidak dipakai lagi ikut hilang.
            entry["spawns"] = dict.fromkeys((["from_south"] if frame["entry"] else []) + list(spawns))
        assert set(spawns) | ({"from_south"} if frame["entry"] else set()) == set(entry["spawns"]), (map_id, set(spawns) ^ set(entry["spawns"]))
        first = next(iter(entry["spawns"])) if theme not in EASTERN or not isinstance(room, int) else (
            "from_east" if theme in ("pool", "mine", "tower") else "from_west")
        moved = dungeon_bends.map_spawns(plan, spawns)
        if frame["entry"]:
            moved["from_south"], first = [tidy(plan.entry[0]), 0, tidy(plan.entry[1])], "from_south"
        entry["spawns"] = {name: moved[name] for name in entry["spawns"]}
        entry["player_spawn"] = moved[first]
        if "random_encounters" in entry:
            low, high = MAIN_STEPS if isinstance(room, int) else BRANCH_STEPS
            ratio = plan.length_ratio()
            entry["random_encounters"].update(min_distance=round(low * ratio), max_distance=round(high * ratio))


def room_scene(theme, room):
    return f"res://scenes/world/chapter4/{THEMES[theme]['scene']}{str(room).upper()}.tscn"


def north_door(s, name, x, north, kind, target, spawn, flag="", locked_dialogue=""):
    """Pintu di dinding utara. Dengan `flag` pintunya baru bisa dipakai setelah flag itu menyala; sebelumnya
    di tempat yang sama ada benda yang memutar `locked_dialogue`."""
    prop(s, f"{name}Frame", P + ("MineEntrance.tscn" if kind == "mine" else "StoneDoorway.tscn"), x, -north)
    z = round(-north + branch.DOOR_KINDS[kind]["point"], 2)
    s.node(f'[node name="{name}" parent="Story" instance={s.res("PackedScene", "res://scenes/world/DoorPortal3D.tscn")}]',
           transform=xf(x, 0, z), target_scene_path=f'"{target}"', spawn_id=f'"{spawn}"',
           **({"required_flag": f'"{flag}"'} if flag else {}))
    if flag:
        s.node(f'[node name="{name}Locked" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
               transform=xf(x, 0, z), dialogue_id=f'"{locked_dialogue}"', blocked_by_flag=f'"{flag}"')


def tunnel(s, name, x, north, kind, target, spawn, flag="", locked_dialogue=""):
    """Terowongan terbuka di dinding utara menuju cabang: melangkah masuk langsung pindah layar. Dengan `flag`
    mulutnya dipalang sampai flag itu menyala, dan palangnya bisa diperiksa (`locked_dialogue`)."""
    prop(s, f"{name}Mouth", P + ("TunnelMouth.tscn" if kind == "mine" else "TunnelArch.tscn"), x, -north)
    shape = s.sub("BoxShape3D", "TunnelExitShape", size="Vector3(2.2, 2, 1)")
    s.node(f'[node name="{name}" type="Area3D" parent="Story"]', transform=xf(x, 0, round(-north - 0.95, 2)),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
           target_scene_path=f'"{target}"', spawn_id=f'"{spawn}"', **({"required_flag": f'"{flag}"'} if flag else {}))
    s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}"]', transform=xf(0, 1, 0),
           shape=shape)
    if flag:
        bars = s.sub("BoxShape3D", "TunnelBarShape", size="Vector3(2.4, 3, 0.4)")
        s.node(f'[node name="{name}Bar" type="StaticBody3D" parent="Story"]', transform=xf(x, 0, round(-north + 0.1, 2)),
               script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{flag}"')
        s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}Bar"]', transform=xf(0, 1.5, 0),
               shape=bars)
        prop(s, "Bar", P + "Barricade.tscn", 0, 0, scale=0.7, parent=f"Story/{name}Bar")
        s.node(f'[node name="{name}Locked" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
               transform=xf(x, 0, round(-north + 1.1, 2)), dialogue_id=f'"{locked_dialogue}"', blocked_by_flag=f'"{flag}"')


def flood(s, x, flag, inspect_dialogue, inspect_x):
    """Air setinggi dada yang menutup jalan sampai `flag` menyala, beserta benda yang diperiksa di depannya."""
    mesh = s.sub("PlaneMesh", "FloodMesh", material=s.res("Material", "res://assets/textures/mat_water.tres"),
                 size="Vector2(4, 9.2)")
    shape = s.sub("BoxShape3D", "FloodShape", size="Vector3(4, 3, 9.2)")
    s.node('[node name="Flood" type="StaticBody3D" parent="Story"]', transform=xf(x, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{flag}"')
    s.node('[node name="Water" type="MeshInstance3D" parent="Story/Flood"]', transform=xf(0, 0.35, 0), mesh=mesh)
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Flood"]', transform=xf(0, 1.5, 0),
           shape=shape)
    s.node(f'[node name="FloodInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(inspect_x, 0, ROAD_Z), dialogue_id=f'"{inspect_dialogue}"', blocked_by_flag=f'"{flag}"')


def gate_bars(s, parent):
    """Palang yang menutup selebar ruang (9,2 unit) tanpa celah, selebar tabrakan gerbangnya."""
    for i, z in enumerate((-3.1, 0.0, 3.1), start=1):
        prop(s, f"Bar{i}", P + "Barricade.tscn", 0, z, 90, parent=parent)


def boss_room(s, npc_id, x, facing, flag, dialogue_id, dialogue_ids=None):
    """Bos menghadang di jalan (`facing` CharacterSprite3D.Facing) dengan palang di belakangnya sampai `flag`;
    pemicu selebar jalan 3,6 unit di depannya."""
    side = 1 if x > 0 else -1
    extra = {"dialogue_ids": f'Array[String](["{dialogue_ids}"])'} if dialogue_ids else {}
    s.node(f'[node name="Boss" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(x, 0, ROAD_Z), npc_id=f'"{npc_id}"', facing=facing, blocked_by_flag=f'"{flag}"', **extra)
    gate = s.sub("BoxShape3D", "BossGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="BossGate" type="StaticBody3D" parent="Story"]', transform=xf(x + 1.6 * side, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{flag}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/BossGate"]',
           transform=xf(0, 1.5, 0), shape=gate)
    gate_bars(s, "Story/BossGate")
    trigger = s.sub("BoxShape3D", "BossTriggerShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="BossTrigger" type="Area3D" parent="Story"]', transform=xf(x - 3.6 * side, 0, 0),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id=f'"{dialogue_id}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/BossTrigger"]',
           transform=xf(0, 1, 0), shape=trigger)


def is_near_door(s, x, margin=0.6):
    return any(abs(x - door_x) < gap + margin for door_x, gap in s.door_gaps)


def lamps(s, prefix, path, half=20.0, z=-3.9):
    """Tiga lampu di dinding utara, kecuali yang menutupi pintu."""
    for i, x in enumerate((-0.6 * half, 0.0, 0.6 * half)):
        if not is_near_door(s, x):
            prop(s, f"{prefix}{i + 1}", P + path, round(x, 2), z)


def decorate(s, rng, items):
    for i, (path, x, z, yaw) in enumerate(items):
        prop(s, f"Prop{i + 1}", P + path, x, z, yaw)
    # Batu kecil di tepi tebing, jauh dari jalan.
    for i in range(6):
        x, z = round(rng.uniform(-17, 17), 2), round(rng.uniform(-4.0, -3.2), 2)
        yaw, scale = rng.uniform(0, 360), round(rng.uniform(0.6, 0.9), 2)
        if not is_near_door(s, x):
            prop(s, f"Pebble{i + 1}", P + "Rock.tscn", x, z, yaw, scale)


def build_1():
    s = cliff_path(1, (EAST_FORD, "from_chain_post"), (chain_scene(2), "from_west"), True)
    decorate(s, random.Random(41), [("FarmCart.tscn", -6.0, -2.9, 100), ("Sack.tscn", -4.6, -3.2, 20),
                                    ("Tent.tscn", 7.0, -3.0, 180), ("Crate.tscn", 10.4, 3.4, 0),
                                    ("RedMarker.tscn", 12.6, -2.9, 0)])
    return s


def build_2():
    s = cliff_path(2, (chain_scene(1), "from_east"), (chain_scene(3), "from_west"), True)
    decorate(s, random.Random(42), [("Barricade.tscn", -4.0, 3.5, 0), ("Crate.tscn", -9.0, -3.1, 0),
                                    ("Barrel.tscn", 9.4, 3.4, 0), ("LogPile.tscn", 13.0, -3.2, 0)])
    chest(s, 2, 4.0, -3.0)
    return s


def build_3():
    s = cliff_path(3, (chain_scene(2), "from_east"), (chain_scene(4), "from_west"), False)
    decorate(s, random.Random(43), [("WatchTower.tscn", 11.0, -3.6, 180), ("Crate.tscn", 7.6, -3.2, 0),
                                    ("Barrel.tscn", -9.4, 3.4, 0)])
    rest = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    s.node(f'[node name="RestFire" parent="Actors" instance={rest}]', transform=xf(-3.0, 0, -2.6),
           dialogue_ids='Array[String](["field_ch4_chain_post_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    chest(s, 3, 4.0, -3.0)
    return s


def build_4():
    # Jalan pintas di timur turun langsung ke Eastwatch setelah buku pemeriksa diambil.
    s = cliff_path(4, (chain_scene(3), "from_east"), (EAST_FORD, "from_chain_post", "ch4_ledger_found"), False)
    decorate(s, random.Random(44), [("WatchTower.tscn", 14.0, -3.6, 180), ("Tent.tscn", 12.4, 3.0, 0),
                                    ("RedMarker.tscn", 6.2, -3.0, 0), ("Crate.tscn", -8.0, -3.2, 0)])
    # Kepala Pemeriksa menghadang di jalan sampai kalah (`victory_flag` `ch4_s1_boss_won`).
    s.node(f'[node name="Inspector" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch4_plague_inspector"', facing=2,
           blocked_by_flag='"ch4_s1_boss_won"')
    gate = s.sub("BoxShape3D", "PostGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="PostGate" type="StaticBody3D" parent="Story"]', transform=xf(9.6, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_s1_boss_won"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/PostGate"]',
           transform=xf(0, 1.5, 0), shape=gate)
    gate_bars(s, "Story/PostGate")
    # Selebar jalan, lebih dari 1,5 unit dari kedua spawn; syarat dan penjaga anti-ulang di `trigger_condition`.
    trigger = s.sub("BoxShape3D", "PostTriggerShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="PostTrigger" type="Area3D" parent="Story"]', transform=xf(4.4, 0, 0),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_s1_05_chain_post"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/PostTrigger"]',
           transform=xf(0, 1, 0), shape=trigger)
    chest(s, 4, 13.0, -2.8)
    return s


def vault_torches(s):
    lamps(s, "Torch", "Torch.tscn")


def build_vault_1():
    # Tangga turun dari kantor bea; kembali ke sana lewat barat.
    s = cliff_path(1, ("res://scenes/world/chapter4/interiors/BrineportCustoms.tscn", "from_salt_vault"),
                   (vault_scene(2), "from_west"), True, "vault")
    vault_torches(s)
    decorate(s, random.Random(51), [("Sack.tscn", -12.0, -3.2, 0), ("Sack.tscn", -11.0, -3.0, 40),
                                    ("Crate.tscn", 6.0, -3.2, 0), ("Barrel.tscn", 9.0, 3.4, 0)])
    return s


def build_vault_2():
    # Tuas pintu air (`ch4_vault_sluice_1`) menyurutkan kanal di layar 3.
    s = cliff_path(2, (vault_scene(1), "from_east"), (vault_scene(3), "from_west"), True, "vault")
    vault_torches(s)
    decorate(s, random.Random(52), [("Shelf.tscn", -8.0, -3.6, 0), ("Shelf.tscn", -5.6, -3.6, 0),
                                    ("Sack.tscn", 10.0, 3.4, 0), ("Barrel.tscn", 13.0, -3.2, 0)])
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    prop(s, "SluiceWheel", P + "Anvil.tscn", 6.0, -3.4)
    s.node(f'[node name="Sluice" parent="Story" instance={inspect}]', transform=xf(6.0, 0, -2.6),
           dialogue_id='"field_ch4_salt_vault_sluice"', blocked_by_flag='"ch4_vault_sluice_1"')
    chest(s, 2, -2.0, -3.0, "ch4_salt_vault")
    return s


def build_vault_3():
    s = cliff_path(3, (vault_scene(2), "from_east"), (vault_scene(4), "from_west"), True, "vault")
    vault_torches(s)
    decorate(s, random.Random(53), [("Crate.tscn", -9.0, -3.2, 0), ("Sack.tscn", -6.0, 3.4, 0)])
    # Air pasang menutup jalan ke timur sampai pintu air di layar 2 diputar.
    flood = s.sub("PlaneMesh", "FloodMesh", material=s.res("Material", "res://assets/textures/mat_water.tres"),
                  size="Vector2(4, 9.2)")
    shape = s.sub("BoxShape3D", "FloodShape", size="Vector3(4, 3, 9.2)")
    s.node('[node name="Flood" type="StaticBody3D" parent="Story"]', transform=xf(8.0, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_vault_sluice_1"')
    s.node('[node name="Water" type="MeshInstance3D" parent="Story/Flood"]', transform=xf(0, 0.35, 0), mesh=flood)
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Flood"]', transform=xf(0, 1.5, 0),
           shape=shape)
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="FloodInspect" parent="Story" instance={inspect}]', transform=xf(5.4, 0, 0.5),
           dialogue_id='"inspect_ch4_salt_vault_flooded"', blocked_by_flag='"ch4_vault_sluice_1"')
    chest(s, 3, 13.0, -3.0, "ch4_salt_vault")
    return s


def build_vault_4():
    # Ruang pompa: sekali istirahat gratis (`ch4_vault_rested`), bukan titik simpan.
    s = cliff_path(4, (vault_scene(3), "from_east"), (vault_scene(5), "from_west"), False, "vault")
    vault_torches(s)
    decorate(s, random.Random(54), [("Furnace.tscn", -2.0, -3.6, 0), ("Barrel.tscn", 2.0, -3.2, 0)])
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for name, dialogue, key in (("Pump", "field_ch4_salt_vault_pump", "blocked_by_flag"),
                                ("PumpUsed", "inspect_ch4_salt_vault_pump_used", "required_flag")):
        s.node(f'[node name="{name}" parent="Story" instance={inspect}]', transform=xf(-2.0, 0, -2.6),
               dialogue_id=f'"{dialogue}"', **{key: '"ch4_vault_rested"'})
    return s


def build_vault_5():
    # Ruang peti Bulan Darah: Ondine menghadang sampai kalah; tangga timur naik ke dermaga Brineport.
    s = cliff_path(5, (vault_scene(4), "from_east"),
                   ("res://scenes/world/chapter4/Brineport.tscn", "from_salt_vault", "ch4_blood_moon_found"), False,
                   "vault")
    vault_torches(s)
    decorate(s, random.Random(55), [("Crate.tscn", 11.0, -3.2, 0), ("Crate.tscn", 12.2, -3.0, 30),
                                    ("Crate.tscn", 13.4, -3.2, 0), ("Barrel.tscn", 11.0, 3.4, 0)])
    s.node(f'[node name="Ondine" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(8.0, 0, ROAD_Z), npc_id='"boss_ch4_ondine_vass"', facing=2,
           dialogue_ids='Array[String](["field_ch4_ondine_hall"])', blocked_by_flag='"ch4_s2_boss_won"')
    gate = s.sub("BoxShape3D", "VaultGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="VaultGate" type="StaticBody3D" parent="Story"]', transform=xf(9.6, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_s2_boss_won"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/VaultGate"]',
           transform=xf(0, 1.5, 0), shape=gate)
    gate_bars(s, "Story/VaultGate")
    trigger = s.sub("BoxShape3D", "VaultTriggerShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="VaultTrigger" type="Area3D" parent="Story"]', transform=xf(4.4, 0, 0),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_s2_05_salt_vault"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/VaultTrigger"]',
           transform=xf(0, 1, 0), shape=trigger)
    chest(s, 5, 14.6, -2.8, "ch4_salt_vault")
    return s


def pool_scene(n):
    return f"res://scenes/world/chapter4/SunkenPool{n}.tscn"


HOWLFEN = "res://scenes/world/chapter4/Howlfen.tscn"


def build_pool_1():
    # Dari gerbang barat Howlfen ke timur layar 1, lalu terus ke barat.
    s = cliff_path(1, (pool_scene(2), "from_east"), (HOWLFEN, "from_pool"), True, "pool")
    decorate(s, random.Random(61), [("Stump.tscn", -6.0, -3.2, 0), ("FallenLog.tscn", 6.0, 3.4, 20),
                                    ("Lamp.tscn", 12.0, -3.4, 0)])
    return s


def build_pool_2():
    s = cliff_path(2, (pool_scene(3), "from_east"), (pool_scene(1), "from_west"), True, "pool")
    decorate(s, random.Random(62), [("Rock.tscn", -8.0, 3.4, 0), ("FallenLog.tscn", 4.0, -3.2, 70),
                                    ("Stump.tscn", 10.0, 3.4, 0)])
    chest(s, 2, -12.0, -3.0, "ch4_sunken_pool")
    return s


def build_pool_3():
    # Pintu air tua (`ch4_pool_drained`) di sisi utara; airnya menutup jalan ke barat.
    s = cliff_path(3, (pool_scene(4), "from_east"), (pool_scene(2), "from_west"), True, "pool")
    decorate(s, random.Random(63), [("Rock.tscn", 10.0, 3.4, 0), ("Stump.tscn", -12.0, 3.4, 0)])
    prop(s, "SluiceGate", P + "TrailGate.tscn", 4.0, -3.8, 0, 0.6)
    s.node(f'[node name="Lever" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(4.0, 0, -2.6), dialogue_id='"field_ch4_sunken_pool_lever"', blocked_by_flag='"ch4_pool_drained"')
    flood(s, -8.0, "ch4_pool_drained", "inspect_ch4_sunken_pool_flooded", -5.4)
    chest(s, 3, -13.0, -3.0, "ch4_sunken_pool")
    return s


def build_pool_4():
    s = cliff_path(4, (pool_scene(5), "from_east"), (pool_scene(3), "from_west"), False, "pool")
    decorate(s, random.Random(64), [("Rock.tscn", -2.0, -3.4, 0), ("Rock.tscn", 6.0, -3.2, 40),
                                    ("Rock.tscn", 0.0, 3.4, 80)])
    rest = s.res("PackedScene", "res://scenes/world/NPC.tscn")
    s.node(f'[node name="RestFire" parent="Actors" instance={rest}]', transform=xf(3.0, 0, -2.6),
           dialogue_ids='Array[String](["field_ch4_sunken_pool_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


def build_pool_5():
    # Kolam bulan: Alpha menghadap ke timur (ke pemain) sampai kalah; jalan setapak barat naik ke Howlfen.
    s = cliff_path(5, (HOWLFEN, "from_pool", "ch4_moonmad_cured"), (pool_scene(4), "from_west"), False, "pool")
    decorate(s, random.Random(65), [("Rock.tscn", -12.0, -3.4, 0), ("Rock.tscn", -11.0, 3.4, 60)])
    boss_room(s, "boss_ch4_moonmad_alpha", -8.0, 6, "ch4_s3_boss_won", "ch4_s3_05_sunken_pool")
    chest(s, 5, -14.6, 3.0, "ch4_sunken_pool")
    return s


def mine_scene(n):
    return f"res://scenes/world/chapter4/GreyMine{n}.tscn"


BURROWDEEP = "res://scenes/world/chapter4/Burrowdeep.tscn"


def mine_lamps(s):
    lamps(s, "Torch", "Torch.tscn")


def build_mine_1():
    # Penampungan: meja mandor dan buku daftar tepat di dalam pintu timur (4.4.4 saat masuk, pemain di 16, 0,5).
    # Ren sudah di sana sejak pertama kali masuk sampai tambang ditutup; jangan memberinya `required_flag` dari
    # flag yang baru dinyalakan akhir dialog itu.
    s = cliff_path(1, (mine_scene(2), "from_east"), (BURROWDEEP, "from_mine"), False, "mine")
    mine_lamps(s)
    decorate(s, random.Random(71), [("DocumentDesk.tscn", 12.7, -2.3, 0), ("Crate.tscn", 9.0, -3.2, 0),
                                    ("Crate.tscn", 10.2, -3.0, 30), ("Barrel.tscn", -8.0, 3.4, 0)])
    story = [("MineTrigger", "ch4_s4_04_grey_mine")]
    for name, dialogue in story:
        shape = s.sub("BoxShape3D", f"{name}Shape", size="Vector3(0.2, 2, 0.2)")
        s.node(f'[node name="{name}" type="Area3D" parent="Story"]', transform=xf(0, 0, -30),
               collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
               dialogue_id=f'"{dialogue}"', triggers_on_map_entered="true")
        s.node(f'[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/{name}"]',
               transform=xf(0, 1, 0), shape=shape)
    s.node(f'[node name="Ren" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(13.0, 0, -0.8), npc_id='"npc_ch3_ren"', facing=6,
           dialogue_ids='Array[String](["field_ch4_mine_ren"])',
           blocked_by_flag='"ch4_mine_sealed"')
    return s


def build_mine_2():
    s = cliff_path(2, (mine_scene(3), "from_east"), (mine_scene(1), "from_west"), True, "mine")
    mine_lamps(s)
    decorate(s, random.Random(72), [("Minecart.tscn", 6.0, -3.0, 90), ("OrePile.tscn", -4.0, -3.2, 0),
                                    ("Barrel.tscn", 10.0, 3.4, 0)])
    chest(s, 2, -12.0, -3.0, "ch4_grey_mine")
    return s


def build_mine_3():
    # Lorong bercabang: papan kapur (Corvina menunjuk barat).
    s = cliff_path(3, (mine_scene(4), "from_east"), (mine_scene(2), "from_west"), True, "mine")
    mine_lamps(s)
    decorate(s, random.Random(73), [("OrePile.tscn", 8.0, -3.2, 0), ("Crystal.tscn", -6.0, -3.4, 20)])
    prop(s, "OldTunnel", P + "CollapsedTunnel.tscn", -1.5, -4.0)
    prop(s, "Sign", P + "RedMarker.tscn", 2.0, -2.8)
    s.node(f'[node name="SignInspect" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
           transform=xf(2.0, 0, -1.8), dialogue_id='"field_ch4_grey_mine_sign"')
    chest(s, 3, -13.0, -3.0, "ch4_grey_mine")
    return s


def build_mine_4():
    s = cliff_path(4, (mine_scene(5), "from_east"), (mine_scene(3), "from_west"), False, "mine")
    mine_lamps(s)
    decorate(s, random.Random(74), [("Crystal.tscn", -2.0, -3.4, 0), ("Rock.tscn", 6.0, -3.2, 40)])
    s.node(f'[node name="RestFire" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(3.0, 0, -2.6), dialogue_ids='Array[String](["field_ch4_grey_mine_campfire"])', prompt_key='"rest"')
    s.node(f'[node name="Campfire" parent="Actors/RestFire" instance={s.res("PackedScene", P + "Campfire.tscn")}]')
    return s


def build_mine_5():
    # Lori macet menutup rel ke barat sampai remnya dilepas (`ch4_mine_cart_moved`).
    s = cliff_path(5, (mine_scene(6), "from_east"), (mine_scene(4), "from_west"), True, "mine")
    mine_lamps(s)
    decorate(s, random.Random(75), [("OrePile.tscn", 10.0, -3.2, 0), ("Rock.tscn", -12.0, 3.4, 0)])
    shape = s.sub("BoxShape3D", "CartShape", size="Vector3(2, 3, 9.2)")
    s.node('[node name="Cart" type="StaticBody3D" parent="Story"]', transform=xf(-6.0, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag='"ch4_mine_cart_moved"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/Cart"]', transform=xf(0, 1.5, 0),
           shape=shape)
    prop(s, "Minecart", P + "Minecart.tscn", 0, 0.5, 90, parent="Story/Cart")
    # Bijih yang tumpah menutup sisa lorong, supaya tidak ada celah yang tampak bisa dilewati.
    for i, (z, yaw) in enumerate(((-3.8, 30), (-2.4, 0), (-1.0, 75), (2.1, 120), (3.6, 60)), start=1):
        prop(s, f"Ore{i}", P + "OrePile.tscn", 0, z, yaw, parent="Story/Cart")
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    s.node(f'[node name="CartBlocked" parent="Story" instance={inspect}]', transform=xf(-3.8, 0, ROAD_Z),
           dialogue_id='"inspect_ch4_grey_mine_cart_blocked"', blocked_by_flag='"ch4_mine_cart_moved"')
    s.node(f'[node name="Brake" parent="Story" instance={inspect}]', transform=xf(-2.0, 0, -2.6),
           dialogue_id='"field_ch4_grey_mine_cart"', blocked_by_flag='"ch4_mine_cart_moved"')
    chest(s, 5, -13.0, -3.0, "ch4_grey_mine")
    return s


def build_mine_6():
    s = cliff_path(6, (mine_scene(7), "from_east"), (mine_scene(5), "from_west"), True, "mine")
    mine_lamps(s)
    decorate(s, random.Random(76), [("Crystal.tscn", 4.0, -3.4, 0), ("Crystal.tscn", 5.4, -3.2, 50),
                                    ("Barrel.tscn", -6.0, -3.2, 0), ("Barrel.tscn", -7.0, -3.0, 20)])
    chest(s, 6, -12.0, -3.0, "ch4_grey_mine")
    return s


def build_mine_7():
    # Dudukan meriam: mesin penggali menghadang; setelah menang, 4.4.5b memindahkan rombongan ke Burrowdeep.
    s = cliff_path(7, None, (mine_scene(6), "from_west"), False, "mine")
    mine_lamps(s)
    decorate(s, random.Random(77), [("Crystal.tscn", -14.0, -3.4, 0), ("OrePile.tscn", -12.0, 3.4, 0),
                                    ("Furnace.tscn", -16.0, -3.0, 0)])
    boss_room(s, "boss_ch4_soul_excavator", -8.0, 6, "ch4_s4_boss_won", "ch4_s4_05_cannon_seat")
    return s


def build_tunnel_nine():
    # Lorong sembilan (sub-story Skrit): buntu di barat, pemicu pertarungan di belokan sebelas.
    s = cliff_path(1, None, (BURROWDEEP, "from_tunnel_nine"), True, "mine", "BurrowdeepTunnelNine",
                   "eastern_burrowdeep_tunnel_nine")
    mine_lamps(s)
    decorate(s, random.Random(79), [("Rock.tscn", -14.0, -3.0, 0), ("Rock.tscn", -13.0, 3.4, 40),
                                    ("OrePile.tscn", 6.0, -3.2, 0)])
    shape = s.sub("BoxShape3D", "LanternTriggerShape", size="Vector3(1.2, 2, 9.2)")
    s.node('[node name="LanternTrigger" type="Area3D" parent="Story"]', transform=xf(-6.0, 0, 0),
           collision_layer=0, monitorable="false", script=s.res("Script", "res://scripts/world/StoryTrigger.gd"),
           dialogue_id='"ch4_sub_skrit_tunnel_end"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/LanternTrigger"]',
           transform=xf(0, 1, 0), shape=shape)
    return s


def tower_scene(n):
    return f"res://scenes/world/chapter4/SevenTowers{n}.tscn"


DAWNSPIRE = "res://scenes/world/chapter4/DawnspireBastion.tscn"


def tower_lamps(s):
    lamps(s, "Lamp", "Lamp.tscn", z=-3.8)


def mirror_room(s, screen, positions, plaque_x, gate_x):
    """Ruang lensa: cermin ke-k (urutan prasasti) di `positions[k]`; pintu cahaya di `gate_x` sampai menyala."""
    lit = f"ch4_tower_{screen}_lit"
    inspect = s.res("PackedScene", "res://scenes/world/Inspectable.tscn")
    for k, x in enumerate(positions, start=1):
        prop(s, f"Mirror{k}", P + "RuneStand.tscn", x, -3.4)
        s.node(f'[node name="MirrorTurn{k}" parent="Story" instance={inspect}]', transform=xf(x, 0, -2.4),
               dialogue_id=f'"field_ch4_tower_mirror_{screen}_{k}"', blocked_by_flag=f'"{lit}"')
    s.node(f'[node name="Plaque" parent="Story" instance={inspect}]', transform=xf(plaque_x, 0, -2.4),
           dialogue_id=f'"field_ch4_tower_plaque_{screen}"')
    shape = s.sub("BoxShape3D", "LightGateShape", size="Vector3(0.8, 3, 9.2)")
    s.node('[node name="LightGate" type="StaticBody3D" parent="Story"]', transform=xf(gate_x, 0, 0),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), blocked_by_flag=f'"{lit}"')
    s.node('[node name="CollisionShape3D" type="CollisionShape3D" parent="Story/LightGate"]',
           transform=xf(0, 1.5, 0), shape=shape)
    gate_bars(s, "Story/LightGate")
    s.node(f'[node name="LightGateInspect" parent="Story" instance={inspect}]', transform=xf(gate_x + 2.4, 0, ROAD_Z),
           dialogue_id='"inspect_ch4_tower_light_gate"', blocked_by_flag=f'"{lit}"')


def build_tower_1():
    s = cliff_path(1, (tower_scene(2), "from_east"), (DAWNSPIRE, "from_towers"), True, "tower")
    tower_lamps(s)
    decorate(s, random.Random(81), [("Barrel.tscn", 8.0, -3.2, 0), ("Crate.tscn", -6.0, 3.4, 0)])
    return s


def build_tower_2():
    # Ruang lensa pertama: fajar (-2), siang (6), senja (2).
    s = cliff_path(2, (tower_scene(3), "from_east"), (tower_scene(1), "from_west"), True, "tower")
    tower_lamps(s)
    mirror_room(s, 2, (-2.0, 6.0, 2.0), 10.0, -8.0)
    chest(s, 2, -13.0, -3.0, "ch4_seven_towers")
    return s


def build_tower_3():
    s = cliff_path(3, (tower_scene(4), "from_east"), (tower_scene(2), "from_west"), True, "tower")
    tower_lamps(s)
    decorate(s, random.Random(83), [("Barrel.tscn", 6.0, -3.2, 0), ("Rock.tscn", -8.0, 3.4, 0)])
    chest(s, 3, -12.0, -3.0, "ch4_seven_towers")
    return s


def build_tower_4():
    # Ruang lensa kedua: fajar (4), siang (-4), senja (8), malam (0).
    s = cliff_path(4, (tower_scene(5), "from_east"), (tower_scene(3), "from_west"), True, "tower")
    tower_lamps(s)
    mirror_room(s, 4, (4.0, -4.0, 8.0, 0.0), 12.0, -8.0)
    return s


def build_tower_5():
    s = cliff_path(5, (tower_scene(6), "from_east"), (tower_scene(4), "from_west"), False, "tower")
    tower_lamps(s)
    prop(s, "Altar", P + "Table.tscn", 3.0, -3.4)
    s.node(f'[node name="Chapel" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(3.0, 0, -2.4), dialogue_ids='Array[String](["field_ch4_tower_chapel"])', prompt_key='"rest"')
    chest(s, 5, -12.0, -3.0, "ch4_seven_towers")
    return s


def build_tower_6():
    # Kamar Margravine: Regent menghadang; Margravine di balik tirai setelah Regent kalah. 4.5.5b turun ke Bastion.
    s = cliff_path(6, None, (tower_scene(5), "from_west"), False, "tower")
    tower_lamps(s)
    prop(s, "Bed", P + "Bed.tscn", -16.0, -3.0)
    boss_room(s, "boss_ch4_regent_thorne", -8.0, 6, "ch4_s5_boss_won", "ch4_s5_05_seven_towers")
    s.node(f'[node name="Margravine" parent="Actors" instance={s.res("PackedScene", "res://scenes/world/NPC.tscn")}]',
           transform=xf(-14.0, 0, -1.6), npc_id='"npc_ch4_margravine_isadora"', facing=6,
           dialogue_ids='Array[String](["field_ch4_margravine"])', required_flag='"ch4_s5_boss_won"')
    return s


PARTITIONS = {"chain": ("Fence", 2.0), "vault": ("StoneWall", 4.0), "mine": ("Fence", 2.0), "pool": ("Bush", 1.3),
              "tower": ("StoneWall", 4.0)}
# Tebal tabrakan sekat yang potongannya tebal, selebar gambarnya; bawaannya 0,3.
PARTITION_THICKNESS = {"vault": 0.7, "tower": 0.7}
LAMPS = {"vault": "Torch.tscn", "mine": "Torch.tscn", "tower": "Lamp.tscn", "pool": "Lamp.tscn"}


def build_branch(theme, room):
    """Satu layar cabang dari `ch4_branch_layout.py`."""
    data = branch.BRANCHES[theme]
    spec = data["rooms"][room]
    exits = {"W": None, "E": None, "S": None}
    for side, other, spawn, options in branch.ends(theme, room):
        if side in exits:
            exits[side] = (room_scene(theme, other), spawn, *([options["lock"]] if "lock" in options else []))
    s = cliff_path(room, exits["W"], exits["E"], spec.get("encounter", True), theme, spec=spec, south_entry=exits["S"])
    north = branch.room_north(theme, room)
    if theme in LAMPS and not spec.get("bridge"):
        lamps(s, "Light", LAMPS[theme], spec["half"], round(-north + 0.7, 2))
    piece, length = PARTITIONS[theme]
    for i, (x, z0, z1) in enumerate(spec.get("partitions", []), start=1):
        s.node(f'[node name="Partition{i}" type="Node3D" parent="Boundary"]',
               script=s.res("Script", "res://scripts/world/TownBoundary.gd"),
               points=f"PackedVector2Array({x}, {z0}, {x}, {z1})", piece=s.res("PackedScene", f"{P}{piece}.tscn"),
               piece_length=length, tree_rows=0,
               **({"wall_thickness": PARTITION_THICKNESS[theme]} if theme in PARTITION_THICKNESS else {}))
    if spec.get("rail"):
        # Dua batang rel di sepanjang jalan; tanpa tabrakan.
        bar = s.sub("BoxMesh", "RailMesh", material=s.res("Material", "res://assets/textures/mat_iron.tres"),
                    size=f"Vector3({spec['half'] * 2}, 0.06, 0.1)")
        for i, z in enumerate((-0.05, 1.05), start=1):
            s.node(f'[node name="Rail{i}" type="MeshInstance3D" parent="Ground"]', transform=xf(0, 0.035, z), mesh=bar)
    for i, (path, x, z, yaw) in enumerate(spec.get("props", []), start=1):
        prop(s, f"Prop{i}", f"{P}{path}.tscn", x, z, yaw)
    for name in ("lever", "note"):
        if name not in spec:
            continue
        x, z, dialogue, path = spec[name]
        if path:
            prop(s, f"{name.title()}Prop", f"{P}{path}.tscn", x, round(z - 1.0, 2), 90 if path == "Minecart" else 0)
        lock = next((o["lock"] for *_, o in data["links"] if "lock" in o), "")
        s.node(f'[node name="{name.title()}" parent="Story" instance={s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]',
               transform=xf(x, 0, z), dialogue_id=f'"{dialogue}"',
               **({"blocked_by_flag": f'"{lock}"'} if name == "lever" else {}))
    if "chest" in spec:
        chest(s, room, *spec["chest"], data["table"])
    return s


def write_maps():
    """`spawns` pintu utara di layar utama dan seluruh data peta layar cabang, dari tata letak yang sama."""
    path = ROOT / "data/json/maps.json"
    table = json.loads(path.read_text(encoding="utf-8"))
    maps = table.get("maps", table)
    for theme, data in branch.BRANCHES.items():
        prefix = THEMES[theme]["map"]
        for room in {end[0] for link in data["links"] for end in link[:2] if isinstance(end[0], int)}:
            maps[f"{prefix}_{room}"]["spawns"].update(branch.door_spawns(theme, room))
        for room, spec in data["rooms"].items():
            edge = tidy(spec["half"] - 4)
            sides = {side for side, *_ in branch.ends(theme, room)}
            spawns = {name: [x, 0, ROAD_Z] for side, name, x in
                      (("W", "from_west", -edge), ("E", "from_east", edge)) if side in sides}
            spawns.update(branch.door_spawns(theme, room))
            entry = {"display_name": f"{data['titles'][room[0]]} ({room[1]}/4)", "bgm": "bgm_dungeon_tension",
                     "player_spawn": next(iter(spawns.values())), "spawns": spawns, "objectives_of": "eastern_map"}
            if spec.get("encounter", True):
                low, high = data["level"]
                entry["random_encounters"] = {"encounter_id": data["encounter"], "min_distance": 26, "max_distance": 44,
                                              "level_range": {"min": low, "max": high}}
            maps[f"{prefix}_{room}"] = entry
        town = data["town"]
        # Tingginya milik kotanya (teras), jadi tidak diubah di sini.
        height = maps[town["map"]]["spawns"].get(town["spawn"], [0, 0, 0])[1]
        maps[town["map"]]["spawns"][town["spawn"]] = [town["position"][0], height, town["position"][1]]
    write_spawns(maps)
    path.write_text(json.dumps(table, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    for name, build in (("ChainPost1", build_1), ("ChainPost2", build_2), ("ChainPost3", build_3),
                        ("ChainPost4", build_4), ("SaltVault1", build_vault_1), ("SaltVault2", build_vault_2),
                        ("SaltVault3", build_vault_3), ("SaltVault4", build_vault_4), ("SaltVault5", build_vault_5),
                        ("SunkenPool1", build_pool_1), ("SunkenPool2", build_pool_2), ("SunkenPool3", build_pool_3),
                        ("SunkenPool4", build_pool_4), ("SunkenPool5", build_pool_5),
                        ("GreyMine1", build_mine_1), ("GreyMine2", build_mine_2), ("GreyMine3", build_mine_3),
                        ("GreyMine4", build_mine_4), ("GreyMine5", build_mine_5), ("GreyMine6", build_mine_6),
                        ("GreyMine7", build_mine_7), ("BurrowdeepTunnelNine", build_tunnel_nine),
                        ("SevenTowers1", build_tower_1), ("SevenTowers2", build_tower_2), ("SevenTowers3", build_tower_3),
                        ("SevenTowers4", build_tower_4), ("SevenTowers5", build_tower_5), ("SevenTowers6", build_tower_6)):
        path = OUT / f"{name}.tscn"
        path.write_text(bend_screen(build()).text(), encoding="utf-8", newline="\n")
        print("TULIS", path)
    for theme, data in branch.BRANCHES.items():
        for room in data["rooms"]:
            path = OUT / f"{THEMES[theme]['scene']}{room.upper()}.tscn"
            path.write_text(bend_screen(build_branch(theme, room)).text(), encoding="utf-8", newline="\n")
            print("TULIS", path)
    write_maps()
