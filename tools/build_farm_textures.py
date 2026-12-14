"""Membuat tekstur ladang dan kandang di `assets/textures/`:

- `tex_straw.png` dan `tex_burlap.png` (beserta `_n`) untuk ikatan jerami dan orang-orangan latihan
- `tex_grass_clump.png` dan `tex_wheat_clump.png`: empat bentuk rumpun berjajar, dipakai
  `grass_clump.gdshader`

Jalankan: `python tools/build_farm_textures.py`
"""
from pathlib import Path

import numpy as np
from PIL import Image

OUT = Path(__file__).resolve().parent.parent / "assets" / "textures"
SIZE = 256
VARIANTS = 4


def to_rgb(value):
    return np.array([int(value[i:i + 2], 16) for i in (1, 3, 5)], float)


def save_with_normal(name, image, height, strength):
    Image.fromarray(image.clip(0, 255).astype(np.uint8)).save(OUT / f"{name}.png")
    dx = (np.roll(height, -1, 1) - np.roll(height, 1, 1)) * strength
    dy = (np.roll(height, -1, 0) - np.roll(height, 1, 0)) * strength
    normal = np.dstack([-dx, dy, np.ones_like(height)])
    normal /= np.linalg.norm(normal, axis=-1, keepdims=True)
    Image.fromarray(((normal * 0.5 + 0.5) * 255).round().astype(np.uint8)).save(OUT / f"{name}_n.png")


def build_straw(rng):
    """Batang-batang jerami memanjang ke arah U, tanpa pola genteng seperti `tex_hay`."""
    ramp = [to_rgb(c) for c in ("#8f6a2c", "#ad8538", "#c79f4a", "#dbb860", "#ebd083")]
    image = np.zeros((SIZE, SIZE, 3)) + ramp[0]
    height = np.zeros((SIZE, SIZE))
    for step in range(1500):
        level = min(4, int(step / 1500 * 4) + rng.integers(0, 2))
        x, y = rng.integers(0, SIZE, 2)
        length = rng.integers(22, 70)
        slope = rng.normal(0.0, 0.07)
        for i in range(length):
            px, py = (x + i) % SIZE, int(round(y + slope * i)) % SIZE
            image[py, px] = ramp[level]
            image[(py + 1) % SIZE, px] = ramp[max(0, level - 1)]
            height[py, px], height[(py + 1) % SIZE, px] = level + 1, level
    save_with_normal("tex_straw", image, height, 0.16)


def build_burlap(rng):
    """Anyaman karung goni."""
    y, x = np.mgrid[0:SIZE, 0:SIZE]
    over = (x // 2 + y // 2) % 2
    tone = np.where(over, 1.0, 0.86) + rng.normal(0.0, 0.035, (SIZE, SIZE))
    tone += np.repeat(rng.normal(0.0, 0.04, (SIZE // 2, 1)), 2, 0)
    tone += np.repeat(rng.normal(0.0, 0.04, (1, SIZE // 2)), 2, 1)
    tone = np.round(tone * 14) / 14
    save_with_normal("tex_burlap", to_rgb("#c9ab7c") * tone[..., None], over.astype(float), 0.25)


def put(image, x, y, color):
    height, width = image.shape[:2]
    # Tepi kiri dan kanan dikosongkan supaya rumpun sebelahnya tidak terbawa.
    if 1 <= x < width - 1 and 0 <= y < height:
        image[y, x] = (*color, 255)


def build_grass(rng):
    """Helai melengkung dari satu pangkal, meruncing di ujung."""
    width, height = 40, 30
    ramp = [to_rgb(c) for c in ("#47762f", "#588a38", "#6ca044", "#85b654", "#9fca68")]
    sheet = np.zeros((height, width * VARIANTS, 4), np.uint8)
    for variant in range(VARIANTS):
        cell = np.zeros((height, width, 4), np.uint8)
        count = (11, 8, 13, 9)[variant]
        blades = []
        for i in range(count):
            spread = (i / (count - 1) - 0.5) * 2.0
            tall = (1.0 - 0.5 * abs(spread)) * rng.uniform(0.68, 1.0) * (height - 2)
            blades.append((rng.random(), spread, tall))
        for order, (_, spread, tall) in enumerate(sorted(blades)):
            base = width / 2 + spread * 5.5
            lean = spread * rng.uniform(6.0, 10.0) + rng.normal(0.0, 1.2)
            tone = 1 if order < count // 2 else 2
            for step in range(int(tall)):
                t = step / tall
                x = int(round(base + lean * t * t))
                level = min(4, tone + (t > 0.45) + (t > 0.8)) - (t < 0.15)
                y = height - 1 - step
                put(cell, x, y, ramp[level])
                if t < 0.62:
                    put(cell, x + 1, y, ramp[max(0, level - 1)])
        sheet[:, variant * width:(variant + 1) * width] = cell
    Image.fromarray(sheet, "RGBA").save(OUT / "tex_grass_clump.png")


def build_wheat(rng):
    """Batang gandum tegak dengan bulir berisi yang sedikit merunduk."""
    width, height = 48, 60
    stalk = [to_rgb(c) for c in ("#8b6a2c", "#a9823a", "#c39a48")]
    shadow = [to_rgb(c) for c in ("#5f4a20", "#7a5d27")]
    grain = [to_rgb(c) for c in ("#a8762a", "#cf9c3e", "#e8bd5a", "#f7dc8e")]
    sheet = np.zeros((height, width * VARIANTS, 4), np.uint8)
    for variant in range(VARIANTS):
        cell = np.zeros((height, width, 4), np.uint8)
        stems = []
        for i in range(13):
            base = 3 + i * (width - 7) / 12 + rng.uniform(-1.0, 1.0)
            stems.append((rng.random(), base, rng.uniform(0.74, 0.99) * (height - 3)))
        # Batang di belakang yang gelap menutup sela di pangkalnya.
        for x in range(1, width - 1):
            for step in range(int(rng.uniform(0.28, 0.5) * height)):
                put(cell, x, height - 1 - step, shadow[0 if step < 9 or x % 3 == 0 else 1])
        for order, (_, base, tall) in enumerate(sorted(stems)):
            lean = rng.normal(0.0, 2.6)
            side = 1 if lean >= 0 else -1
            tone = 0 if order < 5 else 1
            ear = int(rng.integers(13, 17))
            for step in range(int(tall) - ear):
                t = step / tall
                x = int(round(base + lean * t * t))
                put(cell, x, height - 1 - step, stalk[tone + (t > 0.35)])
                put(cell, x + 1, height - 1 - step, stalk[max(0, tone + (t > 0.35) - 1)])
            # Daun tipis di tengah batang.
            leaf = int(tall * rng.uniform(0.25, 0.45))
            for step in range(7):
                put(cell, int(round(base + side * (1 + step * 0.8))),
                    height - 1 - leaf - step + (step > 4) * (step - 4) * 2, stalk[tone + 1])
            for step in range(ear):
                t = (tall - ear + step) / tall
                x = int(round(base + lean * t * t + side * max(0, step - ear * 0.5) ** 2 * 0.03))
                y = height - 1 - (int(tall) - ear + step)
                lit = tone + 1
                wide = 0 if step in (0, ear - 1) else 1
                put(cell, x, y, grain[lit + (step % 3 == 1)])
                if wide:
                    put(cell, x - 1, y, grain[lit + (step % 3 == 0)])
                    put(cell, x + 1, y, grain[lit - (step % 3 == 0)])
        sheet[:, variant * width:(variant + 1) * width] = cell
    Image.fromarray(sheet, "RGBA").save(OUT / "tex_wheat_clump.png")


if __name__ == "__main__":
    build_straw(np.random.default_rng(11))
    build_burlap(np.random.default_rng(12))
    build_grass(np.random.default_rng(21))
    build_wheat(np.random.default_rng(14))
    print("Tekstur ladang tersimpan di", OUT)
