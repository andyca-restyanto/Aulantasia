"""Gaya visual enam kota Timur, sama dengan kota Chapter 5: kamera, latar, hiasan kecil, dan teras (`ch5_terrain.py`).
Dipakai `build_ch4_towns.py` saat menulis scene kotanya."""
import build_ch4_towns as towns
import ch5_terrain as terrain
from ch5_terrain import backdrop_of

WOOD = [("Barrel", 0.9), ("Crate", 0.9), ("LogPile", 0.8), ("Stump", 0.9), ("Bush", 0.8)]
HARBOR = [("Barrel", 0.9), ("Crate", 0.9), ("Sack", 1.0)]
MINE = [("OrePile", 0.8), ("Barrel", 0.9), ("Crate", 0.9), ("Rock", 0.6)]

LOOKS = {
    "hollow": {
        # Ek raksasa di petak kosong deret utara: yang di selatan jalan hanya terlihat sekilas dari kamera rendah.
        "decor": [("AncientTree", 5.0, -9.4, 20, 0.7), ("AncientTree", -22.0, -9.6, 80, 0.62)],
        "backdrop": backdrop_of("mat_grass_dark", ["Tree", "Pine"], [("House", -30.0, -23.8, 12), ("HouseSlate", 10.0, -24.0, -8)]),
        "clutter": {"gap": WOOD, "fringe": [("Stump", 0.8), ("LogPile", 0.8)], "verge": [("Bush", 0.55), ("Stump", 0.7)]}},
    "brineport": {
        "backdrop": backdrop_of("mat_sand", ["Pine"], [("Warehouse", -29.0, -24.0, 8), ("House", -8.0, -23.8, -8), ("HouseSlate", 12.0, -24.0, 6)]),
        "clutter": {"gap": HARBOR, "fringe": HARBOR, "verge": [("Sack", 0.9), ("Barrel", 0.8)]}},
    "howlfen": {
        "backdrop": backdrop_of("mat_grass_dark", ["Pine"], [("House", -20.0, -24.0, 8), ("House", 14.0, -24.2, -10)]),
        "clutter": {"gap": WOOD, "fringe": [("Stump", 0.8), ("Rock", 0.6)], "verge": [("Bush", 0.55), ("Rock", 0.4)]}},
    "burrowdeep": {
        "backdrop": backdrop_of("mat_cave", ["CaveRock"], [("HouseSlate", -20.0, -24.6, 8), ("HouseSlate", 9.0, -24.6, -8)], spacing=5.4, rows=(-24.0, -31.0)),
        "clutter": {"gap": [*MINE, ("Crystal", 0.5)], "fringe": MINE, "verge": [("Rock", 0.45), ("Crystal", 0.35)]}},
    "sunscar": {
        "backdrop": backdrop_of("mat_sand", ["Rock"], [("HouseSlate", -30.0, -23.8, 10), ("House", -8.0, -24.0, -8), ("HouseSlate", 13.0, -24.2, 6), ("House", 33.0, -23.8, 8)]),
        "clutter": {"gap": [("Sack", 1.0), ("Barrel", 0.9), ("Crate", 0.9), ("Rock", 0.5)],
                    "fringe": [("Sack", 1.0), ("Barrel", 0.8)], "verge": [("Rock", 0.4), ("Sack", 0.9)]},
        "terraces": {"spans": [(None, None, 1.2)], "wall": "mat_stone_brick", "rail": "Balustrade"}},
    "dawnspire": {
        "backdrop": backdrop_of("mat_grass", ["Pine"], [("HouseSlate", -31.0, -23.8, 8), ("House", -19.0, -24.0, -6), ("FortTower", -7.0, -24.4, 0),
                                                        ("HouseSlate", 5.0, -24.0, -8), ("House", 18.0, -23.8, 8), ("FortTower", 31.0, -24.4, 0)]),
        "clutter": {"gap": [("Crate", 0.9), ("Barrel", 0.9), ("Sack", 1.0), ("Bush", 0.8)],
                    "fringe": [("Crate", 0.8), ("Barrel", 0.8)], "verge": [("Bush", 0.55)]},
        "terraces": {"spans": [(None, None, 1.2)], "wall": "mat_stone_brick", "rail": "Balustrade"}},
}


def styled_towns():
    """`TOWNS` Chapter 4 yang sudah dilengkapi gayanya."""
    result = {}
    for town, data in towns.TOWNS.items():
        if town not in LOOKS:
            continue
        look = {**data, "folder": "chapter4", "camera": terrain.TOWN_CAMERA, "near_clearance": terrain.NEAR_CLEARANCE,
                "south_tree_distance": terrain.SOUTH_TREE_DISTANCE, **LOOKS[town]}
        look["decor"] = data["decor"] + LOOKS[town].get("decor", [])
        result[town] = {**look, "decor": look["decor"] + terrain.clutter(town, look)}
    return result


def build(town, data):
    plain, towns.TOWNS[town] = towns.TOWNS[town], data
    scene = towns.build_town(town)
    towns.TOWNS[town] = plain
    terrain.add_look(scene, data)
    terrain.add_terraces(scene, data)
    return scene.text().replace("props/Fence.tscn", "props/FenceLow.tscn")
