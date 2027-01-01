"""Mencari letak mata dan dagu di sheet overworld untuk kedipan dan anggukan saat dialog.

Hasilnya `data/json/sprite_faces.json`, dibaca CharacterSprite3D. Jalankan lagi setelah sheet karakter
ditambah atau diganti:

    python tools/build_sprite_faces.py [--preview folder]

Yang matanya tertutup (helm, topeng, rambut) atau tidak ketemu dilewati: ia tidak berkedip, tetapi
tetap bernapas dan mengangguk. `--preview` menyimpan gambar semua wajah dengan mata terpejam.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from multiprocessing import Pool
from pathlib import Path

import numpy as np
from PIL import Image

# Tanpa ini Python meninggalkan folder __pycache__ di tools/.
sys.dont_write_bytecode = True
from build_sprite_normals import find_recolor_source  # noqa: E402
from build_sprite_sheets import get_figure_scale  # noqa: E402
from turn_sprites import TURNS, turn_eyes  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "assets" / "sprites"
OUTPUT = ROOT / "data" / "json" / "sprite_faces.json"
SUFFIX = "_overworld_sheet.png"
FRAME = 128
COLUMNS = 4
ROWS_PER_DIRECTION = 3
# Sheet dengan siklus jalan dan lari penuh (tools/build_run_cycle.py) punya lima baris tiap arah.
FULL_RUN_ROWS = 5
# Arah yang matanya terlihat: depan dan serong depan.
EYE_DIRECTIONS = (0, 1)
DIRECTIONS = 5
# Nilai terendah supaya dianggap sepasang mata.
MIN_SCORE = 0.62
# Baris mata (atas kotaknya) untuk sheet yang deteksinya meleset setelah dilihat satu per satu.
EYE_ROWS: dict[str, int] = {
    "char_05": 41, "char_ch2_bramwell": 34, "char_ch2_lyra": 37, "char_ch3_evelyn": 34, "char_ch3_toby": 33,
    "npc_central_villager": 50, "npc_aethelgard_grocer": 38, "npc_ch3_ironhollow_innkeeper": 33,
    "npc_ch3_ren": 34, "npc_ch3_valenport_innkeeper": 32, "npc_misstown_grocer": 37,
    "npc_misstown_innkeeper": 35, "npc_misstown_moneylender": 32, "npc_misstown_rune_seller": 37,
    "npc_vaelen_innkeeper": 41,
    "char_07": 31, "char_ch2_talia": 40, "char_ch3_vespera": 29,
    "char_ch4_amara": 31, "char_ch4_aurel": 32, "char_ch4_marlow": 31,
    "char_ch4_skrit": 32, "char_ch4_ulva": 32, "char_ch4_wren": 32,
    "npc_aethelgard_rune_seller": 33, "npc_ch3_council_clerk": 30, "npc_ch3_gildencross_dealer": 33,
    "npc_ch3_pawnbroker": 30, "npc_ch3_valenport_grocer": 29, "npc_misstown_customs": 40,
    "npc_misstown_mayor": 38, "npc_vaelen_rider": 37, "npc_zepharion_scout": 32,
    "npc_ch4_kobold_citizen": 32, "npc_frostgate_grocer": 37,
    "char_ch5_hesta": 37, "char_ch5_ines": 33, "char_ch5_jossa": 42, "char_ch5_odalys": 39, "char_ch5_oswin": 32,
}
# Gambar NPC Chapter 5 (tools/openrouter_ch5_npcs.py) semuanya meniru satu sheet, jadi matanya selalu
# setinggi ini di atas telapak kaki (piksel frame standar, sebelum tokohnya dikecilkan).
TEMPLATE_PREFIX = "npc_ch5_"
NOT_TEMPLATE = {"npc_ch5_willow_maelis"}
TEMPLATE_EYE_HEIGHT = 97
# Kotak mata tiap frame diam arah depan, untuk yang warna rambutnya terlalu mirip kulit.
MANUAL_EYES: dict[str, list] = {
    "char_ch2_lyra": [[[57, y, 4, 5], [67, y, 4, 5]] for y in (33, 32, 33, 35)],
    "char_ch6_hollis": [[[55, y, 6, 4], [66, y, 7, 4]] for y in (39, 37, 39, 39)],
    "char_ch6_rikkit": [[[53, y, 7, 7], [68, y, 7, 7]] for y in (72, 72, 70, 72)],
    "npc_ch5_amber_pim": [[[57, 62, 4, 5], [66, 62, 4, 5]]] * 4,
    "npc_ch5_amber_tilman": [[[56, 32, 4, 3], [68, 32, 4, 3]]] * 4,
    "npc_ch5_cinder_child": [[[59, 72, 4, 4], [66, 72, 4, 4]]] * 4,
    "npc_ch5_cinder_embla": [[[57, 57, 4, 3], [67, 57, 4, 3]]] * 4,
    "npc_ch5_cinder_hilda": [[[57, 54, 4, 4], [67, 54, 4, 4]]] * 4,
    "npc_ch5_cinder_runa": [[[58, 54, 3, 4], [67, 54, 3, 4]]] * 4,
    "npc_ch5_cinder_soldier": [[[57, 35, 4, 5], [66, 35, 5, 5]], [[57, 35, 4, 5], [66, 35, 5, 5]], [[58, 34, 4, 5], [67, 34, 4, 5]], [[57, 35, 4, 5], [66, 35, 5, 5]]],
    "npc_ch5_cinder_stig": [[[57, 53, 5, 4], [66, 53, 5, 4]]] * 4,
    "npc_ch5_deep_arnora": [[[56, 60, 5, 4], [66, 60, 5, 4]]] * 4,
    "npc_ch5_deep_child": [[[57, 77, 5, 4], [67, 77, 5, 4]]] * 4,
    "npc_ch5_deep_miner": [[[56, 62, 6, 4], [67, 62, 6, 4]]] * 4,
    "npc_ch5_deep_runolf": [[[58, 57, 4, 4], [66, 57, 5, 4]]] * 4,
    "npc_ch5_deep_solveig": [[[57, 54, 4, 4], [66, 54, 4, 4]]] * 4,
    "npc_ch5_deep_widow": [[[56, 53, 5, 4], [68, 53, 5, 4]]] * 4,
    "npc_ch5_dust_innkeeper": [[[55, 31, 6, 4], [67, 31, 6, 4]]] * 4,
    "npc_ch5_dust_safiya": [[[56, 32, 5, 4], [67, 32, 5, 4]]] * 4,
    "npc_ch5_dust_yazid": [[[56, 32, 5, 3], [67, 32, 5, 3]]] * 4,
    "npc_ch5_gate_dirk": [[[55, 32, 6, 4], [66, 32, 5, 4]]] * 4,
    "npc_ch5_gate_jailer": [[[55, 32, 6, 4], [67, 32, 6, 4]]] * 4,
    "npc_ch5_gate_smith": [[[55, 31, 6, 5], [67, 31, 6, 5]]] * 4,
    "npc_ch5_gate_innkeeper": [[[55, 32, 6, 4], [67, 32, 6, 4]]] * 4,
    "npc_ch5_palm_diver": [[[57, 41, 5, 5], [66, 41, 5, 5]]] * 4,
    "npc_ch5_palm_fisherwife": [[[53, 42, 5, 6], [64, 42, 5, 6]]] * 4,
    "npc_ch5_palm_shipwright": [[[58, 40, 5, 4], [66, 40, 5, 4]]] * 4,
    "npc_ch5_raven_clockmaker": [[[57, 32, 5, 4]]] * 4,
    "npc_ch5_raven_soldier": [[[57, 43, 5, 5], [67, 43, 5, 5]]] * 4,
    "npc_ch5_raven_steward": [[[56, 42, 5, 4], [67, 42, 5, 4]]] * 4,
    "npc_ch5_willow_ida": [[[56, 59, 5, 4], [66, 59, 5, 4]]] * 4,
    "npc_ch5_willow_nils": [[[57, 64, 5, 5], [66, 64, 5, 5]]] * 4,
    "npc_ch5_willow_tove": [[[57, 60, 5, 5], [66, 60, 5, 5]]] * 4,
    "npc_ch6_grower": [[[56, 47, 6, 5], [67, 47, 5, 5]]] * 4,
    "npc_ch6_wyll": [[[56, 40, 6, 5], [68, 40, 6, 5]]] * 4,
    "npc_misstown_moneylender": [[[58, 32, 5, 5], [67, 32, 5, 5]]] * 4,
}
# Sama, untuk frame diam arah serong depan: satu pasang untuk semua frame, atau satu pasang tiap frame.
MANUAL_SIDE_EYES: dict[str, list] = {
    "char_ch6_lunette": [[47, 42, 5, 6], [60, 42, 6, 6]],
    "char_ch6_rikkit": [[[48, y, 6, 7], [62, y, 7, 7]] for y in (73, 73, 71, 73)],
    "npc_ch5_amber_landowner": [[51, 31, 5, 4], [62, 31, 5, 4]],
    "npc_ch5_amber_marga": [[50, 32, 5, 4], [61, 32, 5, 4]],
    "npc_ch5_amber_pim": [[56, 63, 3, 5], [64, 63, 4, 5]],
    "npc_ch5_amber_tilman": [[52, 32, 4, 3], [62, 32, 4, 3]],
    "npc_ch5_cinder_child": [[56, 72, 3, 4], [63, 72, 4, 4]],
    "npc_ch5_cinder_embla": [[54, 57, 4, 4], [62, 57, 4, 4]],
    "npc_ch5_cinder_haldis": [[53, 54, 4, 4], [62, 54, 5, 4]],
    "npc_ch5_cinder_hilda": [[54, 54, 3, 4], [63, 54, 4, 4]],
    "npc_ch5_cinder_runa": [[54, 55, 4, 3], [62, 55, 4, 3]],
    "npc_ch5_cinder_stig": [[53, 56, 4, 3], [62, 56, 5, 3]],
    "npc_ch5_cinder_stoker": [[54, 53, 4, 4], [62, 53, 5, 4]],
    "npc_ch5_deep_arnora": [[52, 60, 5, 4], [62, 60, 5, 4]],
    "npc_ch5_deep_runolf": [[54, 57, 3, 4], [63, 57, 4, 4]],
    "npc_ch5_deep_solveig": [[54, 54, 3, 4], [62, 54, 4, 4]],
    "npc_ch5_deep_widow": [[54, 53, 4, 4], [63, 53, 4, 4]],
    "npc_ch5_dust_yazid": [[52, 33, 4, 3], [62, 33, 5, 3]],
    "npc_ch5_dust_yusra": [[54, 64, 4, 4], [62, 64, 4, 4]],
    "npc_ch5_gate_anselm": [[52, 33, 5, 4], [62, 33, 7, 4]],
    "npc_ch5_gate_dirk": [[51, 32, 5, 5], [62, 32, 6, 5]],
    "npc_ch5_gate_jailer": [[51, 32, 5, 5], [62, 32, 6, 5]],
    "npc_ch5_gate_smith": [[51, 31, 5, 5], [62, 31, 6, 5]],
    "npc_ch5_palm_sailmaker": [[52, 32, 4, 4], [61, 32, 5, 4]],
    "npc_ch5_raven_chandler": [[52, 31, 4, 4], [62, 31, 4, 4]],
    "npc_ch5_raven_clockmaker": [[51, 32, 4, 5]],
    "npc_ch5_raven_mason": [[51, 32, 4, 4], [61, 32, 4, 4]],
    "npc_ch5_raven_soldier": [[50, 43, 5, 5], [60, 43, 5, 5]],
    "npc_ch5_raven_steward": [[51, 42, 4, 4], [61, 42, 5, 4]],
    "npc_ch5_willow_alva": [[51, 34, 4, 4], [61, 34, 5, 4]],
    "npc_ch5_willow_ida": [[55, 59, 3, 5], [63, 59, 4, 5]],
    "npc_ch5_willow_nils": [[53, 64, 4, 5], [63, 64, 4, 5]],
    "npc_ch5_willow_tove": [[56, 61, 3, 5], [64, 61, 4, 5]],
    "npc_ch6_rune_hunter": [[52, 38, 4, 5], [60, 38, 6, 6]],
    "npc_ch6_grower": [[53, 46, 5, 5], [63, 46, 6, 5]],
    "npc_ch6_ruben": [[52, 43, 5, 5], [62, 43, 7, 5]],
    "npc_ch6_straub": [[47, 36, 4, 4], [56, 37, 6, 3]],
    "npc_ch6_tibo": [[53, 41, 5, 5], [63, 41, 6, 5]],
    "npc_ch6_zayn": [[54, 32, 5, 5], [64, 32, 6, 5]],
    "npc_ch6_thug": [[50, 37, 4, 5], [58, 37, 7, 5]],
    "npc_ch6_falk": [[51, 36, 4, 4], [60, 37, 5, 4]],
    "npc_ch6_nessa": [[53, 33, 4, 5], [62, 34, 7, 5]],
    "npc_ch6_ulrich": [[50, 34, 4, 4], [61, 35, 5, 4]],
    "npc_ch6_varnok": [[51, 33, 4, 4], [61, 34, 6, 4]],
    "npc_ch6_west_soldier": [[52, 43, 4, 5], [60, 43, 6, 6]],
    "npc_ch6_wyll": [[51, 40, 4, 5], [60, 41, 6, 5]],
}
# Baris dagu (piksel frame standar) dan warna kulit untuk yang tebakannya meleset.
MANUAL_CHINS: dict[str, int] = {"char_ch6_hollis": 55, "char_ch6_rikkit": 89, "npc_ch5_deep_child": 88}
MANUAL_SKINS: dict[str, str] = {
    "npc_ch6_zeph_guard": "#17171c",  # celah helm: matanya padam sesaat saat berkedip
    "char_ch6_rikkit": "#688299",
    "npc_ch5_deep_miner": "#e0a070",
    "npc_ch5_palm_diver": "#da9e60",
    "npc_ch5_palm_fisherwife": "#e59f60",
    "npc_ch5_palm_shipwright": "#dda26c",
    "npc_ch5_raven_soldier": "#efc393",
}
# Mata kiri gambarnya tertutup rambut.
ONE_EYED: set[str] = {"char_03", "npc_sylvanveil_rune_seller"}
# Serong depannya meleset, jadi hanya berkedip saat menghadap lurus.
FRONT_ONLY: set[str] = {
    "char_ch2_lyra", "char_ch2_talia", "char_ch5_jossa", "char_ch5_oswin", "npc_aethelgard_grocer", "npc_ch3_ironhollow_innkeeper"}


def skin_mask(frame: np.ndarray) -> np.ndarray:
    red, green, blue, alpha = (frame[..., i].astype(int) for i in range(4))
    return (
        (alpha > 127) & (red > 120) & (red > green + 12) & (green > blue - 4)
        & (red - blue > 28) & (red - blue < 135) & (green * 100 > red * 55))


def mean(area: np.ndarray) -> float:
    return float(area.mean()) if area.size else 0.0


def find_eyes(frame: np.ndarray, is_front: bool, near: list | None, eye_row: int | None) -> tuple[float, list]:
    """Sepasang kotak [x, y, lebar, tinggi] yang bukan kulit, dengan kulit di bawah dan di antaranya."""
    skin = skin_mask(frame)
    luma = frame[..., :3].astype(float).mean(axis=2)
    solid = np.argwhere(frame[..., 3] > 127)
    top, bottom = solid[:, 0].min(), solid[:, 0].max()
    height = bottom - top
    center = int(np.median(solid[solid[:, 0] < top + height * 0.3][:, 1]))
    best: tuple[float, list] = (0.0, [])
    rows = range(int(top + height * 0.12), int(top + height * 0.30))
    if eye_row is not None:
        rows = range(eye_row - 2, eye_row + 4)
    for y in rows:
        for mid in range(center - (3 if is_front else 13), center + (4 if is_front else 4)):
            for gap in range(4, 11) if is_front else range(3, 9):
                for far in (6,) if is_front else (4, 5):
                    left = [mid - gap // 2 - far, y, far, 5]
                    right = [mid - gap // 2 + gap, y, 6, 5]
                    if near and any(abs(a - b) > 3 for a, b in zip(left[:2] + right[:2], near)):
                        continue
                    score = 0.0
                    for x, _, width, tall in (left, right):
                        box = ~skin[y:y + tall, x:x + width]
                        under = skin[y + tall:y + tall + 2, x:x + width]
                        dark = luma[y:y + tall, x:x + width] < 125
                        score += mean(box) * 0.3 + mean(under) * 0.3 + mean(dark) * 0.15
                    nose = skin[y:y + 7, mid - gap // 2 + 1:mid - gap // 2 + gap - 1]
                    score = score / 1.5 * 0.75 + mean(nose) * 0.25
                    if score > best[0]:
                        best = (score, [left, right])
    return best


def trim(frame: np.ndarray, box: list) -> list:
    """Membuang kolom tepi yang di bawahnya bukan kulit, supaya kelopaknya tidak menutupi rambut."""
    x, y, width, tall = box
    under = skin_mask(frame)[y + tall:y + tall + 2, x:x + width].any(axis=0)
    columns = np.flatnonzero(under)
    if columns.size < 3:
        return box
    return [int(x + columns[0]), int(y), int(columns[-1] - columns[0] + 1), int(tall)]


def skin_color(frame: np.ndarray, boxes: list) -> str:
    skin = skin_mask(frame)
    samples = []
    for x, y, width, tall in boxes:
        area = frame[y + tall:y + tall + 3, x:x + width, :3]
        samples.append(area[skin[y + tall:y + tall + 3, x:x + width]])
    pixels = np.concatenate(samples)
    if not pixels.size:
        return ""
    color = np.median(pixels, axis=0).astype(int)
    return "#%02x%02x%02x" % tuple(color)


def find_head_source(path: Path) -> Path | None:
    """Sheet asal Dwarf: badannya dipendekkan, tetapi kepalanya sama persis (tools/recolor_ch5_npcs.py)."""
    note = str(Image.open(path).info.get("aulantasia_recolor", ""))
    name = note.split(",")[0]
    for folder in (SPRITES, SPRITES / "ch4" / "npc"):
        if name and (folder / name).exists():
            return folder / name
    return None


def move_with_head(path: Path, source: Path, entry: dict) -> dict:
    """Letak wajah sumbernya, digeser sejauh turunnya puncak kepala di tiap frame."""
    own, original = (np.array(Image.open(file).convert("RGBA"))[..., 3] > 127 for file in (path, source))
    size = own.shape[1] // COLUMNS

    def drop(frame: int) -> int:
        row, column = divmod(frame, COLUMNS)
        area = np.s_[row * size:(row + 1) * size, column * size:(column + 1) * size]
        return int(np.argmax(own[area].any(axis=1)) - np.argmax(original[area].any(axis=1)))

    return {
        **entry,
        "chins": [
            chin + drop(index * ROWS_PER_DIRECTION * COLUMNS) for index, chin in enumerate(entry["chins"])],
        "eyes": {
            frame: [[x, y + drop(int(frame)), width, tall] for x, y, width, tall in boxes]
            for frame, boxes in entry["eyes"].items()},
    }


def recolored_skin(path: Path, source: Path, entry: dict) -> str:
    """Warna kulit recolor di tempat yang sama dengan sumbernya (sisik Kobold ikut diwarnai ulang)."""
    boxes = entry["eyes"].get("0", [])
    if not boxes:
        return entry.get("skin", "")
    size = Image.open(source).width // COLUMNS
    original, frame = (np.array(Image.open(file).convert("RGBA").crop((0, 0, size, size))) for file in (source, path))
    skin = skin_mask(original)
    lift = 3 * size // FRAME
    samples = [
        frame[y + tall:y + tall + lift, x:x + width, :3][skin[y + tall:y + tall + lift, x:x + width]]
        for x, y, width, tall in boxes]
    pixels = np.concatenate(samples)
    return "#%02x%02x%02x" % tuple(np.median(pixels, axis=0).astype(int)) if pixels.size else entry.get("skin", "")


def find_chin(frame: np.ndarray) -> int:
    """Baris tersempit di antara kepala dan bahu: di atasnya yang turun saat mengangguk."""
    solid = frame[..., 3] > 127
    rows = np.flatnonzero(solid.any(axis=1))
    top, height = rows[0], rows[-1] - rows[0]
    return int(top + height * 0.33)


def drop_extra_rows(sheet: Image.Image) -> Image.Image:
    """Susunan tiga baris tiap arah, tanpa baris tambahannya; matanya hanya dicari di baris diam."""
    tall = sheet.width // COLUMNS
    result = Image.new("RGBA", (sheet.width, DIRECTIONS * ROWS_PER_DIRECTION * tall))
    for direction in range(DIRECTIONS):
        top = direction * FULL_RUN_ROWS * tall
        result.paste(sheet.crop((0, top, sheet.width, top + ROWS_PER_DIRECTION * tall)),
                     (0, direction * ROWS_PER_DIRECTION * tall))
    return result


def read_sheet(path: Path) -> dict:
    """Letak mata dan dagu dalam piksel sheet itu sendiri; frame besar dicari di ukuran 128 px."""
    image = Image.open(path).convert("RGBA")
    ratio = image.width // (COLUMNS * FRAME)
    has_full_run = image.height // (image.width // COLUMNS) == FULL_RUN_ROWS * DIRECTIONS
    if has_full_run:
        image = drop_extra_rows(image)
    entry = find_face(path, np.array(image.reduce(ratio) if ratio > 1 else image))
    if ratio > 1:
        entry["chins"] = [chin * ratio for chin in entry["chins"]]
        entry["eyes"] = {
            frame: [[value * ratio for value in box] for box in boxes] for frame, boxes in entry["eyes"].items()}
    if "dihitung dari arah depan" in read_note(path):
        add_turned_eyes(entry, np.asarray(image))
    if has_full_run:
        # Nomor framenya mengikuti baris tambahan itu.
        entry["eyes"] = {
            str(int(frame) + int(frame) // (ROWS_PER_DIRECTION * COLUMNS) * COLUMNS * (FULL_RUN_ROWS - ROWS_PER_DIRECTION)): boxes
            for frame, boxes in entry["eyes"].items()}
    return entry


def read_note(path: Path) -> str:
    with Image.open(path) as image:
        return str(image.info.get("aulantasia_placeholder", ""))


def add_turned_eyes(entry: dict, sheet: np.ndarray) -> None:
    """Mata arah samping yang dihitung `turn_sprites.py`: digeser dari arah depannya."""
    size = sheet.shape[1] // COLUMNS
    for column in range(COLUMNS):
        boxes = entry["eyes"].get(str(column))
        for index, direction in enumerate(TURNS, 1):
            frame = str(index * ROWS_PER_DIRECTION * COLUMNS + column)
            entry["eyes"].pop(frame, None)
            if boxes:
                entry["eyes"][frame] = turn_eyes(
                    sheet[:size, column * size:(column + 1) * size], boxes, entry["chins"][0], direction)
    entry["chins"] = [entry["chins"][0]] * DIRECTIONS


def get_eye_row(path: Path, name: str) -> int | None:
    if name in EYE_ROWS or name in NOT_TEMPLATE or path.parent != SPRITES or not name.startswith(TEMPLATE_PREFIX):
        return EYE_ROWS.get(name)
    return round(FRAME - 1 - TEMPLATE_EYE_HEIGHT * get_figure_scale(name))


def find_face(path: Path, sheet: np.ndarray) -> dict:
    name = path.stem.removesuffix(Path(SUFFIX).stem)
    eye_row = get_eye_row(path, name)
    entry: dict = {"chins": [], "eyes": {}}
    for direction in range(DIRECTIONS):
        y = direction * ROWS_PER_DIRECTION * FRAME
        entry["chins"].append(find_chin(sheet[y:y + FRAME, :FRAME]))
    for direction in EYE_DIRECTIONS[:1] if name in FRONT_ONLY else EYE_DIRECTIONS:
        row = direction * ROWS_PER_DIRECTION
        if direction and np.array_equal(sheet[row * FRAME:(row + 1) * FRAME], sheet[:FRAME]):
            break  # Arah pinjaman; matanya disalin dari arah depan di bawah.
        near = None
        frames = []
        for column in range(COLUMNS):
            frame = sheet[row * FRAME:(row + 1) * FRAME, column * FRAME:(column + 1) * FRAME]
            score, boxes = find_eyes(frame, direction == 0, near, eye_row)
            if score < MIN_SCORE and eye_row is None:
                break
            near = near or boxes[0][:2] + boxes[1][:2]
            frames.append([trim(frame, box) for box in boxes])
            if column == 0:
                entry["skin"] = entry.get("skin") or skin_color(frame, boxes)
                if not entry["skin"]:
                    # Di bawah "mata"-nya tidak ada kulit, jadi yang ditemukan bukan wajah.
                    del entry["skin"]
                    break
            entry.setdefault("scores", []).append(round(score, 2))
        if len(frames) == COLUMNS:
            for column, boxes in enumerate(frames):
                if name in ONE_EYED:
                    boxes = boxes[1:]
                entry["eyes"][str(row * COLUMNS + column)] = boxes
    for column, boxes in enumerate(MANUAL_EYES.get(name, [])):
        entry["eyes"][str(column)] = boxes
    if name in MANUAL_SIDE_EYES:
        side = MANUAL_SIDE_EYES[name]
        side = side if len(side) == COLUMNS else [side] * COLUMNS
        entry["eyes"].update({str(ROWS_PER_DIRECTION * COLUMNS + column): side[column] for column in range(COLUMNS)})
    if name in MANUAL_CHINS:
        entry["chins"] = [MANUAL_CHINS[name]] * DIRECTIONS
    if name in MANUAL_SKINS:
        entry["skin"] = MANUAL_SKINS[name]
    borrowed = ROWS_PER_DIRECTION * FRAME
    if np.array_equal(sheet[borrowed:borrowed + FRAME], sheet[:FRAME]):
        entry["eyes"].update({
            str(ROWS_PER_DIRECTION * COLUMNS + column): entry["eyes"][str(column)]
            for column in range(COLUMNS) if str(column) in entry["eyes"]})
    return entry


def preview(entries: dict, files: dict[str, Path], folder: Path) -> None:
    folder.mkdir(parents=True, exist_ok=True)
    cell = 64
    tiles = []
    for name, entry in entries.items():
        sheet = Image.open(files[name]).convert("RGBA")
        ratio = sheet.width // (COLUMNS * FRAME)
        sheet = sheet.reduce(ratio) if ratio > 1 else sheet
        for index in (0, 2, 12):
            frame = sheet.crop((index % 4 * FRAME, index // 4 * FRAME,
                                index % 4 * FRAME + FRAME, index // 4 * FRAME + FRAME))
            top = min(68, max(4, (frame.getbbox() or (0, 4))[1] - 2))
            for closed in (False, True):
                image = frame.copy()
                if closed:
                    for box in entry["eyes"].get(str(index), []):
                        x, y, width, tall = (value // ratio for value in box)
                        image.paste(entry.get("skin", "#fbd3a9"), (x, y, x + width, y + tall))
                        image.paste("#3a2418", (x, y + tall - 2, x + width, y + tall - 1))
                tiles.append(image.crop((36, top, 36 + 56, top + 56)).resize((112, 112), 0))
    per_row = 18
    page = 18 * 8
    for number in range(0, len(tiles), page):
        part = tiles[number:number + page]
        out = Image.new("RGBA", (per_row * 112, (len(part) + per_row - 1) // per_row * 112), "#5a7a5a")
        for index, tile in enumerate(part):
            out.alpha_composite(tile, (index % per_row * 112, index // per_row * 112))
        out.save(folder / f"faces_{number // page}.png")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview", type=Path)
    parser.add_argument("--only", nargs="*", help="sheet yang digambar di --preview")
    arguments = parser.parse_args()
    entries = {}
    # NPC hasil recolor (tools/recolor_ch4_npcs.py, recolor_ch5_npcs.py, dan recolor_ch6.py) ada di subfolder sendiri.
    folders = [SPRITES, SPRITES / "ch4" / "npc", SPRITES / "ch5" / "npc", SPRITES / "ch6" / "npc"]
    paths = [path for folder in folders for path in sorted(folder.glob("*" + SUFFIX))]
    files = {path.stem: path for path in reversed(paths)}
    paths = [path for path in paths if files[path.stem] == path]
    with Pool(min(6, os.cpu_count() or 1)) as pool:
        # Recolor yang siluetnya sama memakai letak milik sheet sumbernya.
        found = pool.map(find_recolor_source, paths, chunksize=4)
        sources = [source or find_head_source(path) or path for source, path in zip(found, paths)]
        unique = sorted(set(sources))
        faces = dict(zip(unique, pool.map(read_sheet, unique, chunksize=1)))
    for path, source, same in zip(paths, sources, found):
        entry = dict(faces[source])
        if not same and source != path:
            entry = move_with_head(path, source, entry)
        elif source != path and "skin" in entry:
            entry["skin"] = recolored_skin(path, source, entry)
        entries[path.stem] = entry
        print(path.stem, entry.pop("scores", []), len(entry["eyes"]))
    if arguments.preview:
        chosen = arguments.only or entries
        preview({name: entries[name] for name in entries
                 if name.removesuffix(Path(SUFFIX).stem) in chosen or name in chosen}, files, arguments.preview)
    lines = [f"  {json.dumps(name)}: {json.dumps(entry)}" for name, entry in entries.items()]
    OUTPUT.write_text("{\n" + ",\n".join(lines) + "\n}\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
