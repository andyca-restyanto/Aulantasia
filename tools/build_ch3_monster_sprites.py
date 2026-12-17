"""Menggambar battle sheet sementara untuk monster Chapter 3 yang gambarnya belum ada.

Jalankan dari folder proyek, sesudah tools/build_sprite_sheets.py dan sebelum
tools/build_placeholder_sprites.py (yang menyusun wujud petanya dari battle sheet ini):

    python tools/build_ch3_monster_sprites.py

Tiap monster digambar sendiri, jadi siluetnya tidak meminjam monster chapter lain. File hasilnya
bertanda sementara: gambar asli `{id}_battle_sheet` yang dibuat build_sprite_sheets.py langsung
menggantikannya dan tidak pernah ditimpa. Prompt gambar aslinya di docs/chapter3_monsters_prompts.md.
"""

import math
import sys
from collections.abc import Callable

from PIL import Image, ImageDraw

sys.dont_write_bytecode = True
from build_placeholder_sprites import needs_build, save  # noqa: E402
from build_sprite_sheets import COLUMNS, FRAME, ROWS, SPRITES  # noqa: E402

# Digambar separuh ukuran lalu diperbesar, supaya pikselnya sebesar piksel sprite lain.
CELL = FRAME // 2
GROUND = CELL - 2
INK = (26, 20, 34, 255)


class Pose:
    """Keadaan satu frame: `lean` ke kiri (arah lawan), `reach` ayunan serangan, `bob` napas."""

    def __init__(self, frame: int) -> None:
        row, column = divmod(frame, COLUMNS)
        self.frame = frame
        self.bob = (0, 1, 2, 1)[column] if row == 0 else 0
        self.wave = math.sin(column * math.tau / COLUMNS)
        self.lean = (0, (2, 3, 4, 5), (-5, -8, -6, -2))[row]
        self.lean = self.lean if row == 0 else self.lean[column]
        self.reach = (0, 4, 4, 1)[column] if row == 2 else 0
        self.is_striking = row == 2 and column in (1, 2)


def shape(draw: ImageDraw.ImageDraw, points: list, color: str) -> None:
    draw.polygon(points, fill=color, outline=INK)


def oval(draw: ImageDraw.ImageDraw, x: float, y: float, rx: float, ry: float, color: str) -> None:
    draw.ellipse((x - rx, y - ry, x + rx, y + ry), fill=color, outline=INK)


def limb(draw: ImageDraw.ImageDraw, points: list, color: str, width: int = 2) -> None:
    draw.line(points, fill=INK, width=width + 2, joint="curve")
    draw.line(points, fill=color, width=width, joint="curve")


def dot(draw: ImageDraw.ImageDraw, x: float, y: float, color: str, size: int = 1) -> None:
    draw.rectangle((x - size, y - size, x + size - 1, y + size - 1), fill=color)


def draw_vellum_moth(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 32 + pose.lean, 34 - pose.bob
    flap = 7 * pose.wave + (6 if pose.is_striking else 0)
    for side in (-1, 1):
        tip = x + side * 23
        shape(draw, [(x, y - 4), (tip, y - 20 + flap), (tip + side * 3, y - 4 + flap), (x, y + 6)],
              "#e8d9b0")
        shape(draw, [(x, y + 3), (tip - side * 4, y + 4 + flap), (x + side * 9, y + 18)], "#cdb684")
        # Baris tulisan di sayapnya.
        for line in range(3):
            row = y - 9 + line * 4 + flap * 0.6
            draw.line((x + side * 8, row, x + side * 18, row - 1), fill="#6a4a9c")
    oval(draw, x, y + 4, 4, 11, "#7d6548")
    oval(draw, x - 1, y - 8, 5, 5, "#a08660")
    dot(draw, x - 4, y - 9, "#b45cff", 2)
    for side in (-1, 1):
        draw.line((x - 1, y - 12, x - 1 + side * 6, y - 20), fill=INK)
    for foot in (-3, 2):
        draw.line((x + foot, y + 14, x + foot, GROUND), fill="#8a6f4a")


def draw_sluice_lamprey(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x = 34 + pose.lean
    sway = 3 * pose.wave
    draw.ellipse((x - 18, GROUND - 6, x + 22, GROUND), fill="#2f6a86", outline=INK)
    body = [(x + 12, GROUND - 4), (x + 15 + sway, GROUND - 20), (x + 4 - sway, GROUND - 32),
            (x - 8, GROUND - 40 + pose.bob), (x - 17 - pose.reach, GROUND - 32 + pose.reach)]
    draw.line(body, fill=INK, width=15, joint="curve")
    draw.line(body, fill="#4c7f8c", width=12, joint="curve")
    draw.line([(px + 1, py + 3) for px, py in body], fill="#a9c7b8", width=4, joint="curve")
    mouth_x, mouth_y = body[-1]
    oval(draw, mouth_x - 2, mouth_y, 9, 9, "#b4566a")
    oval(draw, mouth_x - 3, mouth_y, 5, 5, "#3a1022")
    for tooth in range(8):
        angle = tooth * math.tau / 8
        dot(draw, mouth_x - 3 + 6 * math.cos(angle), mouth_y + 6 * math.sin(angle), "#f4ecd8")
    dot(draw, x - 6, GROUND - 43 + pose.bob, "#ffe27a", 2)


def draw_hollow_scarecrow(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 32 + pose.lean, pose.bob
    draw.rectangle((31, 40, 34, GROUND), fill="#6b4a2c", outline=INK)
    arm = pose.reach * 2
    limb(draw, [(x - 20 - arm, 25 + y + arm), (x, 24 + y), (x + 20, 25 + y - arm)], "#7a5734", 3)
    shape(draw, [(x - 10, 22 + y), (x + 10, 22 + y), (x + 13, 47 + y), (x + 5, 43 + y),
                 (x, 50 + y), (x - 6, 44 + y), (x - 13, 48 + y)], "#5b4a6e")
    draw.rectangle((x - 5, 30 + y, x, 36 + y), fill="#a06a3a", outline=INK)
    for side, reach in ((-1, arm), (1, 0)):
        hand = x + side * (21 + reach)
        for straw in (-3, 0, 3):
            draw.line((hand, 25 + y + reach, hand + side * 5, 27 + y + straw + reach),
                      fill="#e2b94e", width=1)
    # Sabit kayu di tangan depannya.
    grip = x - 20 - arm * 0.5
    limb(draw, [(grip, 34 + y + arm), (grip, 10 + y + arm)], "#7a5734", 1)
    draw.arc((grip - 13, 9 + y + arm, grip + 5, 27 + y + arm), 170, 320, INK, 4)
    draw.arc((grip - 12, 10 + y + arm, grip + 4, 26 + y + arm), 175, 315, "#e3e7ee", 2)
    oval(draw, x, 15 + y, 8, 8, "#d8c08a")
    shape(draw, [(x - 13, 10 + y), (x + 13, 10 + y), (x + 5, 7 + y), (x + 3, -1 + y),
                 (x - 6, 6 + y)], "#3f3148")
    dot(draw, x - 4, 15 + y, "#ff6a2a", 2)
    dot(draw, x + 3, 15 + y, "#ff6a2a", 2)
    draw.line((x - 5, 20 + y, x + 4, 20 + y), fill=INK)


def draw_gilded_locust(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x = 34 + pose.lean
    y = 42 - pose.bob - pose.reach * 2
    for leg in (-9, -2):
        limb(draw, [(x + leg, y + 4), (x + leg - 5, y + 10), (x + leg - 4, GROUND)], "#8a6414", 1)
    limb(draw, [(x + 8, y + 2), (x + 14, y - 15), (x + 18, GROUND)], "#c8951f", 3)
    shape(draw, [(x - 12, y - 6), (x + 24, y - 10), (x + 26, y - 2), (x - 8, y + 7)], "#e7b93a")
    shape(draw, [(x - 6, y - 8), (x + 27, y - 15 - abs(pose.wave) * 4), (x + 12, y)], "#fbe79a")
    oval(draw, x - 15, y - 5, 8, 9, "#c8951f")
    oval(draw, x - 17, y - 8, 3, 4, "#8e1f3a")
    for feeler in (-10, -4):
        draw.line((x - 16, y - 13, x - 22 + feeler * 0.4, y - 25), fill=INK)
    # Kantong uang yang dibawanya.
    oval(draw, x + 2, y + 9, 6, 6, "#7a4a2a")
    dot(draw, x + 2, y + 9, "#ffe27a", 2)


def draw_slag_snail(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 36 + pose.lean * 0.5, 38 - pose.bob * 0.5
    head = x - 22 - pose.reach
    shape(draw, [(head - 2, GROUND), (head - 3, GROUND - 13), (head + 7, GROUND - 14),
                 (x, GROUND - 9), (x + 24, GROUND)], "#7c5a52")
    oval(draw, x + 2, y, 19, 19, "#4a4450")
    for radius, color in ((14, "#ff8a2c"), (12, "#5a525e"), (7, "#ff5a1e"), (5, "#4a4450")):
        draw.ellipse((x + 2 - radius, y - radius, x + 2 + radius, y + radius), fill=color)
    for angle in (0.4, 1.5, 2.7, 3.9, 5.2):
        px, py = x + 2 + 16 * math.cos(angle), y + 16 * math.sin(angle)
        draw.line((x + 2 + 9 * math.cos(angle), y + 9 * math.sin(angle), px, py), fill="#ffb04a")
    for stalk in (0, 6):
        draw.line((head + stalk, GROUND - 13, head + stalk - 3, GROUND - 24 - pose.bob), fill=INK)
        dot(draw, head + stalk - 3, GROUND - 25 - pose.bob, "#ffd04a", 2)


def draw_prism_jelly(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 32 + pose.lean, 26 - pose.bob * 1.5
    colors = ["#ff7ab0", "#ffd166", "#7fe0ff", "#b48cff", "#ff9a6a"]
    for index, color in enumerate(colors):
        root = x - 14 + index * 7
        swing = 4 * math.sin(pose.frame * 1.5 + index) - pose.reach * 2
        limb(draw, [(root, y + 8), (root + swing, y + 20), (root - swing * 0.5, GROUND)], color, 1)
    shape(draw, [(x - 20, y + 9), (x - 18, y - 6), (x - 8, y - 18), (x + 8, y - 18),
                 (x + 18, y - 6), (x + 20, y + 9), (x + 10, y + 6), (x, y + 11),
                 (x - 10, y + 6)], "#9fb8f2")
    shape(draw, [(x - 8, y - 18), (x + 8, y - 18), (x, y + 4)], "#d9e6ff")
    shape(draw, [(x - 18, y - 6), (x - 8, y - 18), (x, y + 4)], "#f0b6e4")
    shape(draw, [(x + 18, y - 6), (x + 8, y - 18), (x, y + 4)], "#8fe3e0")
    oval(draw, x, y - 3, 4, 4, "#fff6c8")


def draw_rime_weaver(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 34 + pose.lean, 38 - pose.bob
    for side in (-1, 1):
        for index in range(4):
            spread = 8 + index * 6
            lift = pose.reach * 4 if side < 0 and index > 1 else 0
            limb(draw, [(x, y), (x + side * spread, y - 18 + index * 3 - lift),
                        (x + side * (spread + 5), GROUND - lift)], "#8fb4d8", 1)
    oval(draw, x + 8, y - 4, 13, 11, "#dcecf8")
    for points in ([(x + 8, y - 14), (x + 8, y + 4)], [(x, y - 9), (x + 16, y + 1)],
                   [(x + 16, y - 9), (x, y + 1)]):
        draw.line(points, fill="#6f9ccc")
    oval(draw, x - 7, y + 2, 8, 7, "#a9c8e4")
    for eye in ((-12, 0), (-9, -3), (-5, -3), (-9, 2)):
        dot(draw, x + eye[0], y + eye[1], "#2b4cc0")
    shape(draw, [(x - 12, y + 6), (x - 9, y + 6), (x - 12, y + 13)], "#f4fbff")


def draw_lantern_wraith(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 36 + pose.lean, pose.bob
    hem = 2 * pose.wave
    shape(draw, [(x - 8, 14 + y), (x, 5 + y), (x + 9, 14 + y), (x + 15, 42 + y),
                 (x + 12 + hem, GROUND), (x + 6, 52 + y), (x + hem, GROUND), (x - 5, 51 + y),
                 (x - 10 + hem, GROUND), (x - 13, 40 + y)], "#46506e")
    shape(draw, [(x - 6, 14 + y), (x, 9 + y), (x + 6, 15 + y), (x + 3, 23 + y), (x - 4, 23 + y)],
          "#171a2a")
    dot(draw, x - 3, 16 + y, "#ffd98a")
    dot(draw, x + 2, 16 + y, "#ffd98a")
    lamp_x = x - 20 - pose.reach
    limb(draw, [(x - 6, 27 + y), (lamp_x, 22 + y - pose.reach)], "#5d6a8e", 3)
    top = 23 + y - pose.reach
    draw.line((lamp_x, top, lamp_x, top + 5), fill=INK)
    oval(draw, lamp_x, top + 12, 9, 10, "#ffe9a8")
    draw.rectangle((lamp_x - 6, top + 5, lamp_x + 6, top + 19), fill="#ffc24a", outline=INK)
    oval(draw, lamp_x, top + 12, 3, 4 + abs(pose.wave), "#fff8dc")


def draw_crownless_armor(draw: ImageDraw.ImageDraw, pose: Pose) -> None:
    x, y = 34 + pose.lean, pose.bob * 0.5
    for leg in (-8, 5):
        draw.rectangle((x + leg - 3, 42, x + leg + 3, GROUND), fill="#8b8468", outline=INK)
    shape(draw, [(x + 4, 18 + y), (x + 17, 24 + y), (x + 19, 54 + y), (x + 9, 48 + y)], "#6b2438")
    shape(draw, [(x - 13, 19 + y), (x + 12, 19 + y), (x + 9, 43 + y), (x, 47 + y),
                 (x - 10, 43 + y)], "#b5ab84")
    draw.line((x - 1, 21 + y, x - 1, 44 + y), fill="#e8dcae")
    for side in (-14, 13):
        oval(draw, x + side, 22 + y, 6, 5, "#d1c69c")
    # Tidak ada kepala: hanya api pucat di lubang lehernya dan mahkota patah yang melayang.
    oval(draw, x - 1, 18 + y, 7, 3, "#171a2a")
    flame = 4 + pose.wave * 2
    shape(draw, [(x - 5, 18 + y), (x - 2, 9 + y - flame), (x + 4, 18 + y)], "#9fe8e0")
    shape(draw, [(x - 8, 5 + y), (x - 8, 0 + y), (x - 4, 3 + y), (x - 1, -1 + y), (x + 1, 3 + y),
                 (x + 1, 6 + y)], "#e9bf45")
    hand = (x - 18 - pose.reach, 33 + y)
    limb(draw, [(x - 14, 24 + y), hand], "#b5ab84", 4)
    tip = (x - 29, 52 + y) if pose.is_striking else (x - 25 + max(0, pose.lean * 2), 2 + y)
    draw.line((*hand, *tip), fill=INK, width=6)
    draw.line((*hand, *tip), fill="#cfd6de", width=3)


MONSTERS: dict[str, Callable[[ImageDraw.ImageDraw, Pose], None]] = {
    "mon_ch3_vellum_moth": draw_vellum_moth,
    "mon_ch3_sluice_lamprey": draw_sluice_lamprey,
    "mon_ch3_hollow_scarecrow": draw_hollow_scarecrow,
    "mon_ch3_gilded_locust": draw_gilded_locust,
    "mon_ch3_slag_snail": draw_slag_snail,
    "mon_ch3_prism_jelly": draw_prism_jelly,
    "mon_ch3_rime_weaver": draw_rime_weaver,
    "mon_ch3_lantern_wraith": draw_lantern_wraith,
    "mon_ch3_crownless_armor": draw_crownless_armor,
}


def main() -> None:
    if not SPRITES.is_dir():
        sys.exit("Jalankan dari folder proyek (assets/sprites tidak ditemukan).")
    for monster_id, paint in MONSTERS.items():
        path = SPRITES / f"{monster_id}_battle_sheet.png"
        if not needs_build(path):
            continue
        sheet = Image.new("RGBA", (CELL * COLUMNS, CELL * ROWS))
        for frame in range(COLUMNS * ROWS):
            cell = Image.new("RGBA", (CELL, CELL))
            paint(ImageDraw.Draw(cell), Pose(frame))
            # Telapaknya harus menyentuh tepi bawah frame.
            cell_bottom = cell.getbbox()[3]
            row, column = divmod(frame, COLUMNS)
            sheet.paste(cell.crop((0, 0, CELL, cell_bottom)),
                        (column * CELL, (row + 1) * CELL - cell_bottom))
        sheet = sheet.resize((FRAME * COLUMNS, FRAME * ROWS), Image.Resampling.NEAREST)
        save(sheet, path, "digambar skrip, menunggu gambar asli")


if __name__ == "__main__":
    main()
