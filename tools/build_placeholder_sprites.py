"""Membuat sprite sementara untuk tokoh dan NPC yang gambarnya belum ada.

Jalankan dari folder proyek, sesudah tools/build_sprite_sheets.py:

    python tools/build_placeholder_sprites.py [--only char_ch5_ npc_vaelen_]

Semua path dibaca dari `assets` di data/json/characters.json, npcs.json, dan monsters.json. Yang
dibuat:
    - `overworld_sprite`: hanya bila gambar mentahnya baru sebagian arah. Arah yang belum ada
      meminjam arah terdekat; bila baru ada gambar depan, arah lainnya dihitung `turn_sprites.py`
      dari gambar itu (butuh letak mata di sprite_faces.json). Bila belum ada gambar sama sekali, file ini dibiarkan kosong supaya
      game memakai `sprite_sheet`.
    - `sprite_sheet`: disusun dari sheet overworld bila ada, bila belum berupa boneka berwarna
      kontras dengan inisial namanya.
    - `battle_sheet`: pose menghadap kiri yang dipinjam dari `sprite_sheet`.
    - `sprite_sheet` musuh yang hanya punya battle sheet (boss): kuda-kudanya, untuk tampil di peta.
      Arah belakangnya tidak ada, jadi jangan menghadapkannya membelakangi kamera.

File sementara ditandai di metadata PNG-nya. Gambar asli tidak pernah ditimpa, dan setiap kali
skrip ini dijalankan hanya file bertanda yang dibuat ulang. File asli yang ditaruh dengan nama
yang sama, atau dibuat build_sprite_sheets.py, langsung menggantikannya.
"""

import argparse
import colorsys
import json
import math
import os
import sys
from multiprocessing import Pool
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont
from PIL.PngImagePlugin import PngInfo

# Tanpa ini Python meninggalkan folder __pycache__ di tools/.
sys.dont_write_bytecode = True
from build_sprite_sheets import (  # noqa: E402
    COLUMNS, DIRECTIONS, FRAME, ROWS, SPRITES, find_direction, join_sheets, limit_colors)
from turn_sprites import fill_directions  # noqa: E402

DATA = Path("data/json")
MARK = "aulantasia_placeholder"
# Catatan sheet yang arah lainnya dihitung dari gambar depan (tools/turn_sprites.py).
TURNED = "dihitung dari arah depan"
# Urutan baris sprite_sheet: CharacterSprite3D.Facing dari DOWN searah jarum jam sampai DOWN_RIGHT.
# Tiap baris: (indeks di DIRECTIONS, dicerminkan).
FACING_ROWS = [(0, False), (1, False), (2, False), (3, False), (4, False),
               (3, True), (2, True), (1, True)]
LEFT_ROW = 2
WALK_ROW = 1
OUTLINE = (24, 20, 32, 255)
SKIN = (255, 224, 189, 255)
# Awalan ID dari `--only`; kosong = semua.
PREFIXES: tuple[str, ...] = ("",)


def is_placeholder(path: Path) -> bool:
    with Image.open(path) as image:
        return MARK in image.info


def needs_build(path: Path) -> bool:
    return path.name.startswith(PREFIXES) and (not path.exists() or is_placeholder(path))


def save(sheet: Image.Image, path: Path, note: str) -> None:
    info = PngInfo()
    info.add_text(MARK, note)
    sheet.save(path, pnginfo=info, optimize=True)
    print(f"BUAT   {path.name}: {note}")


def build_partial_overworld(path: Path) -> bool:
    """Sheet overworld dari arah yang sudah digambar; `False` bila belum ada satu pun."""
    stem = path.stem.removesuffix("_overworld_sheet")
    sources = {}
    for index, direction in enumerate(DIRECTIONS):
        source = find_direction(stem, direction)
        if source is not None:
            sources[index] = source
    if not sources:
        return False
    borrowed = []
    chosen = []
    for index, direction in enumerate(DIRECTIONS):
        nearest = min(sources, key=lambda drawn: abs(drawn - index))
        if nearest != index:
            borrowed.append(direction)
        chosen.append(sources[nearest])
    sheet = join_sheets(chosen)
    if list(sources) == [0]:
        # Baru ada gambar depan: arah lainnya dihitung, supaya tokohnya tetap terlihat menoleh.
        turned = fill_directions(sheet, path.stem)
        if turned is not sheet:
            save(limit_colors(turned) if turned.width > FRAME * COLUMNS else turned, path,
                 f"arah {', '.join(borrowed)} {TURNED}")
            return True
    save(sheet, path, f"arah {', '.join(borrowed) or 'lengkap'} dipinjam")
    return True


def shrink(sheet: Image.Image) -> Image.Image:
    """Sheet 256 px menjadi 128 px; sheet jalan ini hanya terlihat sekilas saat kabur dari arena."""
    ratio = sheet.width // (FRAME * COLUMNS)
    if ratio <= 1:
        return sheet
    small = sheet.convert("RGBa").reduce(ratio).convert("RGBA")
    small.putalpha(small.getchannel("A").point(lambda alpha: 255 if alpha > 127 else 0))
    return small


def build_walk_from_overworld(overworld: Path, path: Path) -> None:
    sheet = Image.new("RGBA", (FRAME * COLUMNS, FRAME * len(FACING_ROWS)))
    with Image.open(overworld) as original:
        source = shrink(original)
        for row, (direction, mirrored) in enumerate(FACING_ROWS):
            for column in range(COLUMNS):
                # Kolom 0 dipakai sebagai pose diam.
                source_row = direction * ROWS + (0 if column == 0 else WALK_ROW)
                left, top = column * FRAME, source_row * FRAME
                frame = source.crop((left, top, left + FRAME, top + FRAME))
                if mirrored:
                    frame = frame.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
                sheet.paste(frame, (column * FRAME, row * FRAME))
    save(sheet, path, "disusun dari sheet overworld")


def draw_doll(draw: ImageDraw.ImageDraw, origin: tuple[int, int], facing: int, step: int,
              color: tuple[int, ...], initials: str) -> None:
    """Satu frame boneka; telapak kakinya di tepi bawah frame."""
    x, y = origin[0] + FRAME // 2, origin[1]
    angle = facing * math.tau / len(FACING_ROWS)
    look_x, look_y = -math.sin(angle), math.cos(angle)
    swing = (0, 5, 0, -5)[step]
    for side in (-1, 1):
        foot = side * 9
        lift = max(0, side * swing)
        draw.rectangle((x + foot - 7, y + 92, x + foot + 7, y + 127 - lift),
                       fill=(60, 52, 72, 255), outline=OUTLINE, width=2)
    draw.rounded_rectangle((x - 24, y + 50, x + 24, y + 104), 10, color, OUTLINE, 3)
    draw.ellipse((x - 21, y + 10, x + 21, y + 52), color, OUTLINE, 3)
    if look_y > -0.1:
        face_x = x + look_x * 9
        draw.ellipse((face_x - 13, y + 21, face_x + 13, y + 47), SKIN)
        for side in (-1, 1):
            eye = face_x + look_x * 5 + side * 6 * max(0.35, look_y)
            draw.rectangle((eye - 2, y + 31, eye + 1, y + 37), fill=OUTLINE)
    draw.text((x, y + 76), initials, (255, 255, 255, 255), ImageFont.load_default(24),
              anchor="mm", stroke_width=2, stroke_fill=OUTLINE)


def build_doll(path: Path, name: str, hue: float) -> None:
    red, green, blue = colorsys.hsv_to_rgb(hue, 0.85, 0.95)
    color = (round(red * 255), round(green * 255), round(blue * 255), 255)
    initials = "".join(word[0] for word in name.split()[:2]).upper()
    sheet = Image.new("RGBA", (FRAME * COLUMNS, FRAME * len(FACING_ROWS)))
    draw = ImageDraw.Draw(sheet)
    for row in range(len(FACING_ROWS)):
        for column in range(COLUMNS):
            draw_doll(draw, (column * FRAME, row * FRAME), row, column, color, initials)
    save(sheet, path, f"boneka berwarna ({initials})")


def build_battle(walk: Path, path: Path) -> None:
    sheet = Image.new("RGBA", (FRAME * COLUMNS, FRAME * ROWS))
    with Image.open(walk) as original:
        source = shrink(original)
        top = LEFT_ROW * FRAME
        idle = source.crop((0, top, FRAME, top + FRAME))
        steps = source.crop((0, top, FRAME * COLUMNS, top + FRAME))
        for column in range(COLUMNS):
            sheet.paste(idle, (column * FRAME, 0))
        sheet.paste(steps, (0, FRAME))
        sheet.paste(steps, (0, FRAME * 2))
        # Frame terakhir adalah pose kembali siaga.
        sheet.paste(idle, ((COLUMNS - 1) * FRAME, FRAME * 2))
    save(sheet, path, "pose dipinjam dari sprite_sheet, tanpa senjata")


def build_walk_from_battle(battle: Path, path: Path) -> None:
    """Baris pertama battle sheet untuk semua arah; arah kanan dicerminkan."""
    with Image.open(battle) as source:
        size = source.width // COLUMNS
        stance = source.crop((0, 0, size * COLUMNS, size))
    sheet = Image.new("RGBA", (size * COLUMNS, size * len(FACING_ROWS)))
    for row, (_, mirrored) in enumerate(FACING_ROWS):
        for column in range(COLUMNS):
            frame = stance.crop((column * size, 0, (column + 1) * size, size))
            if mirrored:
                frame = frame.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
            sheet.paste(frame, (column * size, row * size))
    save(sheet, path, "disusun dari battle sheet")


def build_monsters() -> None:
    with open(DATA / "monsters.json", encoding="utf-8") as file:
        monsters = json.load(file)["monsters"]
    for monster in monsters:
        walk = to_path(monster["assets"], "sprite_sheet")
        battle = to_path(monster["assets"], "battle_sheet")
        if not walk or not battle or not battle.exists():
            continue
        # Sheet pinjaman (mis. musuh yang memakai sheet NPC) tetap milik pemiliknya.
        is_own_sheet = walk.stem.removesuffix("_sheet") == battle.stem.removesuffix("_battle_sheet")
        if is_own_sheet and needs_build(walk):
            build_walk_from_battle(battle, walk)


def load_entries() -> list[dict]:
    entries = []
    for file_name, key in (("characters.json", "characters"), ("npcs.json", "npcs")):
        with open(DATA / file_name, encoding="utf-8") as file:
            entries += json.load(file)[key]
    return [entry for entry in entries if "assets" in entry]


def to_path(assets: dict, key: str) -> Path | None:
    value = assets.get(key, "")
    return Path(value.removeprefix("res://")) if value else None


def sibling_overworld(walk: Path) -> Path:
    return walk.with_name(walk.stem.removesuffix("_sheet") + "_overworld_sheet.png")


def main() -> None:
    global PREFIXES
    parser = argparse.ArgumentParser(description="Membuat sprite sementara.")
    parser.add_argument("--only", nargs="+", metavar="AWALAN", default=[""])
    PREFIXES = tuple(parser.parse_args().only)
    if not SPRITES.is_dir():
        sys.exit("Jalankan dari folder proyek (assets/sprites tidak ditemukan).")
    dolls = []
    walks = []
    battles = []
    entries = load_entries()
    overworlds = {to_path(entry["assets"], "overworld_sprite") for entry in entries} - {None}
    with Pool(max(1, min(6, (os.cpu_count() or 2) - 2))) as pool:
        pool.map(build_partial_overworld, sorted(filter(needs_build, overworlds)), chunksize=1)
    for entry in entries:
        assets = entry["assets"]
        overworld = to_path(assets, "overworld_sprite")
        walk = to_path(assets, "sprite_sheet")
        battle = to_path(assets, "battle_sheet")
        if walk and needs_build(walk):
            # Sheet pinjaman (mis. NPC Chapter 3 yang memakai sheet NPC lain) milik pemiliknya.
            is_own_sheet = overworld and (
                walk.stem.removesuffix("_sheet") == overworld.stem.removesuffix("_overworld_sheet"))
            if is_own_sheet and overworld.exists():
                walks.append((overworld, walk))
            elif not overworld and sibling_overworld(walk).exists():
                # Mis. anak Howlfen, yang sheet petanya ada tetapi tidak ditulis di JSON supaya `proportion` berlaku.
                walks.append((sibling_overworld(walk), walk))
            elif walk.stem == f"{entry['id']}_sheet":
                # Sheet pinjaman dibuat oleh pemiliknya, jadi tidak boleh ditimpa boneka.
                dolls.append((walk, entry["name"]))
        if battle and walk and needs_build(battle):
            battles.append((walk, battle))
    with Pool(max(1, min(6, (os.cpu_count() or 2) - 2))) as pool:
        pool.starmap(build_walk_from_overworld, dict.fromkeys(walks), chunksize=1)
    for index, (path, name) in enumerate(dolls):
        build_doll(path, name, index / len(dolls))
    for walk, battle in battles:
        build_battle(walk, battle)
    build_monsters()


if __name__ == "__main__":
    main()
