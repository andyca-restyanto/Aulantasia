"""Membuat normal map sprite sheet karakter dari gambarnya sendiri.

    python tools/build_sprite_normals.py [--only hero_01 char_ch4_] [--volume 1.3] [--detail 0.8]

Untuk tiap sheet berframe 256 px yang berawalan ID itu ditulis `{nama_sheet}_n.png` di sampingnya, dengan
susunan frame yang sama dan hijau ke atas. Lekuknya halus, jadi framenya cukup 128 px. CharacterSprite3D
memuatnya otomatis. Recolor yang siluetnya sama dengan sumbernya tidak dibuatkan file, tetapi dicatat di
`data/json/sprite_normals.json` supaya meminjam milik sumbernya. Lekuknya dua lapis:

- volume: siluetnya menggembung seperti balon, paling tinggi di tengah badan
- detail: lipatan baju, rambut, dan tali dari terang gelap gambarnya

Semua jarak di bawah untuk frame 128 px dan ikut membesar pada frame yang lebih besar.
"""

import argparse
import json
import os
import sys
from multiprocessing import Pool
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "assets" / "sprites"
FOLDERS = [SPRITES, SPRITES / "ch4" / "npc", SPRITES / "ch5" / "npc", SPRITES / "ch6" / "npc"]
TABLE = ROOT / "data" / "json" / "sprite_normals.json"
RECOLOR_MARK = "aulantasia_recolor"
COLUMNS = 4
STANDARD_FRAME = 128
# Jarak dari tepi siluet tempat gembungnya mencapai puncak, dan pelembutnya.
VOLUME_REACH = 9
VOLUME_BLUR = 2.0
# Bercak terang yang lebih lebar dari ini dianggap warna bahan, bukan lekuk.
DETAIL_WIDTH = 5.0
DETAIL_BLUR = 0.7
# Garis luar hitam bukan lekuk; beda terang dibatasi sebesar ini (0-1).
DETAIL_LIMIT = 0.12
# Kemiringan paling curam, supaya tidak ada bagian yang membelakangi lampu.
MAX_SLOPE = 0.75
# Kehalusan nilai normal; membulatkannya membuat file jauh lebih kecil tanpa beda yang terlihat.
STEP = 4


def blur(layer: np.ndarray, radius: float) -> np.ndarray:
    """Gaussian; di luar frame dianggap kosong, karena memang tidak ada badan di sana."""
    reach = int(np.ceil(radius * 3))
    kernel = np.exp(-0.5 * (np.arange(-reach, reach + 1) / radius) ** 2).astype(np.float32)
    kernel /= kernel.sum()
    for axis in (0, 1):
        padded = np.pad(layer.astype(np.float32), [(reach, reach) if i == axis else (0, 0) for i in (0, 1)])
        layer = np.lib.stride_tricks.sliding_window_view(padded, kernel.size, axis=axis) @ kernel
    return layer


def get_depth(solid: np.ndarray, reach: int) -> np.ndarray:
    """Jarak tiap piksel dari tepi siluet, paling banyak `reach`."""
    depth = np.zeros(solid.shape, np.float32)
    inside = np.pad(solid, 1)
    for _ in range(reach):
        depth += inside[1:-1, 1:-1]
        inside = (inside & np.roll(inside, 1, 0) & np.roll(inside, -1, 0)
                  & np.roll(inside, 1, 1) & np.roll(inside, -1, 1))
    return depth


def build_normals(frame: np.ndarray, volume: float, detail: float) -> np.ndarray:
    ratio = frame.shape[0] / STANDARD_FRAME
    solid = frame[..., 3] > 127
    reach = round(VOLUME_REACH * ratio)
    depth = get_depth(solid, reach) / reach
    # Penampang lingkaran: curam di tepi, rata di tengah.
    dome = blur(np.sqrt(1.0 - (1.0 - depth) ** 2), VOLUME_BLUR * ratio)
    luma = frame[..., :3].astype(np.float32) @ np.float32([0.299, 0.587, 0.114]) / 255.0
    # Rata-rata di dalam badan saja, supaya latar kosong tidak terbaca sebagai lekuk.
    weight = np.maximum(blur(solid, DETAIL_WIDTH * ratio), 1e-3)
    relief = np.clip(
        luma - blur(luma * solid, DETAIL_WIDTH * ratio) / weight, -DETAIL_LIMIT, DETAIL_LIMIT) * solid
    relief = blur(relief, DETAIL_BLUR * ratio)
    # Tinggi dalam piksel standar, jadi kemiringannya sama di semua ukuran frame.
    height = dome * VOLUME_REACH * 0.5 * volume + relief * 10.0 * detail
    down, right = np.gradient(height * ratio)
    slope = np.stack([-right, down], axis=-1)
    length = np.linalg.norm(slope, axis=-1, keepdims=True)
    slope *= np.minimum(1.0, MAX_SLOPE / np.maximum(length, 1e-6)) * solid[..., None]
    normal = np.concatenate([slope, np.ones_like(length)], axis=-1)
    normal /= np.linalg.norm(normal, axis=-1, keepdims=True)
    return np.round(normal * 127.5 + 127.5).astype(np.uint8)


def read_alpha(path: Path) -> np.ndarray:
    with Image.open(path) as sheet:
        return np.asarray(sheet.convert("RGBA"))[..., 3]


def find_recolor_source(path: Path) -> Path | None:
    """Sheet asal sebuah recolor bila siluetnya sama persis; `None` bila bukan recolor atau badannya diubah."""
    with Image.open(path) as sheet:
        note = str(sheet.info.get(RECOLOR_MARK, ""))
    name = note.split(",")[0]
    for folder in FOLDERS:
        source = folder / name
        if name and source.exists() and source != path:
            if np.array_equal(read_alpha(path), read_alpha(source)):
                return find_recolor_source(source) or source
    return None


def build_sheet(job: tuple[Path, float, float]) -> str:
    path, volume, detail = job
    sheet = np.asarray(Image.open(path).convert("RGBA"))
    size = sheet.shape[1] // COLUMNS
    ratio = size // STANDARD_FRAME
    result = np.zeros((sheet.shape[0] // ratio, sheet.shape[1] // ratio, 3), np.uint8)
    for top in range(0, sheet.shape[0], size):
        for left in range(0, sheet.shape[1], size):
            normals = build_normals(sheet[top:top + size, left:left + size], volume, detail)
            normals = np.asarray(Image.fromarray(normals).reduce(ratio)).astype(int)
            area = np.s_[top // ratio:(top + size) // ratio, left // ratio:(left + size) // ratio]
            result[area] = np.clip((normals - 128 + STEP // 2) // STEP * STEP + 128, 0, 255)
    output = path.with_name(f"{path.stem}_n.png")
    Image.fromarray(result).save(output, optimize=True)
    return f"BUAT   {output.name}"


def is_sharp(path: Path) -> bool:
    if path.stem.endswith("_n"):
        return False
    with Image.open(path) as sheet:
        return sheet.width > STANDARD_FRAME * COLUMNS


def main() -> None:
    parser = argparse.ArgumentParser(description="Membuat normal map sheet karakter.")
    parser.add_argument("--only", nargs="+", metavar="AWALAN", default=[""], help="misalnya hero_01")
    parser.add_argument("--volume", type=float, default=1.3)
    parser.add_argument("--detail", type=float, default=0.8)
    arguments = parser.parse_args()
    game_data = "".join(
        (TABLE.parent / f"{name}.json").read_text(encoding="utf-8") for name in ("characters", "npcs", "monsters"))
    jobs, borrowed = [], {}
    for folder in FOLDERS:
        for path in filter(is_sharp, sorted(folder.glob("*_sheet.png"))):
            # Recolor yang sudah diganti gambar asli bernama sama; kalau dicatat, yang asli meminjam normal map-nya.
            is_replaced = path.parent != SPRITES and (SPRITES / path.name).exists()
            if is_replaced and path.relative_to(ROOT).as_posix() not in game_data:
                continue
            source = find_recolor_source(path)
            if source is not None:
                borrowed[path.stem] = {"sheet": f"res://{source.relative_to(ROOT).as_posix()}"}
            elif path.name.startswith(tuple(arguments.only)):
                jobs.append((path, arguments.volume, arguments.detail))
    with Pool(max(1, min(6, (os.cpu_count() or 2) - 2))) as pool:
        for message in pool.imap_unordered(build_sheet, jobs):
            print(message, flush=True)
    lines = [f"  {json.dumps(name)}: {json.dumps(entry)}" for name, entry in sorted(borrowed.items())]
    TABLE.write_text("{\n" + ",\n".join(lines) + "\n}\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
