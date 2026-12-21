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
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "assets" / "sprites"
OUTPUT = ROOT / "data" / "json" / "sprite_faces.json"
SUFFIX = "_overworld_sheet.png"
FRAME = 128
COLUMNS = 4
ROWS_PER_DIRECTION = 3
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
}
# Kotak mata tiap frame diam arah depan, untuk yang warna rambutnya terlalu mirip kulit.
MANUAL_EYES: dict[str, list] = {
    "char_ch2_lyra": [[[57, y, 4, 5], [67, y, 4, 5]] for y in (33, 32, 33, 35)],
}
# Mata kiri gambarnya tertutup rambut.
ONE_EYED: set[str] = {"char_03", "npc_sylvanveil_rune_seller"}
# Serong depannya meleset, jadi hanya berkedip saat menghadap lurus.
FRONT_ONLY: set[str] = {
    "char_ch2_lyra", "npc_aethelgard_grocer", "npc_ch3_ironhollow_innkeeper"}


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
    color = np.median(np.concatenate(samples), axis=0).astype(int)
    return "#%02x%02x%02x" % tuple(color)


def find_chin(frame: np.ndarray) -> int:
    """Baris tersempit di antara kepala dan bahu: di atasnya yang turun saat mengangguk."""
    solid = frame[..., 3] > 127
    rows = np.flatnonzero(solid.any(axis=1))
    top, height = rows[0], rows[-1] - rows[0]
    return int(top + height * 0.33)


def read_sheet(path: Path) -> dict:
    sheet = np.array(Image.open(path).convert("RGBA"))
    name = path.stem.removesuffix(Path(SUFFIX).stem)
    entry: dict = {"chins": [], "eyes": {}}
    for direction in range(DIRECTIONS):
        y = direction * ROWS_PER_DIRECTION * FRAME
        entry["chins"].append(find_chin(sheet[y:y + FRAME, :FRAME]))
    for direction in EYE_DIRECTIONS[:1] if name in FRONT_ONLY else EYE_DIRECTIONS:
        row = direction * ROWS_PER_DIRECTION
        near = None
        frames = []
        for column in range(COLUMNS):
            frame = sheet[row * FRAME:(row + 1) * FRAME, column * FRAME:(column + 1) * FRAME]
            score, boxes = find_eyes(frame, direction == 0, near, EYE_ROWS.get(name))
            if score < MIN_SCORE and name not in EYE_ROWS:
                break
            near = near or boxes[0][:2] + boxes[1][:2]
            frames.append([trim(frame, box) for box in boxes])
            if column == 0:
                entry["skin"] = entry.get("skin") or skin_color(frame, boxes)
            entry.setdefault("scores", []).append(round(score, 2))
        if len(frames) == COLUMNS:
            for column, boxes in enumerate(frames):
                if name in ONE_EYED:
                    boxes = boxes[1:]
                entry["eyes"][str(row * COLUMNS + column)] = boxes
    for column, boxes in enumerate(MANUAL_EYES.get(name, [])):
        entry["eyes"][str(column)] = boxes
    return entry


def preview(entries: dict, folder: Path) -> None:
    folder.mkdir(parents=True, exist_ok=True)
    cell = 64
    tiles = []
    for name, entry in entries.items():
        sheet = Image.open(SPRITES / (name + ".png")).convert("RGBA")
        for index in (0, 2, 12):
            frame = sheet.crop((index % 4 * FRAME, index // 4 * FRAME,
                                index % 4 * FRAME + FRAME, index // 4 * FRAME + FRAME))
            for closed in (False, True):
                image = frame.copy()
                if closed:
                    for x, y, width, tall in entry["eyes"].get(str(index), []):
                        image.paste(entry["skin"], (x, y, x + width, y + tall))
                        image.paste("#3a2418", (x, y + tall - 2, x + width, y + tall - 1))
                tiles.append(image.crop((36, 4, 36 + 56, 60)).resize((112, 112), 0))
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
    # NPC general Chapter 4 hasil recolor (tools/recolor_ch4_npcs.py) ada di subfolder sendiri.
    for path in [*sorted(SPRITES.glob("*" + SUFFIX)), *sorted((SPRITES / "ch4" / "npc").glob("*" + SUFFIX))]:
        entry = read_sheet(path)
        entries[path.stem] = entry
        print(path.stem, entry.pop("scores", []), len(entry["eyes"]))
    if arguments.preview:
        chosen = arguments.only or entries
        preview({name: entries[name] for name in entries
                 if name.removesuffix(Path(SUFFIX).stem) in chosen or name in chosen}, arguments.preview)
    lines = [f"  {json.dumps(name)}: {json.dumps(entry)}" for name, entry in entries.items()]
    OUTPUT.write_text("{\n" + ",\n".join(lines) + "\n}\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
