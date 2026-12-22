"""Mengolah sprite sheet dari AI (latar hijau, 4 kolom x 3 baris) menjadi sheet siap pakai.

Jalankan dari folder proyek (butuh Python dengan Pillow dan NumPy):

    python tools/build_sprite_sheets.py

Masukan di assets/sprites/, assets/sprites/ch3/, assets/sprites/ch4/, atau assets/sprites/ch4/npc/ (hasil tools/nano_banana.py
dan tools/openrouter_nanobanana3.py); hasilnya selalu ditulis ke assets/sprites/:
    {id}_battle_sheet.jpeg, {id}_battle_enemy_sheet.jpeg
        -> {id}_battle_sheet.png (512x384)
    {id}_overworld_sheet.jpeg (arah depan) dan {id}_overworld_{arah}.jpeg
        -> {id}_overworld_sheet.png (512x1920), hanya bila semua arah sudah ada

Gambar yang selnya tidak persegi (misalnya rasio 3:2) dipotong persegi mengikuti letak tokohnya,
jadi badannya tidak menjadi gepeng.

Awalan ID boleh dibatasi supaya sheet lama tidak ditulis ulang:

    python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_

Arah: frontleft, left, backleft, back (front_left dan back_left juga dikenali). Arah kanan tidak
perlu digambar: CharacterSprite3D mencerminkan arah kiri dengan flip_h.
"""

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

SPRITES = Path("assets/sprites")
# Folder gambar mentah; yang lebih awal didahulukan bila nama berkasnya sama.
SOURCES = [SPRITES / "ch4", SPRITES / "ch4" / "npc", SPRITES / "ch3", SPRITES]
FRAME = 128
COLUMNS, ROWS = 4, 3
# Urutan baris = CharacterSprite3D.Facing dari DOWN sampai UP.
DIRECTIONS = ["front", "frontleft", "left", "backleft", "back"]
ALIASES = {"frontleft": "front_left", "backleft": "back_left"}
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
        if part is body or (len(part) >= SPECK_PIXELS and not is_spill):
            result[tuple(np.transpose(part))] = True
    return result


def build_frame(cell: Image.Image) -> Image.Image:
    color, alpha = key_out_green(np.asarray(cell.convert("RGB")))
    # Rata-rata per piksel dengan warna dikali alpha, supaya tepi tidak tercampur hijau.
    layers = [
        np.asarray(Image.fromarray(layer.astype(np.float32)).resize(
            (FRAME, FRAME), Image.Resampling.BOX))
        for layer in [alpha * 255.0] + [color[..., index] * alpha for index in range(3)]]
    coverage = layers[0] / 255.0
    rgb = np.stack(layers[1:], axis=-1) / np.maximum(coverage, 1e-3)[..., None]
    solid = remove_specks(coverage > 0.5)
    frame = np.zeros((FRAME, FRAME, 4), np.uint8)
    frame[..., :3] = np.clip(rgb, 0, 255) * solid[..., None]
    frame[..., 3] = solid * 255
    # Telapak kaki harus menyentuh tepi bawah frame.
    filled = np.nonzero(solid.any(axis=1))[0]
    if filled.size:
        frame = np.roll(frame, FRAME - 1 - filled[-1], axis=0)
    return Image.fromarray(frame)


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
    for column, center in enumerate(centers):
        left, right = max(0, round(center - reach)), min(source.width, round(center + reach))
        strip = source.crop((left, 0, right, side * ROWS))
        result.paste(strip, (round((column + 0.5) * side - (center - left)), 0))
    return result


def remove_green_tint(frame: Image.Image) -> Image.Image:
    """Mengembalikan warna sayap yang tercampur hijau latar; warna lain tidak berubah."""
    pixels = np.asarray(frame).copy()
    red, green, blue = (pixels[..., index].astype(float) for index in range(3))
    pixels[..., 1] = np.minimum(green, np.maximum(red * GOLD_GREEN_RATIO, blue))
    return Image.fromarray(pixels)


def build_sheet(path: Path) -> Image.Image:
    source = Image.open(path).convert("RGB")
    if abs(source.width / COLUMNS / (source.height / ROWS) - 1) > SQUARE_TOLERANCE:
        source = square_cells(source)
    width, height = source.width / COLUMNS, source.height / ROWS
    sheet = Image.new("RGBA", (FRAME * COLUMNS, FRAME * ROWS))
    for row in range(ROWS):
        for column in range(COLUMNS):
            box = [
                (column + CELL_INSET) * width, (row + CELL_INSET) * height,
                (column + 1 - CELL_INSET) * width, (row + 1 - CELL_INSET) * height]
            frame = build_frame(source.crop([round(value) for value in box]))
            if path.stem in TRANSLUCENT_STEMS:
                frame = remove_green_tint(frame)
            sheet.paste(frame, (column * FRAME, row * FRAME))
    return sheet


def find_source(stem: str) -> Path | None:
    for folder in SOURCES:
        for extension in ("jpeg", "jpg", "webp"):
            path = folder / f"{stem}.{extension}"
            if path.exists():
                return path
    return None


def build_overworld(character_id: str) -> None:
    sources = {"front": find_source(f"{character_id}_overworld_sheet")}
    for direction in DIRECTIONS[1:]:
        sources[direction] = (
            find_source(f"{character_id}_overworld_{direction}")
            or find_source(f"{character_id}_overworld_{ALIASES.get(direction, direction)}"))
    missing = [direction for direction in DIRECTIONS if sources[direction] is None]
    if missing:
        print(f"TUNGGU {character_id}_overworld: belum ada {', '.join(missing)}")
        return
    result = Image.new("RGBA", (FRAME * COLUMNS, FRAME * ROWS * len(DIRECTIONS)))
    for index, direction in enumerate(DIRECTIONS):
        result.paste(build_sheet(sources[direction]), (0, index * FRAME * ROWS))
    output = SPRITES / f"{character_id}_overworld_sheet.png"
    result.save(output)
    print(f"BUAT   {output}")


def find_stems(pattern: str) -> list[str]:
    return sorted({path.stem for folder in SOURCES for path in folder.glob(pattern)})


def main() -> None:
    parser = argparse.ArgumentParser(description="Mengolah sprite sheet mentah dari AI.")
    parser.add_argument("--only", nargs="+", metavar="AWALAN", default=[""],
                        help="hanya ID berawalan ini, misalnya char_ch4_")
    prefixes = tuple(parser.parse_args().only)
    if not SPRITES.is_dir():
        sys.exit("Jalankan dari folder proyek (assets/sprites tidak ditemukan).")
    for stem in find_stems("*_battle*_sheet.jp*g"):
        if not stem.startswith(prefixes):
            continue
        output = SPRITES / f"{stem}.png"
        build_sheet(find_source(stem)).save(output)
        print(f"BUAT   {output}")
    for stem in find_stems("*_overworld_sheet.jp*g"):
        if stem.startswith(prefixes):
            build_overworld(stem.removesuffix("_overworld_sheet"))


if __name__ == "__main__":
    main()
