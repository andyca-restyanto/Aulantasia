"""Membuat sprite sementara 20 rekrutan serta monster Chapter 6 dengan mewarnai ulang sheet yang sudah ada (tanpa AI).

Jalankan dari folder proyek: python tools/recolor_ch6.py [--only thyra madoc]
Sesudahnya jalankan `build_sprite_normals.py --only char_ch6_` dan `build_sprite_faces.py`, lalu impor.
Hasilnya di assets/sprites/ch6/npc/. Yang gambar aslinya sudah ada (tools/build_sprite_sheets.py) dilewati.
Isolde tidak ada di sini untuk peta: ia memakai sheet NPC-nya sendiri dari Chapter 2, dan hanya sheet arenanya yang dipinjam.
"""
import argparse
import os
from multiprocessing import Pool

import numpy as np
from PIL import Image

import recolor_ch4_npcs as palettes
from build_sprite_sheets import find_source as find_raw
from recolor_ch4_npcs import SCALED_SOURCES, SPRITES, recolor, save
from recolor_ch5_npcs import dwarf_body, tone

OUTPUT = SPRITES / "ch6" / "npc"

# Petarung: sheet peta dan arena dari tokoh yang sama, supaya senjatanya cocok.
FIGHTERS = {
    "char_ch6_aveline": ("char_ch2_lyra", tone(250, "#4A4690", sat=1.1, strength=0.5)),
    "char_ch6_bjarke": ("char_07", tone(32, "#A8762E", sat=1.05, strength=0.5)),
    "char_ch6_cyrille": ("char_ch3_vespera", tone(52, "#C8A832", sat=1.15, strength=0.5)),
    "char_ch6_vargha": ("char_ch4_fenrik", tone(356, "#7E2830", sat=1.1, strength=0.5)),
    "char_ch6_seraphine": ("char_ch4_amara", tone(340, "#B4A0A8", sat=0.45, val=1.05, strength=0.5)),
    "char_ch6_leoric": ("char_ch2_garrick", tone(140, "#3A5E44", sat=0.9, strength=0.5)),
    "char_ch6_samir": ("char_ch3_kaelen", tone(36, "#C49A52", sat=1.05, val=1.05, strength=0.5)),
    "char_ch6_thyra": ("char_ch5_hesta", tone(198, "#3E6E86", sat=1.0, strength=0.5)),
    "char_ch6_evander": ("char_ch5_varek", tone(286, "#4A2C5C", sat=1.05, val=0.85, strength=0.55)),
    "char_ch6_brenna": ("char_ch4_nerys", tone(24, "#8E5A34", sat=1.0, strength=0.5)),
}
DWARVES = {"char_ch6_thyra"}
# Bagian atas tubuh yang kulit dan rambutnya dilindungi; selain ini DEFAULT_HEAD_SHARE.
DEFAULT_HEAD_SHARE = 0.29
HEAD_SHARES = {"char_ch6_rikkit": 0.4, "char_ch6_cyrille": 0.33, "char_ch6_thyra": 0.33}
# Spesialis markas: hanya sheet peta, dari NPC yang kelima arahnya digambar sungguhan.
SPECIALISTS = {
    "char_ch6_melisande": ("npc_ch3_spire_innkeeper", tone(330, "#B0447E", sat=1.15, strength=0.5)),
    "char_ch6_rikkit": ("npc_ch4_kobold_citizen", {**tone(46, "#C8A03A", sat=1.1, strength=0.45),
                        "scale_hue": 70, "scale_sat": 0.8, "scale_val": 0.95}),
    "char_ch6_madoc": ("npc_frostgate_captain", tone(12, "#7E4630", sat=1.0, strength=0.5)),
    "char_ch6_hollis": ("npc_aethelgard_rune_seller", tone(168, "#4E8E7E", sat=0.9, val=1.05, strength=0.5)),
    "char_ch6_sabela": ("npc_ch3_ironhollow_innkeeper", tone(2, "#B43A34", sat=1.15, strength=0.5)),
    "char_ch6_lunette": ("npc_ch3_council_clerk", tone(214, "#36527E", sat=1.0, strength=0.5)),
    "char_ch6_fabrizio": ("npc_ch3_gildencross_dealer", tone(92, "#6E8232", sat=1.05, strength=0.5)),
    "char_ch6_ysmay": ("npc_ch3_spire_rune_seller", tone(264, "#4E3A86", sat=1.1, strength=0.5)),
    "npc_ch6_wyll": ("npc_sylvanveil_rune_seller", tone(96, "#6E8A4A", sat=0.9, strength=0.5)),
    "npc_ch6_orin": ("npc_sylvanveil_guard", tone(28, "#8A6A44", sat=0.8, strength=0.5)),
    "npc_ch6_nessa": ("npc_sylvanveil_grocer", tone(300, "#7E6286", sat=0.6, strength=0.5)),
    "npc_ch6_grower": ("npc_sylvanveil_innkeeper", tone(60, "#7C7A5E", sat=0.5, strength=0.5)),
    "npc_ch6_varnok": ("npc_ch3_gildencross_dealer", tone(280, "#5A4A6E", sat=0.7, val=0.85, strength=0.55)),
    "npc_ch6_ulrich": ("npc_zepharion_officer", tone(4, "#5E2A2A", sat=0.9, val=0.9, strength=0.55)),
    "npc_ch6_tibo": ("npc_ch3_solis_grocer", tone(200, "#54707E", sat=0.7, strength=0.5)),
    "npc_ch6_hostage": ("npc_frostgate_refugee", tone(38, "#8A7A5C", sat=0.6, strength=0.5)),
    "npc_ch6_falk": ("npc_ch3_spire_rune_seller", tone(18, "#8A4A2A", sat=1.0, val=0.9, strength=0.55)),
    "npc_ch6_straub": ("npc_zepharion_officer", tone(218, "#34425E", sat=0.9, val=0.9, strength=0.55)),
    "char_ch6_merrick": ("npc_ch3_valenport_grocer", tone(28, "#7A5E42", sat=0.8, strength=0.5)),
}
# Isolde meminjam pedang dan perisai Aldric, dengan warna zirah Aethelgard.
BATTLE_ONLY = {"char_ch6_isolde": ("char_ch4_aldric", tone(214, "#5A6C8E", sat=0.8, strength=0.5))}


# Monster dan bos wilayah Barat: seluruh gambarnya digeser ke satu warna (rona 0-1, jenuh, terang).
MONSTERS = {
    "mon_ch6_gray_moth": ("mon_ch3_vellum_moth", 0.76, 0.5, 0.82),
    "mon_ch6_thorn_warden": ("mon_ch3_hollow_scarecrow", 0.3, 0.6, 0.8),
    "mon_ch6_spore_jelly": ("mon_ch3_prism_jelly", 0.24, 0.65, 0.88),
    "mon_ch6_tomb_armor": ("mon_ch3_crownless_armor", 0.56, 0.55, 0.92),
    "mon_ch6_tomb_wraith": ("mon_ch3_lantern_wraith", 0.6, 0.7, 1.0),
    "boss_ch6_nameless_rider": ("mon_ch5_keep_guard", 0.52, 0.9, 1.12),
    "mon_ch6_forge_snail": ("mon_ch3_slag_snail", 0.55, 0.45, 0.9),
    "mon_ch6_spark_wraith": ("mon_ch3_lantern_wraith", 0.09, 0.95, 1.05),
    "boss_ch6_second_construct": ("boss_aethelgard_construct", 0.05, 0.9, 0.95),
    "enemy_ch6_straub": ("boss_ch2_misstown_commander", 0.6, 0.7, 0.92),
    "mon_ch6_canal_lamprey": ("mon_ch3_sluice_lamprey", 0.8, 0.6, 0.85),
    "mon_ch6_canal_smuggler": ("mon_ch2_harbor_bandit", 0.5, 0.6, 0.9),
    "boss_ch6_canal_mother": ("mon_ch3_sluice_lamprey", 0.96, 0.75, 0.8),
    "boss_ch6_hadrik": ("boss_ch3_northwatch_warden", 0.11, 0.6, 0.72),
    "boss_ch6_gray_bloom": ("boss_ch5_rotroot", 0.78, 0.55, 1.0),
    # Tiga bos menara suar (cerita pembagian tim).
}


def tint(target, source_id, hue, saturation, value):
    """Rona aslinya masih terasa sedikit supaya bagian yang berbeda warna tetap terbaca."""
    for suffix in ("battle_sheet", "sheet"):
        name = f"{target}_{suffix}.png"
        if find_raw(name.removesuffix(".png")):
            print("LEWAT ", name, "(gambar aslinya sudah ada)")
            continue
        source_name = f"{source_id}_{suffix}.png"
        with Image.open(SPRITES / source_name) as source:
            source.load()
            rgba = source.convert("RGBA")
            hsv = np.asarray(rgba.convert("RGB").convert("HSV")).astype(float)
            delta = (hsv[..., 0] / 255 - hue + 0.5) % 1.0 - 0.5
            hsv[..., 0] = (hue + delta * 0.22) % 1.0 * 255
            hsv[..., 1] = hsv[..., 1] * saturation + 12
            hsv[..., 2] *= value
            image = Image.fromarray(np.clip(hsv, 0, 255).astype(np.uint8), "HSV").convert("RGBA")
            image.putalpha(rgba.getchannel("A"))
            save(image, OUTPUT / name, source, f"{source_name}, sementara Chapter 6")
        print("BUAT  ", (OUTPUT / name).as_posix())


def write(source_name, target_name, palette, grid):
    source_path, target_path = SPRITES / source_name, OUTPUT / target_name
    if find_raw(target_name.removesuffix(".png")):
        print("LEWAT ", target_name, "(gambar aslinya sudah ada)")
        return
    if not source_path.exists():
        raise SystemExit(f"Sheet asal {source_path} tidak ada")
    is_scaled = any(source_name.startswith(name) for name in SCALED_SOURCES)
    with Image.open(source_path) as source:
        source.load()
        character = target_name.split("_overworld")[0].split("_battle")[0]
        palettes.HEAD_SHARE = HEAD_SHARES.get(character, DEFAULT_HEAD_SHARE)
        result, _softened = recolor(source, palette, 0, 1.0, True) if is_scaled else recolor(source, palette)
        if grid:
            result = dwarf_body(result, *grid)
        save(result, target_path, source, f"{source_name}, sementara Chapter 6")
    print("BUAT  ", target_path.as_posix())


def list_jobs(only):
    jobs = []
    for table, suffixes in ((FIGHTERS, ("overworld_sheet", "battle_sheet")), (SPECIALISTS, ("overworld_sheet",)),
                            (BATTLE_ONLY, ("battle_sheet",))):
        for target, (source, palette) in table.items():
            for suffix in suffixes:
                grid = ((4, 15) if suffix == "overworld_sheet" else (4, 3)) if target in DWARVES else None
                jobs.append((f"{source}_{suffix}.png", f"{target}_{suffix}.png", palette, grid))
    return [job for job in jobs if not only or any(word in job[1] for word in only)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", nargs="*", default=[])
    only = parser.parse_args().only
    jobs = list_jobs(only)
    OUTPUT.mkdir(parents=True, exist_ok=True)
    with Pool(min(6, os.cpu_count() or 1)) as pool:
        pool.starmap(write, jobs, chunksize=1)
        pool.starmap(tint, [(target, *row) for target, row in MONSTERS.items() if not only or any(word in target for word in only)], chunksize=1)


if __name__ == "__main__":
    main()
