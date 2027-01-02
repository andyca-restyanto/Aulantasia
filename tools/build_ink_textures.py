"""Membuat coretan tinta ungu Wali Kota Corvin di dinding Kanal Bawah (Chapter 6):
- `ink_arrow.png`: panah sapuan kuas, ujungnya ke kanan; arah lain diputar oleh `tools/build_ch6_dungeons.py`.
- `ink_names.png`: baris-baris nama yang ditulis tangan, sengaja tidak terbaca.

Jalankan dari root proyek: python tools/build_ink_textures.py
"""
import math
import random
from pathlib import Path

from PIL import Image

TEXTURES = Path(__file__).resolve().parent.parent / "assets/textures"
INK = ((104, 44, 190), (134, 66, 226), (160, 96, 244))


def dab(image, rng, x, y, radius):
    """Satu cap kuas bulat dengan tepi kasar."""
    for py in range(int(y - radius) - 1, int(y + radius) + 2):
        for px in range(int(x - radius) - 1, int(x + radius) + 2):
            if 0 <= px < image.width and 0 <= py < image.height and math.hypot(px - x, py - y) <= radius + rng.uniform(-0.8, 0.4):
                image.putpixel((px, py), (*INK[min(2, int(rng.random() * 2.4))], 255))


def stroke(image, rng, points, radius, end_radius=None):
    """Sapuan kuas lewat `points`, menipis sampai `end_radius`."""
    end_radius = radius if end_radius is None else end_radius
    lengths = [math.dist(a, b) for a, b in zip(points, points[1:])]
    done = 0.0
    for (a, b), length in zip(zip(points, points[1:]), lengths):
        for k in range(int(length) + 1):
            t = k / max(length, 1)
            ratio = (done + k) / sum(lengths)
            dab(image, rng, a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, radius + (end_radius - radius) * ratio)
        done += length


def drip(image, rng, x, y, length):
    for k in range(length):
        dab(image, rng, x, y + k, 1.0 if k < length - 3 else 1.6)


def build_arrow():
    rng = random.Random(28)
    image = Image.new("RGBA", (96, 96))
    stroke(image, rng, [(10, 52), (34, 47), (60, 49), (82, 48)], 5.5, 4.5)
    stroke(image, rng, [(56, 22), (70, 34), (85, 48)], 5.0, 4.5)
    stroke(image, rng, [(85, 48), (72, 61), (55, 75)], 4.5, 3.0)
    image.save(TEXTURES / "ink_arrow.png")


def build_names():
    rng = random.Random(30)
    image = Image.new("RGBA", (256, 128))
    for row in range(6):
        y, x = 14 + row * 19, rng.randint(8, 16)
        while x < 236:
            # Satu nama: huruf awal tinggi, lalu gelombang kecil.
            points = [(x, y + 6), (x + 2, y - 6), (x + 5, y + 5)]
            x += 5
            for _ in range(rng.randint(4, 8)):
                points += [(x + 2, y + rng.choice((-1, 0, -5))), (x + 4, y + 5)]
                x += 4
            stroke(image, rng, [p for p in points if p[0] < 248], 1.0)
            x += rng.randint(9, 15)
    for x, y in ((60, 112), (171, 74), (214, 112)):
        drip(image, rng, x, y, rng.randint(8, 13))
    image.save(TEXTURES / "ink_names.png")


if __name__ == "__main__":
    build_arrow()
    build_names()
