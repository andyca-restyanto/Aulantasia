"""Tata letak cabang dungeon Chapter 4: delapan layar tambahan (`a1`-`a4`, `b1`-`b4`) untuk tiap dungeon.

Hanya data; dibaca `build_ch4_dungeons.py`, yang membuat scene-nya sekaligus menulis `spawns` di `maps.json`.
Satu baris `links` = satu sambungan dua arah, jadi pintu dan titik kembalinya selalu berpasangan.

Ujung sambungan: (layar, sisi). Layar berupa nomor (jalan utama) atau ID cabang. Sisi `"W"`/`"E"` adalah
`MapExit` di tepi layar, dan angka adalah letak X terowongan terbuka di dinding utara: `MapExit` di dalam
mulutnya, jadi pemain pindah begitu melangkah masuk (layar seberangnya sebaiknya dimulai dari `"S"`, jalan
masuk di dinding selatan, supaya arahnya sama), dan titik kembalinya (`door_spawns()`) cukup jauh di
depannya supaya tidak bolak-balik. `lock` = flag tuas yang membuka palang jalan pintas di kedua ujungnya
sekaligus. Bentuknya: `mine` (mulut tambang) atau `stone` (lengkung batu). Pintu keluar kota (`town`) tetap
pintu yang ditekan (`DoorPortal3D`).

Cabang selalu menempel di jalan utama sebelum penghalang yang sama, supaya tidak ada teka-teki atau bos yang
terlewati. `town` adalah pintu keluar kota: palangnya dibuka dari dalam (`flag`), lalu bisa dipakai dua arah.
"""

# x, z posisi; `channels` (x; jembatannya selalu di jalan utama); `partitions` (x, z awal, z akhir); `props` (nama, x, z, yaw).
BRANCHES = {
    "chain": {
        "level": (20, 21), "encounter": "random_ch4_chain_post", "table": "ch4_chain_post",
        "titles": {"a": "Jalur Pintu Air", "b": "Terowongan Rantai"},
        "links": [
            ((2, -3.0), ("a1", "W"), {}),
            (("a1", "E"), ("a2", "W"), {}),
            (("a2", "E"), ("a3", "W"), {}),
            (("a2", 0.0), ("a4", "W"), {}),
            ((3, -10.0), ("b1", "W"), {}),
            (("b1", "E"), ("b2", "W"), {}),
            (("b2", "E"), ("b3", "W"), {}),
            (("b3", 2.0), ("b4", "W"), {}),
            (("a3", 6.0), ("b2", 3.0), {"lock": "ch4_chain_post_winch", "inspect": "inspect_ch4_chain_shortcut_locked"}),
        ],
        "town": {"room": "b4", "x": 3.0, "flag": "ch4_chain_post_exit_open", "bar": "field_ch4_chain_exit_bar",
                 "scene": "EastwatchFord", "map": "eastern_ford", "spawn": "from_pump_house",
                 "position": (17.6, -2.98)},
        "rooms": {
            "a1": {"half": 16, "channels": [-3.0, 5.0],
                   "props": [("Barrel", -10.0, -3.2, 0), ("LogPile", 10.5, -3.2, 0), ("FishingNet", 1.0, 3.4, 0)]},
            "a2": {"half": 18, "north": 6.6, "channels": [-8.0, 9.0], "chest": (14.0, -4.8),
                   "props": [("Crate", -13.0, -5.0, 0), ("Barrel", -4.5, 3.4, 0), ("Rock", 5.0, 3.2, 40)]},
            "a3": {"half": 13, "north": 7.6, "partitions": [(-2.5, -7.6, 1.2)], "chest": (0.6, -5.8), "east": None,
                   "props": [("LogPile", -8.0, -6.0, 0), ("Barrel", 10.5, 3.2, 0)]},
            "a4": {"half": 12, "north": 6.0, "east": None, "chest": (8.6, 2.6), "encounter": False,
                   "lever": (4.0, -4.2, "field_ch4_chain_winch", "Anvil"),
                   "note": (-3.0, -4.2, "inspect_ch4_chain_pump_log", "DocumentDesk"),
                   "props": [("Barrel", -8.4, -4.4, 0), ("Crate", 9.4, -4.2, 0)]},
            "b1": {"half": 15, "partitions": [(-3.0, 4.6, -1.0), (4.0, -4.6, 1.2)],
                   "props": [("Crate", -9.0, 3.2, 0), ("OrePile", 9.0, -3.2, 0)]},
            "b2": {"half": 18, "north": 6.0, "partitions": [(-7.0, -6.0, 1.0)], "chest": (12.0, -4.4),
                   "note": (-11.0, -4.4, "inspect_ch4_chain_old_links", "OrePile"),
                   "props": [("Barrel", -3.0, 3.4, 0), ("Crate", 9.0, 3.2, 20)]},
            "b3": {"half": 14, "north": 7.6, "east": None, "partitions": [(-3.5, 4.6, -2.0)], "chest": (10.4, 2.4),
                   "props": [("LogPile", -8.0, -6.0, 0), ("Rock", 8.0, -5.8, 60)]},
            "b4": {"half": 11, "north": 5.4, "east": None, "encounter": False,
                   "props": [("Barrel", 7.6, -3.8, 0), ("Barrel", 8.4, -3.2, 0), ("Furnace", -3.4, -4.0, 0)]},
        },
    },
    "vault": {
        "level": (21, 22), "encounter": "random_ch4_salt_vault", "table": "ch4_salt_vault",
        "titles": {"a": "Bungker Mesiu", "b": "Saluran Tua"},
        "links": [
            ((2, 10.5), ("a1", "W"), {"door": "stone"}),
            (("a1", "E"), ("a2", "W"), {}),
            (("a1", 2.0), ("a4", "W"), {"door": "stone"}),
            (("a2", "E"), ("a3", "W"), {}),
            ((3, 0.0), ("b1", "W"), {"door": "stone"}),
            (("b1", "E"), ("b2", "W"), {}),
            (("b1", 4.0), ("b3", "W"), {"door": "stone"}),
            (("b2", "E"), ("b4", "W"), {}),
            (("a3", 5.0), ("b3", 3.0), {"door": "stone", "lock": "ch4_vault_blast_door",
                                        "inspect": "inspect_ch4_vault_shortcut_locked"}),
        ],
        "town": {"room": "b4", "x": 2.0, "door": "stone", "flag": "ch4_salt_vault_exit_open",
                 "bar": "field_ch4_vault_exit_bar", "scene": "Brineport", "map": "eastern_brineport",
                 "spawn": "from_vault_hatch", "position": (0.3, 12.2)},
        "rooms": {
            "a1": {"half": 15, "north": 6.0, "partitions": [(-4.0, -6.0, 0.8)],
                   "props": [("Barrel", -9.0, -4.4, 0), ("Barrel", -8.0, -4.6, 0), ("Crate", 8.0, -4.4, 0)]},
            "a2": {"half": 17, "partitions": [(-6.0, 4.6, -1.0), (0.0, -4.6, 1.4), (6.0, 4.6, -1.0)],
                   "props": [("Barrel", -11.0, -3.2, 0), ("Crate", 3.0, 3.2, 0), ("Barrel", 11.0, 3.2, 0)]},
            "a3": {"half": 13, "north": 7.6, "east": None, "chest": (9.4, 2.4),
                   "note": (-3.0, -5.8, "inspect_ch4_vault_powder_log", "Shelf"),
                   "props": [("Barrel", -8.0, -6.0, 0), ("Barrel", -7.0, -5.8, 0), ("Crate", 0.0, -6.0, 15)]},
            "a4": {"half": 11, "north": 6.0, "east": None, "encounter": False, "chest": (7.6, 2.4),
                   "lever": (3.0, -4.2, "field_ch4_vault_blast_lever", "Anvil"),
                   "props": [("Shelf", -4.0, -5.0, 0), ("Shelf", -1.6, -5.0, 0), ("Barrel", 7.6, -4.4, 0)]},
            "b1": {"half": 17, "north": 6.0, "channels": [-6.0, 9.0],
                   "props": [("Sack", -11.0, -4.4, 0), ("Crate", 0.0, 3.2, 0)]},
            "b2": {"half": 18, "channels": [-9.0, 0.0, 9.0], "chest": (4.6, -3.0),
                   "props": [("Barrel", -4.4, -3.2, 0), ("Sack", 13.0, 3.2, 0)]},
            "b3": {"half": 13, "north": 7.6, "east": None, "channels": [-2.5], "chest": (9.0, -5.8),
                   "props": [("Crate", -8.0, -5.8, 0), ("Sack", 9.4, 3.0, 0)]},
            "b4": {"half": 11, "north": 5.4, "east": None, "encounter": False,
                   "note": (-4.0, -3.6, "inspect_ch4_vault_smuggler_marks", "Crate"),
                   "props": [("Barrel", 7.6, -3.8, 0), ("Sack", 6.6, 3.0, 0)]},
        },
    },
    # Tiga dungeon berikut berjalan ke barat: pemain datang dari timur.
    "pool": {
        "level": (22, 22), "encounter": "random_ch4_east_marsh", "table": "ch4_sunken_pool",
        "titles": {"a": "Kuil Pantulan", "b": "Gua Akar Kabut"},
        "links": [
            ((2, -3.0), ("a1", "E"), {"door": "stone"}),
            (("a1", "W"), ("a2", "E"), {}),
            (("a2", "W"), ("a3", "E"), {}),
            (("a3", -2.0), ("a4", "E"), {"door": "stone"}),
            ((3, 11.0), ("b1", "E"), {}),
            (("b1", "W"), ("b2", "E"), {}),
            (("b1", -2.0), ("b3", "E"), {}),
            (("b2", "W"), ("b4", "E"), {}),
            (("a2", 3.0), ("b3", -4.0), {"door": "stone", "lock": "ch4_pool_mirror_turned",
                                         "inspect": "inspect_ch4_pool_shortcut_locked"}),
        ],
        "town": {"room": "b4", "x": -2.0, "flag": "ch4_sunken_pool_exit_open", "bar": "field_ch4_pool_exit_bar",
                 "scene": "Howlfen", "map": "eastern_howlfen", "spawn": "from_north_gate", "position": (14.0, -9.6)},
        "rooms": {
            "a1": {"half": 16, "channels": [4.0, -5.0],
                   "props": [("Stump", 10.0, -3.2, 0), ("Rock", 0.0, -3.2, 40)]},
            "a2": {"half": 18, "north": 7.6, "partitions": [(-5.0, -7.6, 0.8)], "chest": (-1.8, -5.8),
                   "note": (9.0, -5.6, "inspect_ch4_pool_mirror_pond", "RuneStand"),
                   "props": [("Rock", 13.0, -5.8, 0)]},
            "a3": {"half": 14, "north": 6.0, "west": None, "channels": [4.0], "chest": (-10.4, 2.4),
                   "props": [("Rock", -8.0, -4.4, 20)]},
            "a4": {"half": 11, "north": 6.6, "west": None, "encounter": False, "chest": (-7.6, 2.4),
                   "lever": (-2.0, -4.8, "field_ch4_pool_mirror_lever", "RuneStand"),
                   "props": []},
            "b1": {"half": 17, "north": 6.0, "partitions": [(4.0, -6.0, 0.8), (-7.0, 4.6, -1.6)],
                   "props": [("FallenLog", 10.0, -4.2, 70), ("Stump", -11.0, -4.4, 0)]},
            "b2": {"half": 16, "channels": [3.0], "partitions": [(-5.0, -4.6, 1.4)], "chest": (-1.8, -3.0),
                   "props": [("Stump", 9.0, -3.2, 0), ("FallenLog", -10.0, 3.2, 20)]},
            "b3": {"half": 14, "north": 7.6, "west": None, "partitions": [(3.0, 4.6, -2.0)], "chest": (-10.4, 2.4),
                   "props": [("AncientTree", -12.2, -6.0, 0), ("Stump", 8.0, -5.8, 0)]},
            "b4": {"half": 11, "north": 5.4, "west": None, "encounter": False,
                   "note": (4.0, -3.6, "inspect_ch4_pool_clan_marks", "Stump"),
                   "props": [("FallenLog", -6.0, 3.2, 10)]},
        },
    },
    "mine": {
        "level": (23, 23), "encounter": "random_ch4_grey_mine", "table": "ch4_grey_mine",
        "titles": {"a": "Rel Lori Kobold", "b": "Galian Uap"},
        "links": [
            ((2, 1.0), ("a1", "E"), {}),
            (("a1", "W"), ("a2", "E"), {}),
            (("a1", 2.0), ("a3", "E"), {}),
            (("a2", "W"), ("a4", "E"), {}),
            ((4, -9.0), ("b1", "E"), {}),
            (("b1", "W"), ("b2", "E"), {}),
            (("b2", "W"), ("b3", "E"), {}),
            (("b3", 1.0), ("b4", "E"), {}),
            (("a4", -3.0), ("b2", 4.0), {"lock": "ch4_mine_steam_vented",
                                         "inspect": "inspect_ch4_mine_shortcut_locked"}),
        ],
        "town": {"room": "b4", "x": -2.0, "flag": "ch4_grey_mine_exit_open", "bar": "field_ch4_mine_exit_bar",
                 "scene": "Burrowdeep", "map": "eastern_burrowdeep", "spawn": "from_mine_terrace",
                 "position": (0.3, 12.2)},
        "rooms": {
            "a1": {"half": 17, "north": 6.0, "rail": True, "partitions": [(-6.0, -6.0, -1.6)],
                   "props": [("OrePile", 9.0, -4.4, 0), ("Crate", -10.0, 3.2, 0), ("OrePile", -11.0, -4.4, 40)]},
            "a2": {"half": 18, "rail": True, "chest": (-13.0, -3.0),
                   "note": (3.0, -3.0, "inspect_ch4_mine_cart_tally", "Minecart"),
                   "props": [("OrePile", 9.0, -3.2, 0), ("OrePile", -4.0, 3.4, 60), ("Crate", -8.0, -3.2, 0)]},
            "a3": {"half": 12, "north": 7.6, "west": None, "partitions": [(2.0, 4.6, -2.0)], "chest": (-8.4, 2.4),
                   "encounter": False,
                   "lever": (-3.0, -5.8, "field_ch4_mine_steam_valve", "Furnace"),
                   "props": [("Crystal", -8.6, -6.0, 0), ("Barrel", 6.0, -5.8, 0)]},
            "a4": {"half": 14, "north": 6.6, "west": None, "rail": True, "chest": (-10.4, 2.6),
                   "props": [("Minecart", 6.0, -4.8, 90), ("OrePile", -9.0, -4.8, 0)]},
            "b1": {"half": 15, "partitions": [(4.0, -4.6, 1.2), (-3.0, 4.6, -1.0)],
                   "props": [("Furnace", 9.0, -3.4, 0), ("Barrel", -8.0, -3.2, 0)]},
            "b2": {"half": 18, "north": 6.6, "channels": [-3.0], "chest": (-9.0, -4.8),
                   "props": [("Crystal", 11.0, -5.0, 0), ("Furnace", -13.0, -4.8, 0)]},
            "b3": {"half": 14, "north": 7.6, "west": None, "partitions": [(6.0, -7.6, 0.8)], "chest": (-10.4, 2.4),
                   "note": (-6.0, -5.8, "inspect_ch4_mine_steam_gauge", "Furnace"),
                   "props": [("Crystal", 10.0, -5.8, 30), ("Barrel", -9.6, -5.8, 0)]},
            "b4": {"half": 11, "north": 5.4, "west": None, "encounter": False,
                   "props": [("Crate", 4.6, -3.8, 0), ("Minecart", -7.6, 3.0, 90)]},
        },
    },
    "tower": {
        "level": (24, 24), "encounter": "random_ch4_seven_towers", "table": "ch4_seven_towers",
        "titles": {"a": "Sayap Arsenal", "b": "Jembatan Antar-Menara"},
        "links": [
            ((3, 0.0), ("a1", "E"), {"door": "stone"}),
            (("a1", "W"), ("a2", "E"), {}),
            (("a2", 5.0), ("a3", "E"), {"door": "stone"}),
            (("a2", "W"), ("a4", "E"), {}),
            ((4, 15.0), ("b1", "E"), {"door": "stone"}),
            (("b1", "W"), ("b2", "E"), {}),
            (("b2", "W"), ("b3", "E"), {}),
            (("b2", -6.0), ("b4", "E"), {"door": "stone"}),
            (("a4", -2.0), ("b2", 6.0), {"door": "stone", "lock": "ch4_towers_portcullis",
                                         "inspect": "inspect_ch4_towers_shortcut_locked"}),
        ],
        "town": {"room": "b4", "x": -2.0, "door": "stone", "flag": "ch4_seven_towers_exit_open",
                 "bar": "field_ch4_towers_exit_bar", "scene": "DawnspireBastion", "map": "eastern_dawnspire",
                 "spawn": "from_inner_court", "position": (19.0, -6.4)},
        "rooms": {
            "a1": {"half": 16, "north": 6.0, "partitions": [(4.0, 4.6, -1.4), (-4.0, -6.0, 1.0)],
                   "props": [("ArmorStand", 9.0, -4.6, 0), ("ArmorStand", 10.6, -4.6, 0), ("Crate", -10.0, 3.2, 0)]},
            "a2": {"half": 18, "north": 7.6, "chest": (-12.0, -5.8),
                   "note": (-2.0, -5.8, "inspect_ch4_towers_arms_list", "Shelf"),
                   "props": [("ArmorStand", 10.0, -6.2, 0), ("TrainingDummy", -6.0, -5.8, 0), ("Table", 0.0, 2.6, 0),
                             ("Crate", 13.0, 2.8, 0)]},
            "a3": {"half": 11, "north": 6.0, "west": None, "encounter": False, "chest": (-7.6, 2.4),
                   "lever": (-2.0, -4.2, "field_ch4_towers_portcullis", "Anvil"),
                   "props": [("ArmorStand", 3.0, -4.8, 0), ("Shelf", -6.4, -5.0, 0)]},
            "a4": {"half": 13, "north": 6.6, "west": None, "partitions": [(4.0, 4.6, -1.6)], "chest": (-9.4, 2.4),
                   "props": [("TrainingDummy", -7.0, -4.8, 0), ("Barrel", 8.0, -5.0, 0)]},
            "b1": {"half": 18, "bridge": True,
                   "props": [("Crate", 6.0, 2.2, 0), ("Barrel", -7.0, -1.3, 0)]},
            "b2": {"half": 16, "north": 6.6, "chest": (0.0, -4.8),
                   "props": [("Barrel", 10.6, 3.0, 0)]},
            "b3": {"half": 16, "bridge": True, "west": None, "chest": (-12.4, -0.6),
                   "note": (-9.0, 1.0, "inspect_ch4_towers_broken_bridge", ""),
                   "props": [("Rock", -14.4, 1.6, 30), ("Rock", 2.0, 2.2, 80)]},
            "b4": {"half": 11, "north": 5.4, "west": None, "encounter": False,
                   "props": [("ArmorStand", 4.0, -4.0, 0), ("Crate", -7.4, -3.8, 0)]},
        },
    },
}

DEFAULT_NORTH = 4.6
# Jembatan: papannya sampai z -2,5, dan di baliknya air atau lava. Pagarnya harus berdiri di atas papan.
BRIDGE_NORTH = 2.2
# Jarak titik interaksi dan titik kembali dari dinding utara, serta lebar yang harus kosong di dinding.
DOOR_KINDS = {"mine": {"point": 1.6, "gap": 3.3}, "stone": {"point": 1.2, "gap": 2.0}}
SPAWN_STEP = 1.2
# Lebar kosong di dinding untuk mulut terowongan. Batunya selebar 3 unit ke tiap sisi, sama dengan `mine`.
TUNNEL_GAPS = {"mine": 3.3, "stone": 2.0}


def room_half(theme, room):
    return 20 if isinstance(room, int) else BRANCHES[theme]["rooms"][room]["half"]


def room_north(theme, room):
    if isinstance(room, int):
        return DEFAULT_NORTH
    spec = BRANCHES[theme]["rooms"][room]
    return BRIDGE_NORTH if spec.get("bridge") else spec.get("north", DEFAULT_NORTH)


def spawn_name(side, other):
    return {"W": "from_west", "E": "from_east", "S": "from_south"}.get(side) or f"from_{other}"


def ends(theme, room):
    """Ujung sambungan milik `room`: (sisi, layar seberang, nama spawn di seberang, opsi)."""
    result = []
    for first, second, options in BRANCHES.get(theme, {}).get("links", []):
        for (own, side), (other, other_side) in ((first, second), (second, first)):
            if own == room:
                result.append((side, other, spawn_name(other_side, own), options))
    return result


def main_exits(theme, room, last):
    """Jalan utama Chapter 5 dan 6: {sisi: (layar seberang, nama spawn di seberang)} untuk layar utama `room`. Bawaannya
    barat-timur; sambungan antara dua nomor di `links` menggantinya (terowongan utara digambar `cliff_path()` sendiri)."""
    links = BRANCHES.get(theme, {}).get("links", [])
    turned = {tuple(sorted((first[0], second[0]))) for first, second, _ in links if isinstance(first[0], int) and isinstance(second[0], int)}
    exits = {}
    if room > 1 and (room - 1, room) not in turned:
        exits["W"] = (room - 1, "from_east")
    if room < last and (room, room + 1) not in turned:
        exits["E"] = (room + 1, "from_west")
    for side, other, spawn, _ in ends(theme, room):
        if isinstance(side, str) and isinstance(other, int):
            assert side not in exits, (theme, room, side)
            exits[side] = (other, spawn)
    return exits


def door_spawns(theme, room):
    """Titik kembali di depan tiap pintu utara `room`, termasuk pintu keluar kota (`from_town`)."""
    north, spawns = room_north(theme, room), {}
    for side, other, _spawn, options in ends(theme, room):
        if isinstance(side, float):
            kind = DOOR_KINDS[options.get("door", "mine")]
            spawns[f"from_{other}"] = [side, 0, round(-north + kind["point"] + SPAWN_STEP, 2)]
    town = BRANCHES.get(theme, {}).get("town", {})
    if town.get("room") == room:
        kind = DOOR_KINDS[town.get("door", "mine")]
        spawns["from_town"] = [town["x"], 0, round(-north + kind["point"] + SPAWN_STEP, 2)]
    return spawns
