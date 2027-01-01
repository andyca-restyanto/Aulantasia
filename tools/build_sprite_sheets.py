"""Mengolah sprite sheet dari AI (latar hijau, 4 kolom x 3 baris) menjadi sheet siap pakai.

Jalankan dari folder proyek (butuh Python dengan Pillow dan NumPy):

    python tools/build_sprite_sheets.py

Masukan di assets/sprites/ atau subfolder ch3/, ch4/, ch4/npc/, ch5/, dan ch5/npc/ (hasil tools/nano_banana.py
dan tools/openrouter_nanobanana3.py); hasilnya selalu ditulis ke assets/sprites/:
    {id}_battle_sheet.jpeg, {id}_battle_enemy_sheet.jpeg
        -> {id}_battle_sheet.png (4x3 frame)
    {id}_overworld_sheet.jpeg (arah depan) dan {id}_overworld_{arah}.jpeg
        -> {id}_overworld_sheet.png (4x15 frame), hanya bila semua arah sudah ada

Framenya 256 px dengan warna asli per piksel, bila sel semua gambar mentahnya cukup besar. Bila ada
yang lebih kecil, sheet itu tetap 128 px dan dirata-rata: gambarnya tidak pernah diperbesar. Game
membaca ukuran frame dari lebar sheet, jadi tidak ada data yang perlu diubah.

Gambar yang selnya tidak persegi (misalnya rasio 3:2) dipotong persegi mengikuti letak tokohnya,
jadi badannya tidak menjadi gepeng.

Awalan ID boleh dibatasi supaya sheet lama tidak ditulis ulang:

    python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_

Arah: frontleft, left, backleft, back (front_left dan back_left juga dikenali). Arah kanan tidak
perlu digambar: CharacterSprite3D mencerminkan arah kiri dengan flip_h.
"""

import argparse
import os
import re
import sys
from functools import cache
from multiprocessing import Pool
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

SPRITES = Path("assets/sprites")
# Folder gambar mentah; yang lebih awal didahulukan bila nama berkasnya sama.
SOURCES = [SPRITES / "ch6", SPRITES / "ch6" / "npc", SPRITES / "ch5", SPRITES / "ch5" / "npc", SPRITES / "ch4", SPRITES / "ch4" / "npc", SPRITES / "ch3", SPRITES]
RAW_EXTENSIONS = ["jpeg", "jpg", "webp"]
# Gambar mentah .png hanya dibaca di sini; .png di folder lain adalah hasil skrip.
PNG_SOURCES = [SPRITES / "ch6"]
# Ukuran frame standar; semua angka piksel di alat dan kode memakai ukuran ini.
FRAME = 128
SHARP_FRAME = 256
# Warna tiap sheet dibatasi supaya filenya jauh lebih kecil; bedanya tidak terlihat.
MAX_COLORS = 255
COLUMNS, ROWS = 4, 3
# Urutan baris = CharacterSprite3D.Facing dari DOWN sampai UP.
DIRECTIONS = ["front", "frontleft", "left", "backleft", "back"]
ALIASES = {"frontleft": "front_left", "backleft": "back_left", "back": "sheet back"}
# Tepi sel yang dibuang karena AI sering menggambar garis kisi.
CELL_INSET = 0.011
# Beda lebar dan tinggi sel yang masih dianggap persegi.
SQUARE_TOLERANCE = 0.02
CHROMA_GREEN = (0, 255, 0)
# Serpihan yang lebih kecil dari ini (piksel frame) dibuang.
SPECK_PIXELS = 16
# Sheet yang bagian tembus pandangnya (sayap) digambar AI di atas latar hijau. Warnanya tidak punya
# hijau sendiri, jadi rona hijaunya dihilangkan di seluruh badan, bukan hanya di tepi.
TRANSLUCENT_STEMS = {"mon_ch3_gilded_locust_battle_sheet"}
# Tokoh berkerudung tembus pandang: hanya piksel yang kehijauan (kerudungnya) yang dinetralkan, semua arah.
VEILED_CHARACTERS = {"npc_ch5_amber_ottil"}
# Gambar 3:2 yang tokohnya selebar selnya. Selnya dipakai utuh, bukan dipotong persegi, jadi badannya
# sedikit lebih kecil di frame; imbangi dengan `proportion` di characters.json atau monsters.json.
WIDE_STEMS = {
    f"{name}_battle_sheet" for name in (
        "boss_ch5_brusk", "boss_ch5_drace", "boss_ch5_ember_warden", "boss_ch5_iron_reaper", "boss_ch5_morgrund",
        "boss_ch5_rotroot", "boss_ch6_canal_mother", "boss_ch6_gray_bloom", "boss_ch6_hadrik",
        "boss_ch6_edrun", "boss_ch6_lantern_giant", "boss_ch6_moth_queen",
        "boss_ch6_nameless_rider", "boss_ch6_second_construct", "enemy_ch6_rurik", "enemy_ch6_straub", "char_ch5_hesta", "char_ch5_varek", "char_ch6_aveline",
        "char_ch6_brenna", "char_ch6_evander", "char_ch6_leoric", "char_ch6_thyra", "char_ch6_vargha",
        "mon_ch5_war_raven")}
# Frame yang digambar AI dengan pakaian berpindah sisi: badan sampai selendang pinggangnya diambil dari
# frame lain di baris yang sama, kakinya tetap. Isinya (baris, kolom, kolom pengganti).
SWAPPED_CAPES = {"char_ch6_samir": [(row, column, column - 2) for row in (1, 2) for column in (2, 3)]}
# Frame yang badannya salah hadap: diganti seluruhnya dengan frame lain di baris yang sama.
WRONG_FRAMES = {f"char_ch6_{name}_overworld_backleft": [(2, 2, 0)] for name in ("brenna", "samir")} | {
    # Lari lurusnya menoleh ke kiri dan kanan bergantian.
    f"char_ch6_hollis_overworld_{part}": [(2, 0, 1), (2, 2, 3)] for part in ("sheet", "back")} | {
    # Bantalan dadanya pindah ke punggung mulai frame kedua.
    "char_ch6_madoc_overworld_left": [(2, 0, 2)],
    "char_ch6_rikkit_overworld_backleft": [(1, 2, 0), (1, 3, 1)],
    # Badannya menoleh ke kiri dan kanan bergantian saat jalan dan lari lurus.
    "char_ch6_lunette_overworld_sheet": [(1, 0, 1), (1, 2, 3), (2, 0, 1), (2, 2, 3)],
    "char_ch6_lunette_overworld_back": [(0, 0, 3), (0, 1, 3), (0, 2, 3), (1, 0, 1), (1, 2, 3), (2, 0, 1), (2, 2, 3)],
    "char_ch6_lunette_overworld_backleft": [(0, 3, 0), (1, 2, 0), (1, 3, 1), (2, 2, 0), (2, 3, 1)],
    "char_ch6_fabrizio_overworld_sheet": [(1, 0, 1), (1, 2, 3), (2, 0, 1), (2, 2, 3)],
    "char_ch6_fabrizio_overworld_back": [(2, 0, 1), (2, 2, 3)],
    "char_ch6_fabrizio_overworld_backleft": [(2, 2, 0), (2, 3, 1)],
    # Diamnya pertama kali menghadap depan, padahal tiga frame lainnya sudah serong.
    "npc_ch6_west_soldier_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_rurik_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_straub_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_straub_overworld_backleft": [(2, 3, 1)],
    "npc_ch6_varnok_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_varnok_overworld_left": [(0, 0, 2), (0, 1, 3)],
    "npc_ch6_ulrich_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_falk_overworld_frontleft": [(0, 0, 1)],
    "npc_ch6_wyll_overworld_frontleft": [(0, 0, 1)],
    # Gendongan lengannya hilang di langkah lari ketiga.
    "npc_ch6_orin_overworld_frontleft": [(2, 2, 0)],
    "npc_ch6_orin_overworld_left": [(2, 2, 0)]}
# Sama, tetapi hanya badannya: bagian di atas baris itu (piksel frame 128) diambil dari frame pengganti,
# supaya kakinya tetap bergantian. Isinya (baris, kolom, kolom pengganti, tinggi batasnya).
WRONG_TORSOS = {"npc_ch6_orin_overworld_sheet": [(2, 2, 0, 94)]}
# Dada celemeknya kadang kelabu, kadang tidak: semuanya disamakan dengan warna baju di baris ini.
# Isinya (baris teratas, baris terbawah, warna kelabu, warna baju), barisnya dalam piksel frame 128.
RECOLORED_BIBS = {
    f"npc_ch6_grower_overworld_{part}": (57, 80, (140, 134, 135), (189, 164, 128))
    for part in ("sheet", "frontleft", "left")}
# Frame yang digambar menghadap kanan, padahal arahnya kiri: cukup dicerminkan. Isinya (baris, kolom).
MIRRORED_FRAMES = {
    "npc_ch6_teun_overworld_backleft": [(2, 2)],
    "npc_ch6_wyll_overworld_backleft": [(2, 2), (2, 3)]}
# Tinggi tokoh di selnya menurut prompt-nya. AI sering menggambar Dwarf, Kobold, dan anak setinggi
# orang dewasa; yang seperti itu dikecilkan ke tinggi ini, semua arahnya dengan angka yang sama.
HEIGHT_PROMPTS = [Path(f"docs/{name}_prompts.md") for name in (
    "chapter5_npcs", "chapter6_npcs", "chapter6_characters")]
HEIGHT_PATTERN = re.compile(r"\(`(\w+)`\)(?:(?!^### ).)*?figure height about (\d+)%", re.S | re.M)
ADULT_HEIGHT = 0.85
# Yang gambarnya sudah lengkap: promptnya dihapus dari dokumen itu, jadi tingginya dicatat di sini.
FINISHED_HEIGHTS = {
    "char_ch6_rikkit": 0.58,
    "char_ch6_thyra": 0.68,
    "npc_ch5_amber_pim": 0.62,
    "npc_ch5_cinder_armor_seller": 0.68,
    "npc_ch5_cinder_brokk": 0.68,
    "npc_ch5_cinder_child": 0.52,
    "npc_ch5_cinder_embla": 0.68,
    "npc_ch5_cinder_gudrik": 0.68,
    "npc_ch5_cinder_haldis": 0.68,
    "npc_ch5_cinder_hilda": 0.68,
    "npc_ch5_cinder_innkeeper": 0.68,
    "npc_ch5_cinder_odd": 0.68,
    "npc_ch5_cinder_runa": 0.68,
    "npc_ch5_cinder_smith": 0.68,
    "npc_ch5_cinder_stig": 0.68,
    "npc_ch5_cinder_stoker": 0.68,
    "npc_ch5_cinder_striker": 0.68,
    "npc_ch5_deep_armor_seller": 0.68,
    "npc_ch5_deep_arnora": 0.68,
    "npc_ch5_deep_borek": 0.68,
    "npc_ch5_deep_child": 0.52,
    "npc_ch5_deep_clerk": 0.68,
    "npc_ch5_deep_innkeeper": 0.68,
    "npc_ch5_deep_item_seller": 0.68,
    "npc_ch5_deep_kettil": 0.68,
    "npc_ch5_deep_lampwright": 0.68,
    "npc_ch5_deep_miner": 0.68,
    "npc_ch5_deep_morgrund": 0.68,
    "npc_ch5_deep_ropemaker": 0.68,
    "npc_ch5_deep_rune_seller": 0.68,
    "npc_ch5_deep_runolf": 0.68,
    "npc_ch5_deep_sif": 0.68,
    "npc_ch5_deep_smith": 0.68,
    "npc_ch5_deep_solveig": 0.68,
    "npc_ch5_deep_sunniva": 0.68,
    "npc_ch5_deep_tikk": 0.58,
    "npc_ch5_deep_torvald": 0.68,
    "npc_ch5_deep_ulfa": 0.68,
    "npc_ch5_deep_widow": 0.68,
    "npc_ch5_dust_yusra": 0.62,
    "npc_ch5_willow_ida": 0.62,
    "npc_ch5_willow_nils": 0.62,
    "npc_ch5_willow_tove": 0.62,
    "npc_ch6_yrsa": 0.68,
}
# Batas hijau terhadap merah di sheet itu: emas paling kuning masih di bawahnya.
GOLD_GREEN_RATIO = 0.9


def key_out_green(rgb: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    """Mengembalikan warna tanpa rona hijau latar dan alpha 0-1."""
    red, green, blue = (rgb[..., index].astype(float) for index in range(3))
    strongest = np.maximum(red, blue)
    excess = green - strongest
    alpha = 1.0 - np.clip((excess - 35.0) / 70.0, 0.0, 1.0)
    cleaned = np.stack([red, np.minimum(green, strongest + 8.0), blue], axis=-1)
    # Hanya tepi yang dekat latar yang dibersihkan; hijau di dalam pakaian dibiarkan.
    background = Image.fromarray(((alpha < 0.5) * 255).astype(np.uint8))
    near_background = np.asarray(background.filter(ImageFilter.MaxFilter(11))) > 0
    color = np.where(near_background[..., None], cleaned, rgb.astype(float))
    return color, alpha


def remove_specks(solid: np.ndarray) -> np.ndarray:
    """Membuang debu JPEG dan potongan senjata yang tumpah dari sel sebelah."""
    size = solid.shape[0]
    smallest = SPECK_PIXELS * (size / FRAME) ** 2
    unvisited = {(int(row), int(column)) for row, column in np.argwhere(solid)}
    parts: list[list[tuple[int, int]]] = []
    while unvisited:
        stack = [unvisited.pop()]
        part = []
        while stack:
            row, column = stack.pop()
            part.append((row, column))
            for neighbor in [
                    (row + y, column + x) for y in (-1, 0, 1) for x in (-1, 0, 1)]:
                if neighbor in unvisited:
                    unvisited.remove(neighbor)
                    stack.append(neighbor)
        parts.append(part)
    result = np.zeros_like(solid)
    body = max(parts, key=len, default=[])
    for part in parts:
        is_spill = any(
            row in (0, size - 1) or column in (0, size - 1) for row, column in part)
        if part is body or (len(part) >= smallest and not is_spill):
            result[tuple(np.transpose(part))] = True
    return result


def pick_sharp_colors(color: np.ndarray, alpha: np.ndarray, size: int) -> np.ndarray:
    """Warna tiap piksel hasil = warna asli yang paling mewakili daerahnya (medoid).

    Kisi piksel gambar AI tidak rata, jadi tidak bisa disejajarkan dengan satu ukuran sel. Medoid
    selalu memilih salah satu warna yang memang ada, sehingga garis luar dan isinya tidak tercampur.
    """
    steps = int(np.ceil(max(color.shape[:2]) / size))
    points = (np.arange(size * steps) + 0.5) / (size * steps)
    rows = (points * color.shape[0]).astype(int)
    columns = (points * color.shape[1]).astype(int)

    def gather(layer: np.ndarray) -> np.ndarray:
        blocks = layer[np.ix_(rows, columns)].reshape(size, steps, size, steps, -1)
        return blocks.transpose(0, 2, 1, 3, 4).reshape(size, size, steps ** 2, -1)

    result = np.zeros((size, size, 3), np.float32)
    weights = (gather(alpha)[..., 0] > 0.5).astype(np.float32)
    body = weights.any(axis=-1)
    samples, weights = gather(color)[body].astype(np.float32), weights[body]
    gaps = np.abs(samples[:, :, None] - samples[:, None]).sum(axis=-1)
    # Contoh yang jatuh di latar tidak ikut menilai dan tidak boleh terpilih.
    distances = (gaps * weights[:, None]).sum(axis=-1) + (1.0 - weights) * 1e6
    result[body] = samples[np.arange(len(samples)), np.argmin(distances, axis=1)]
    return result


def build_frame(cell: Image.Image, size: int = FRAME, is_sharp: bool = False) -> Image.Image:
    if size > min(cell.size):
        raise ValueError(f"Sel {cell.size} lebih kecil dari frame {size} px; jangan diperbesar.")
    color, alpha = key_out_green(np.asarray(cell.convert("RGB")))
    # Rata-rata per piksel dengan warna dikali alpha, supaya tepi tidak tercampur hijau.
    layers = [
        np.asarray(Image.fromarray(layer.astype(np.float32)).resize(
            (size, size), Image.Resampling.BOX))
        for layer in [alpha * 255.0] + [color[..., index] * alpha for index in range(3)]]
    coverage = layers[0] / 255.0
    rgb = np.stack(layers[1:], axis=-1) / np.maximum(coverage, 1e-3)[..., None]
    if is_sharp:
        rgb = pick_sharp_colors(color, alpha, size)
    solid = remove_specks(coverage > 0.5)
    frame = np.zeros((size, size, 4), np.uint8)
    frame[..., :3] = np.clip(rgb, 0, 255) * solid[..., None]
    frame[..., 3] = solid * 255
    # Telapak kaki harus menyentuh tepi bawah frame.
    filled = np.nonzero(solid.any(axis=1))[0]
    if filled.size:
        frame = np.roll(frame, size - 1 - filled[-1], axis=0)
    return Image.fromarray(frame)


def find_row_cut(filled: np.ndarray, boundary: int, reach: int) -> int | None:
    """Tengah celah kosong yang paling dekat dengan batas baris; None bila tokohnya bersambung."""
    empty = np.nonzero(~filled[boundary - reach:boundary + reach])[0] + boundary - reach
    if not empty.size:
        return None
    gaps = np.split(empty, np.nonzero(np.diff(empty) > 1)[0] + 1)
    gap = min(gaps, key=lambda part: min(abs(part - boundary)))
    return int(gap[len(gap) // 2])


def align_rows(source: Image.Image) -> Image.Image:
    """Mengembalikan tiap baris ke selnya bila AI menggambar kaki atau kepala melewati batas baris."""
    side = source.height / ROWS
    _, alpha = key_out_green(np.asarray(source))
    filled = (alpha > 0.5).sum(axis=1) > 2
    inset = round(side * CELL_INSET) + 1
    bounds = [round(row * side) for row in range(1, ROWS)]
    if not any(filled[bound - inset:bound + inset].any() for bound in bounds):
        return source
    cuts = [find_row_cut(filled, bound, round(side * 0.2)) for bound in bounds]
    if None in cuts:
        return source
    result = Image.new("RGB", source.size, CHROMA_GREEN)
    edges = [0, *cuts, source.height]
    for row in range(ROWS):
        figure = np.nonzero(filled[edges[row]:edges[row + 1]])[0] + edges[row]
        if not figure.size:
            return source
        top, bottom = int(figure[0]), int(figure[-1]) + 1
        target = min(max(top, round(row * side) + inset), round((row + 1) * side) - inset - (bottom - top))
        result.paste(source.crop((0, top, source.width, bottom)), (0, target))
    return result


def find_column_centers(source: Image.Image) -> list[float]:
    """Titik tengah tiap kolom tokoh; tokohnya bisa digambar lebih rapat daripada kisinya."""
    _, alpha = key_out_green(np.asarray(source))
    height = source.height / ROWS
    rows = []
    for row in range(ROWS):
        band = alpha[round((row + CELL_INSET) * height):round((row + 1 - CELL_INSET) * height)]
        filled = np.nonzero((band > 0.5).sum(axis=0) > 2)[0]
        figures = np.split(filled, np.nonzero(np.diff(filled) > 6)[0] + 1)
        rows.append([(part[0] + part[-1]) / 2 for part in figures if len(part) > 12])
    if any(len(centers) != COLUMNS for centers in rows):
        return [(column + 0.5) * source.width / COLUMNS for column in range(COLUMNS)]
    # Jarak antarkolomnya sama; ayunan tangan tidak boleh menggeser badan.
    slope, start = np.polyfit(np.arange(COLUMNS), np.mean(rows, axis=0), 1)
    return [start + slope * column for column in range(COLUMNS)]


def square_cells(source: Image.Image) -> Image.Image:
    """Menyusun ulang gambar yang selnya tidak persegi menjadi kisi persegi."""
    side = source.height // ROWS
    centers = find_column_centers(source)
    # Tidak sampai ke kolom sebelah.
    reach = min(side, centers[1] - centers[0]) / 2
    result = Image.new("RGB", (side * COLUMNS, side * ROWS), CHROMA_GREEN)
    _, alpha = key_out_green(np.asarray(source))
    width = source.width / COLUMNS
    for row in range(ROWS):
        for column, center in enumerate(centers):
            cell_left, cell_right = round((column + CELL_INSET) * width), round((column + 1 - CELL_INSET) * width)
            band = alpha[round((row + CELL_INSET) * side):round((row + 1 - CELL_INSET) * side), cell_left:cell_right]
            filled = np.nonzero((band > 0.5).sum(axis=0) > 2)[0] + cell_left
            # Senjata yang keluar potongan di satu sisi: potongannya digeser secukupnya.
            edge = reach - side * CELL_INSET * 2
            if filled.size and filled[-1] - filled[0] < edge * 2:
                center = min(max(center, filled[-1] - edge), filled[0] + edge)
            left, right = max(0, round(center - reach)), min(source.width, round(center + reach))
            strip = source.crop((left, row * side, right, (row + 1) * side))
            result.paste(strip, (round((column + 0.5) * side - (center - left)), row * side))
    return result


def pad_cells(source: Image.Image) -> Image.Image:
    """Menyusun ulang gambar dengan sel mendatar menjadi kisi persegi tanpa memotong sisinya."""
    width, height = source.width / COLUMNS, source.height / ROWS
    side = round(width)
    result = Image.new("RGB", (side * COLUMNS, side * ROWS), CHROMA_GREEN)
    for row in range(ROWS):
        for column in range(COLUMNS):
            cell = source.crop((
                round((column + CELL_INSET) * width), round((row + CELL_INSET) * height),
                round((column + 1 - CELL_INSET) * width), round((row + 1 - CELL_INSET) * height)))
            left = column * side + (side - cell.width) // 2
            result.paste(cell, (left, (row + 1) * side - cell.height - round(side * CELL_INSET)))
    return result


def neutralize_veil(frame: Image.Image) -> Image.Image:
    """Piksel yang paling kuat hijaunya berasal dari latar di balik kerudung; dijadikan abu-abu krem."""
    pixels = np.asarray(frame).copy()
    color = pixels[..., :3].astype(int)
    green = color[..., 1] > np.maximum(color[..., 0], color[..., 2])
    light = np.maximum(color[..., 0], color[..., 2])[green]
    pixels[green, 0], pixels[green, 1], pixels[green, 2] = light, light * 97 // 100, light * 90 // 100
    return Image.fromarray(pixels)


def remove_green_tint(frame: Image.Image) -> Image.Image:
    """Mengembalikan warna sayap yang tercampur hijau latar; warna lain tidak berubah."""
    pixels = np.asarray(frame).copy()
    red, green, blue = (pixels[..., index].astype(float) for index in range(3))
    pixels[..., 1] = np.minimum(green, np.maximum(red * GOLD_GREEN_RATIO, blue))
    return Image.fromarray(pixels)


def is_square(source: Image.Image, rows: int = ROWS) -> bool:
    return abs(source.width / COLUMNS / (source.height / rows) - 1) <= SQUARE_TOLERANCE


def get_cell_size(path: Path) -> int:
    """Sisi sel gambar mentah setelah tepinya dibuang."""
    with Image.open(path) as source:
        side = min(source.width / COLUMNS, source.height / ROWS) if is_square(source) else source.height // ROWS
    return int(side * (1 - 2 * CELL_INSET))


def pick_frame_size(paths: list[Path]) -> int:
    """Semua gambar satu sheet memakai ukuran yang sama, menurut yang selnya paling kecil."""
    return SHARP_FRAME if min(map(get_cell_size, paths)) >= SHARP_FRAME else FRAME


def limit_colors(sheet: Image.Image) -> Image.Image:
    pixels = np.asarray(sheet.convert("RGBA")).copy()
    solid = pixels[..., 3] > 0
    if not solid.any():
        return sheet
    body = Image.fromarray(pixels[solid][None, :, :3])
    body = body.quantize(MAX_COLORS, method=Image.Quantize.MEDIANCUT, kmeans=1, dither=Image.Dither.NONE)
    pixels[solid, :3] = np.asarray(body.convert("RGB"))[0]
    pixels[~solid] = 0
    return Image.fromarray(pixels)


@cache
def read_figure_heights() -> dict[str, float]:
    found = [match for path in HEIGHT_PROMPTS if path.exists()
             for match in HEIGHT_PATTERN.findall(path.read_text(encoding="utf-8"))]
    return FINISHED_HEIGHTS | {character_id: int(height) / 100 for character_id, height in found}


@cache
def get_figure_scale(character_id: str) -> float:
    """Pengecil tokoh yang digambar lebih tinggi daripada prompt-nya; 1 bila tidak perlu."""
    target = read_figure_heights().get(character_id, ADULT_HEIGHT)
    front = find_source(f"{character_id}_overworld_sheet")
    if target >= ADULT_HEIGHT or front is None:
        return 1.0
    return min(1.0, target / get_idle_height(front))


@cache
def get_idle_height(path: Path) -> float:
    """Tinggi tokoh di baris diamnya, sebagai bagian dari tinggi sel."""
    source = align_rows(Image.open(path).convert("RGB"))
    _, alpha = key_out_green(np.asarray(source))
    cell = source.height / ROWS
    # Barisan tipis di tepi atas dan bawah bukan badan.
    filled = np.nonzero((alpha[:round(cell)] > 0.5).sum(axis=1) > COLUMNS * 4)[0]
    return (filled[-1] - filled[0] + 1) / cell


def get_direction_scale(path: Path, character_id: str) -> float:
    """Menyamakan tinggi arah lain tokoh Chapter 5 dan 6 dengan arah depannya, supaya tidak membesar saat menoleh."""
    front = find_source(f"{character_id}_overworld_sheet")
    if not character_id.startswith(("npc_ch5_", "npc_ch6_", "char_ch6_")) or front is None or front == path:
        return 1.0
    scale = get_idle_height(front) / get_idle_height(path)
    # NPC Chapter 6 juga dibesarkan bila arah itu digambar lebih pendek daripada arah depannya.
    return scale if character_id.startswith("npc_ch6_") else min(1.0, scale)


def shrink_figure(cell: Image.Image, scale: float) -> Image.Image:
    """Mengecilkan tokoh dengan memperlebar latar selnya, atau membesarkannya dengan memangkas latar itu."""
    if scale == 1.0:
        return cell
    if scale > 1.0:
        width, height = (round(side / scale) for side in cell.size)
        left = (cell.width - width) // 2
        return cell.crop((left, cell.height - height, left + width, cell.height))
    result = Image.new("RGB", [round(side / scale) for side in cell.size], CHROMA_GREEN)
    result.paste(cell, ((result.width - cell.width) // 2, result.height - cell.height))
    return result


def center_feet(frame: Image.Image) -> Image.Image:
    """Menaruh telapak kaki tepat di tengah frame, supaya tokoh tidak bergeser selama diam."""
    size = frame.width
    columns = np.nonzero(np.asarray(frame)[size - size // 8:, :, 3] > 128)[1]
    if columns.size == 0:
        return frame
    result = Image.new("RGBA", frame.size)
    result.paste(frame, (round(size / 2 - columns.mean()), 0))
    return result


def find_sash_bottoms(frame: np.ndarray) -> np.ndarray:
    """Baris terbawah selendang biru di tiap kolom; kolom tanpa selendang memakai baris terbawah semuanya."""
    red, green, blue = (frame[..., index].astype(int) for index in range(3))
    sash = (frame[..., 3] > 0) & (blue > red + 18) & (blue > green + 18)
    rows = np.arange(len(frame))[:, None] * sash
    bottoms = rows.max(axis=0)
    # Garis tepi gelap di bawah selendang ikut terbawa.
    margin = len(frame) // 128
    return np.where(bottoms > 0, bottoms, int(np.percentile(bottoms[bottoms > 0], 60))) + margin


def replace_torso(frame: np.ndarray, donor: np.ndarray) -> np.ndarray:
    """Memasang badan `donor` sampai selendangnya di atas kaki `frame`."""
    rows = np.arange(len(frame))[:, None]
    waist, donor_waist = find_sash_bottoms(frame), find_sash_bottoms(donor)
    result = np.where((rows > waist)[..., None], frame, 0)
    for column in range(frame.shape[1]):
        # Celah di antara kedua selendang diisi warna celana tepat di bawahnya.
        top, bottom = donor_waist[column] + 1, waist[column] + 1
        if top < bottom < len(frame):
            result[top:bottom, column] = result[min(bottom + 2, len(frame) - 1), column]
    result = np.where(((rows <= donor_waist) & (donor[..., 3] > 0))[..., None], donor, result).astype(np.uint8)
    result[~remove_specks(result[..., 3] > 0)] = 0
    return result


def recolor_bib(frames: np.ndarray, top: int, bottom: int, gray: tuple, cloth: tuple) -> None:
    """Mengganti kain kelabu di dada dengan warna baju, terang gelapnya tetap. Langsung mengubah `frames`."""
    ratio = len(frames) // FRAME
    band = frames[top * ratio:bottom * ratio]
    red, green, blue = (band[..., index].astype(int) for index in range(3))
    is_gray = (band[..., 3] > 0) & (abs(red - blue) < 24) & (green - red < 6) & (red > 62) & (red < 170)
    band[is_gray, :3] = np.clip(band[is_gray, :3] * (np.array(cloth) / np.array(gray)), 0, 255).astype(np.uint8)


def fix_frames(sheet: Image.Image, stem: str, size: int) -> None:
    pixels = np.asarray(sheet).copy()

    def get_box(row: int, column: int) -> tuple[slice, slice]:
        return slice(row * size, (row + 1) * size), slice(column * size, (column + 1) * size)

    for row, column, donor in SWAPPED_CAPES.get(stem.partition("_overworld_")[0], []):
        pixels[get_box(row, column)] = replace_torso(pixels[get_box(row, column)], pixels[get_box(row, donor)])
    for row, column, donor in WRONG_FRAMES.get(stem, []):
        pixels[get_box(row, column)] = pixels[get_box(row, donor)]
    for row, column, donor, height in WRONG_TORSOS.get(stem, []):
        top = height * size // FRAME
        pixels[get_box(row, column)][:top] = pixels[get_box(row, donor)][:top]
    if stem in RECOLORED_BIBS:
        for row in range(ROWS):
            recolor_bib(pixels[row * size:(row + 1) * size], *RECOLORED_BIBS[stem])
    for row, column in MIRRORED_FRAMES.get(stem, []):
        pixels[get_box(row, column)] = pixels[get_box(row, column)][:, ::-1].copy()
    sheet.paste(Image.fromarray(pixels))


def build_sheet(path: Path, size: int = FRAME) -> Image.Image:
    source = Image.open(path).convert("RGB")
    if "_overworld_" in path.stem:
        source = align_rows(source)
    if not is_square(source):
        source = pad_cells(source) if path.stem in WIDE_STEMS else square_cells(source)
    width, height = source.width / COLUMNS, source.height / ROWS
    scale = 1.0
    if "_overworld_" in path.stem:
        character_id = path.stem.partition("_overworld_")[0]
        scale = get_figure_scale(character_id) * get_direction_scale(path, character_id)
    sheet = Image.new("RGBA", (size * COLUMNS, size * ROWS))
    for row in range(ROWS):
        for column in range(COLUMNS):
            box = [
                (column + CELL_INSET) * width, (row + CELL_INSET) * height,
                (column + 1 - CELL_INSET) * width, (row + 1 - CELL_INSET) * height]
            frame = build_frame(
                shrink_figure(source.crop([round(value) for value in box]), scale), size, size > FRAME)
            if path.stem in TRANSLUCENT_STEMS:
                frame = remove_green_tint(frame)
            elif path.stem.partition("_overworld_")[0] in VEILED_CHARACTERS:
                frame = neutralize_veil(frame)
            if row == 0 and path.stem.startswith("npc_ch6_") and "_overworld_" in path.stem:
                frame = center_feet(frame)
            sheet.paste(frame, (column * size, row * size))
    if any(path.stem in table for table in (WRONG_FRAMES, WRONG_TORSOS, RECOLORED_BIBS, MIRRORED_FRAMES)) or path.stem.partition("_overworld_")[0] in SWAPPED_CAPES:
        fix_frames(sheet, path.stem, size)
    return sheet


def find_source(stem: str) -> Path | None:
    for folder in SOURCES:
        for extension in RAW_EXTENSIONS + (["png"] if folder in PNG_SOURCES else []):
            path = folder / f"{stem}.{extension}"
            if path.exists():
                return path
    return None


def find_direction(character_id: str, direction: str) -> Path | None:
    if direction == "front":
        return find_source(f"{character_id}_overworld_sheet")
    return (find_source(f"{character_id}_overworld_{direction}")
            or find_source(f"{character_id}_overworld_{ALIASES.get(direction, direction)}"))


def join_sheets(paths: list[Path]) -> Image.Image:
    """Menyusun gambar mentah dari atas ke bawah menjadi satu sheet."""
    size = pick_frame_size(paths)
    result = Image.new("RGBA", (size * COLUMNS, size * ROWS * len(paths)))
    built: dict[Path, Image.Image] = {}
    for index, path in enumerate(paths):
        if path not in built:
            built[path] = build_sheet(path, size)
        result.paste(built[path], (0, index * size * ROWS))
    return limit_colors(result) if size > FRAME else result


def build_output(job: tuple[str, list[Path]]) -> str:
    stem, paths = job
    output = SPRITES / f"{stem}.png"
    sheet = join_sheets(paths)
    if output.exists() and np.array_equal(np.asarray(Image.open(output).convert("RGBA")), np.asarray(sheet)):
        return f"SAMA   {output}"
    sheet.save(output, optimize=True)
    note = "" if sheet.width > FRAME * COLUMNS else (
        f" (tetap 128 px: sel terkecil {min(map(get_cell_size, paths))} px)")
    return f"BUAT   {output}{note}"


def find_stems(pattern: str) -> list[str]:
    drawings = {path.stem for folder in SOURCES for path in folder.glob(f"{pattern}.jp*g")}
    return sorted(drawings | {path.stem for folder in PNG_SOURCES for path in folder.glob(f"{pattern}.png")})


def main() -> None:
    parser = argparse.ArgumentParser(description="Mengolah sprite sheet mentah dari AI.")
    parser.add_argument("--only", nargs="+", metavar="AWALAN", default=[""],
                        help="hanya ID berawalan ini, misalnya char_ch4_")
    prefixes = tuple(parser.parse_args().only)
    if not SPRITES.is_dir():
        sys.exit("Jalankan dari folder proyek (assets/sprites tidak ditemukan).")
    jobs = [(stem, [find_source(stem)]) for stem in find_stems("*_battle*_sheet")
            if stem.startswith(prefixes)]
    for stem in find_stems("*_overworld_sheet"):
        if not stem.startswith(prefixes):
            continue
        character_id = stem.removesuffix("_overworld_sheet")
        paths = {direction: find_direction(character_id, direction) for direction in DIRECTIONS}
        missing = [direction for direction, path in paths.items() if path is None]
        if missing:
            print(f"TUNGGU {stem}: belum ada {', '.join(missing)}")
        else:
            jobs.append((stem, list(paths.values())))
    with Pool(max(1, min(6, (os.cpu_count() or 2) - 2))) as pool:
        for message in pool.imap_unordered(build_output, jobs):
            print(message, flush=True)


if __name__ == "__main__":
    main()
