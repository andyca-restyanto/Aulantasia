"""Membuat gambar kecil untuk animasi sihir Rune (assets/textures/fx_spell_*.png).

Semuanya pixel-art abu-abu terang 32x32 yang diperbesar dua kali tanpa dihaluskan. Warnanya
diberikan SpellVfx menurut elemen dan `accent` sihirnya, jadi jangan menambahkan warna di sini.

    python tools/build_spell_textures.py [--preview file.png]
"""
import argparse
import math
from pathlib import Path

from PIL import Image, ImageDraw

SIZE = 32
OUT = Path(__file__).resolve().parent.parent / "assets" / "textures"
# Tepi, badan, dan bagian paling terang.
EDGE, BODY, LIGHT, WHITE = (120, 255), (185, 255), (228, 255), (255, 255)


def polygon(draw, points, tone):
    draw.polygon([(round(x), round(y)) for x, y in points], fill=tone)


def scaled(points, center, factor):
    cx, cy = center
    return [(cx + (x - cx) * factor, cy + (y - cy) * factor) for x, y in points]


def layered(draw, points, center=(16, 16), steps=((1.0, EDGE), (0.78, BODY), (0.5, LIGHT), (0.24, WHITE))):
    for factor, tone in steps:
        polygon(draw, scaled(points, center, factor), tone)


def star_points(count, outer, inner, center=(16, 16), turn=-90):
    points = []
    for index in range(count * 2):
        radius = outer if index % 2 == 0 else inner
        angle = math.radians(turn + index * 180 / count)
        points.append((center[0] + math.cos(angle) * radius, center[1] + math.sin(angle) * radius))
    return points


def flame(draw):
    outline = [(16, 0), (21, 8), (22, 5), (27, 15), (27, 23), (22, 30), (10, 30), (5, 23), (6, 14), (10, 17), (11, 8)]
    layered(draw, outline, (16, 26))


def meteor(draw):
    for index, tone in enumerate((EDGE, BODY, LIGHT)):
        draw.polygon([(30 - index, 1 + index), (9 + index * 2, 13), (19, 23 - index * 2)], fill=tone)
    draw.ellipse((3, 12, 20, 29), fill=EDGE)
    draw.ellipse((5, 14, 18, 27), fill=BODY)
    draw.ellipse((6, 18, 12, 24), fill=WHITE)
    draw.ellipse((13, 16, 16, 19), fill=EDGE)


def crystal(draw):
    polygon(draw, [(16, 0), (23, 9), (22, 25), (16, 31), (10, 25), (9, 9)], EDGE)
    polygon(draw, [(16, 2), (16, 29), (11, 24), (11, 10)], LIGHT)
    polygon(draw, [(16, 2), (21, 10), (20, 24), (16, 29)], BODY)
    draw.line([(13, 9), (13, 22)], fill=WHITE)


def snow(draw):
    for index in range(6):
        angle = math.radians(index * 60)
        dx, dy = math.sin(angle), -math.cos(angle)
        draw.line([(16, 16), (round(16 + dx * 14), round(16 + dy * 14))], fill=LIGHT, width=2)
        for side in (-0.6, 0.6):
            bx, by = 16 + dx * 8, 16 + dy * 8
            draw.line([(round(bx), round(by)), (
                round(bx + math.sin(angle + side) * 5), round(by - math.cos(angle + side) * 5))], fill=WHITE)
    draw.ellipse((13, 13, 19, 19), fill=WHITE)


def drop(draw):
    outline = [(16, 1), (24, 16), (25, 22), (21, 29), (16, 31), (11, 29), (7, 22), (8, 16)]
    layered(draw, outline, (16, 21), ((1.0, EDGE), (0.82, BODY), (0.5, LIGHT)))
    draw.ellipse((11, 18, 14, 23), fill=WHITE)


def feather(draw):
    polygon(draw, [(28, 2), (29, 10), (22, 20), (11, 26), (7, 22), (12, 11), (20, 4)], BODY)
    polygon(draw, [(27, 3), (20, 5), (13, 12), (9, 22)], LIGHT)
    draw.line([(27, 3), (3, 30)], fill=WHITE, width=2)
    for x, y in ((22, 17), (17, 21), (13, 14)):
        draw.line([(x, y), (x + 3, y + 3)], fill=(0, 0), width=1)


def petal(draw):
    outline = [(16, 2), (23, 8), (26, 17), (22, 26), (16, 30), (10, 26), (6, 17), (9, 8)]
    layered(draw, outline, (16, 24))
    draw.line([(16, 2), (16, 7)], fill=(0, 0), width=2)


def leaf(draw):
    polygon(draw, [(28, 3), (28, 14), (20, 25), (8, 27), (5, 19), (12, 8)], EDGE)
    polygon(draw, [(26, 5), (25, 14), (18, 23), (9, 25), (8, 19), (14, 10)], BODY)
    draw.line([(26, 5), (3, 30)], fill=WHITE, width=2)
    for x, y in ((20, 11), (15, 16)):
        draw.line([(x, y), (x + 5, y + 1)], fill=LIGHT)
        draw.line([(x, y), (x - 1, y - 5)], fill=LIGHT)


def rock(draw):
    polygon(draw, [(12, 2), (23, 4), (30, 13), (28, 25), (18, 30), (6, 27), (1, 17), (4, 7)], EDGE)
    polygon(draw, [(12, 4), (22, 6), (26, 13), (15, 17), (4, 15), (6, 8)], LIGHT)
    polygon(draw, [(15, 18), (26, 14), (26, 24), (18, 28)], BODY)
    draw.line([(12, 5), (15, 17), (13, 28)], fill=EDGE)


def star(draw):
    layered(draw, star_points(4, 15, 4))
    layered(draw, star_points(4, 8, 3, turn=-45), steps=((1.0, LIGHT), (0.5, WHITE)))


def moon(draw):
    draw.ellipse((2, 2, 29, 29), fill=BODY)
    draw.ellipse((4, 4, 27, 27), fill=LIGHT)
    draw.ellipse((11, -1, 34, 24), fill=(0, 0))
    draw.arc((2, 2, 29, 29), 80, 200, fill=WHITE, width=2)


def sun(draw):
    layered(draw, star_points(12, 15, 9), steps=((1.0, EDGE), (0.85, BODY)))
    draw.ellipse((7, 7, 25, 25), fill=LIGHT)
    draw.ellipse((10, 10, 22, 22), fill=WHITE)


def crown(draw):
    polygon(draw, [(2, 8), (9, 16), (16, 3), (23, 16), (30, 8), (27, 27), (5, 27)], BODY)
    polygon(draw, [(6, 15), (10, 20), (16, 9), (22, 20), (26, 15), (24, 23), (8, 23)], LIGHT)
    draw.rectangle((5, 24, 27, 27), fill=WHITE)
    for x, y in ((2, 7), (16, 2), (30, 7)):
        draw.ellipse((x - 2, y - 2, x + 2, y + 2), fill=WHITE)
    draw.rectangle((15, 17, 17, 20), fill=EDGE)


def thorn(draw):
    polygon(draw, [(16, 0), (20, 14), (19, 31), (13, 31), (12, 14)], EDGE)
    polygon(draw, [(16, 1), (17, 14), (16, 31), (13, 31), (13, 14)], LIGHT)
    for y, side in ((12, 1), (18, -1), (24, 1)):
        draw.polygon([(16 + side * 3, y), (16 + side * 11, y - 5), (16 + side * 3, y + 4)], fill=BODY)


def hammer(draw):
    draw.rectangle((14, 14, 18, 31), fill=EDGE)
    draw.rectangle((15, 14, 16, 31), fill=BODY)
    polygon(draw, [(3, 2), (28, 2), (31, 5), (31, 14), (28, 17), (3, 17), (0, 14), (0, 5)], EDGE)
    draw.rectangle((3, 4, 28, 13), fill=BODY)
    draw.rectangle((4, 4, 27, 7), fill=LIGHT)
    draw.rectangle((13, 2, 18, 17), fill=WHITE)


def gear(draw):
    for index in range(8):
        angle = math.radians(index * 45)
        x, y = 16 + math.cos(angle) * 12, 16 + math.sin(angle) * 12
        draw.rectangle((round(x) - 3, round(y) - 3, round(x) + 2, round(y) + 2), fill=BODY)
    draw.ellipse((4, 4, 27, 27), fill=BODY)
    draw.ellipse((6, 6, 25, 25), fill=LIGHT)
    draw.ellipse((11, 11, 20, 20), fill=(0, 0))
    draw.ellipse((13, 13, 18, 18), fill=WHITE)


def sword(draw):
    polygon(draw, [(16, 31), (11, 25), (11, 9), (20, 9), (20, 25)], EDGE)
    polygon(draw, [(16, 29), (12, 24), (12, 9), (16, 9)], WHITE)
    polygon(draw, [(16, 29), (19, 24), (19, 9), (16, 9)], BODY)
    draw.rectangle((6, 7, 25, 9), fill=LIGHT)
    draw.rectangle((14, 1, 17, 7), fill=BODY)
    draw.rectangle((13, 0, 18, 1), fill=WHITE)


def wing(draw):
    """Satu sayap kanan; sayap kirinya dicerminkan SpellVfx."""
    for index, (length, tone) in enumerate(((29, LIGHT), (27, BODY), (23, LIGHT), (18, BODY), (13, LIGHT))):
        y = 4 + index * 5
        polygon(draw, [(0, 14 + index * 2), (length, y - 3), (length + 1, y), (length - 6, y + 4), (0, 20 + index * 2)], tone)
    draw.line([(0, 15), (28, 1)], fill=WHITE, width=2)


def phoenix(draw):
    for side in (-1, 1):
        for index, (reach, lift, tone) in enumerate(((15, 2, EDGE), (14, 7, BODY), (11, 12, LIGHT))):
            polygon(draw, [(16, 12 + index), (16 + side * reach, lift), (16 + side * (reach - 3), lift + 7), (16, 20)], tone)
        polygon(draw, [(16, 20), (16 + side * 6, 31), (16 + side * 2, 26)], BODY)
    polygon(draw, [(16, 4), (19, 12), (17, 28), (15, 28), (13, 12)], WHITE)
    draw.ellipse((13, 3, 18, 9), fill=WHITE)
    draw.polygon([(18, 5), (22, 7), (18, 8)], fill=LIGHT)


def serpent(draw):
    """Kepala naga air menghadap kanan."""
    polygon(draw, [(0, 9), (12, 6), (20, 8), (31, 14), (30, 18), (20, 18), (28, 22), (24, 25), (12, 25), (0, 23)], EDGE)
    polygon(draw, [(0, 12), (12, 9), (20, 11), (28, 15), (18, 16), (12, 21), (0, 20)], LIGHT)
    polygon(draw, [(12, 7), (4, 0), (7, 9)], WHITE)
    polygon(draw, [(17, 8), (12, 1), (13, 9)], WHITE)
    draw.rectangle((17, 11, 19, 13), fill=(20, 255))


def lotus(draw):
    for x, lean, tone in ((4, -9, EDGE), (28, 9, EDGE), (8, -5, BODY), (24, 5, BODY)):
        polygon(draw, [(16, 28), (x - 3 if lean < 0 else x - 4, 17), (x + lean * 0.3, 8), (x + 4, 17)], tone)
    polygon(draw, [(16, 29), (10, 17), (16, 3), (22, 17)], LIGHT)
    polygon(draw, [(16, 27), (13, 18), (16, 9), (19, 18)], WHITE)


def bubble(draw):
    draw.ellipse((3, 3, 28, 28), fill=(210, 90))
    draw.ellipse((3, 3, 28, 28), outline=LIGHT, width=2)
    draw.arc((7, 7, 24, 24), 180, 270, fill=WHITE, width=2)
    draw.rectangle((20, 20, 22, 22), fill=WHITE)


def wisp(draw):
    """Arwah kecil dengan dua mata gelap."""
    polygon(draw, [(16, 1), (24, 7), (26, 17), (24, 25), (27, 31), (19, 27), (15, 31), (12, 26), (5, 30), (7, 23), (6, 13), (9, 6)], BODY)
    polygon(draw, [(16, 4), (22, 9), (23, 17), (20, 23), (11, 22), (9, 13)], LIGHT)
    draw.rectangle((11, 12, 13, 16), fill=(15, 255))
    draw.rectangle((18, 12, 20, 16), fill=(15, 255))


def fang(draw):
    """Rahang atas; rahang bawahnya dibalik SpellVfx."""
    draw.rectangle((0, 0, 31, 7), fill=EDGE)
    draw.rectangle((0, 1, 31, 4), fill=BODY)
    for index, x in enumerate((0, 8, 16, 24)):
        length = 31 if index in (0, 3) else 23
        draw.polygon([(x, 6), (x + 7, 6), (x + 3, length)], fill=LIGHT)
        draw.line([(x + 2, 7), (x + 3, length - 3)], fill=WHITE)


def lance(draw):
    """Lembing petir mendatar, ujungnya di kanan."""
    polygon(draw, [(0, 14), (18, 13), (18, 6), (31, 16), (18, 25), (18, 18), (0, 17)], BODY)
    polygon(draw, [(4, 15), (20, 15), (20, 10), (29, 16), (20, 21), (20, 17), (4, 16)], WHITE)


def thunder(draw):
    """Tombak kilat bersudut tajam, ujungnya di kanan."""
    polygon(draw, [(0, 11), (13, 7), (11, 13), (22, 10), (20, 15), (31, 19), (15, 23), (17, 18), (6, 21), (9, 14)], BODY)
    polygon(draw, [(5, 11), (11, 9), (9, 15), (20, 12), (18, 17), (27, 19), (18, 20), (19, 16), (9, 18), (11, 12)], WHITE)


def cloud(draw):
    for box, tone in (((1, 12, 15, 27), EDGE), ((8, 5, 25, 24), BODY), ((17, 11, 31, 26), EDGE), ((4, 13, 14, 22), BODY), ((11, 7, 21, 17), LIGHT)):
        draw.ellipse(box, fill=tone)
    draw.rectangle((7, 22, 25, 26), fill=EDGE)


SHAPES = [
    flame, meteor, crystal, snow, drop, feather, petal, leaf, rock, star, moon, sun, crown, thorn, hammer,
    gear, sword, wing, phoenix, serpent, lotus, bubble, wisp, fang, lance, cloud, thunder]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--preview", type=Path)
    preview = parser.parse_args().preview
    images = []
    for shape in SHAPES:
        image = Image.new("LA", (SIZE, SIZE), (255, 0))
        shape(ImageDraw.Draw(image))
        image = image.resize((SIZE * 2, SIZE * 2), Image.NEAREST).convert("RGBA")
        image.save(OUT / f"fx_spell_{shape.__name__}.png", optimize=True)
        images.append(image)
    print(f"{len(images)} gambar ditulis ke {OUT}")
    if preview:
        sheet = Image.new("RGBA", (9 * 140, 3 * 140), (40, 44, 60, 255))
        for index, image in enumerate(images):
            large = image.resize((128, 128), Image.NEAREST)
            sheet.alpha_composite(large, (index % 9 * 140 + 6, index // 9 * 140 + 6))
        sheet.save(preview)


if __name__ == "__main__":
    main()
