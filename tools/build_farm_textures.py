"""Membuat tekstur ladang dan kandang di `assets/textures/`:

- `tex_straw.png` dan `tex_burlap.png` (beserta `_n`) untuk ikatan jerami dan orang-orangan latihan
- `tex_grass_clump.png` dan `tex_wheat_clump.png`: empat bentuk rumpun berjajar, dipakai
  `grass_clump.gdshader`
- `tex_straw_end.png` (beserta `_n`): ujung potong ikatan jerami, yaitu pangkal batang yang berjejal
- `tex_log_end.png` (beserta `_n`): lingkar tahun di ujung potong kayu, dipakai benda `build_common_props.gd`
- `tex_dead_fish.png`: ikan mati mengapung miring di danau Willowmere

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


def build_straw_end(rng):
    """Pangkal batang yang berjejal: bulatan kecil terang dengan lubang di tengah, dari yang dalam ke luar."""
    ramp = [to_rgb(c) for c in ("#a87f36", "#c79f4a", "#dbb860", "#ebd083", "#f5e3a6")]
    image = np.zeros((SIZE, SIZE, 3)) + to_rgb("#8a6428")
    height = np.zeros((SIZE, SIZE))
    for step in range(5200):
        level = min(4, int(step / 5200 * 4) + rng.integers(0, 2))
        x, y = rng.integers(0, SIZE, 2)
        for dy in range(-1, 3):
            for dx in range(-1, 3):
                if (dx in (-1, 2)) and (dy in (-1, 2)):
                    continue
                shade = level if dx + dy < 2 else max(0, level - 2)
                image[(y + dy) % SIZE, (x + dx) % SIZE] = ramp[shade]
                height[(y + dy) % SIZE, (x + dx) % SIZE] = level
        image[(y + 1) % SIZE, (x + 1) % SIZE] = ramp[max(0, level - 2)]
    save_with_normal("tex_straw_end", image, height, 0.12)


def build_log_end():
    """Lingkar tahun sepusat yang sedikit penyok, dengan retakan dari tengah. Satu gambar = satu ujung kayu."""
    rng = np.random.default_rng(23)
    grid = 64
    y, x = np.mgrid[0:grid, 0:grid] - (grid - 1) / 2
    angle = np.arctan2(y, x)
    radius = np.hypot(x + 1.5, y - 1) * (1 + 0.05 * np.sin(angle * 3 + 1) + 0.03 * np.sin(angle * 5))
    ramp = [to_rgb(c) for c in ("#7d5632", "#a87a49", "#c4965c", "#d8ae72", "#e4c088")]
    ring = (radius / 3.6 + 0.12 * rng.normal(size=grid)[radius.astype(int) % grid]) % 1.0
    level = np.where(ring < 0.3, 1, np.where(ring < 0.55, 2, 3)) + (rng.random((grid, grid)) < 0.07)
    level[radius < 2.2] = 1
    level[radius > 28.5] = 1
    height = level.astype(float)
    for turn, reach in ((0.5, 19), (2.5, 14), (4.4, 23)):
        for step in range(2, reach):
            bend = turn + 0.12 * np.sin(step * 0.6)
            px, py = (int(round(grid / 2 + step * f(bend))) for f in (np.cos, np.sin))
            level[py, px], height[py, px] = 0, -1
    big = lambda a: np.repeat(np.repeat(a, SIZE // grid, 0), SIZE // grid, 1)
    save_with_normal("tex_log_end", big(np.array(ramp)[level.clip(0, 4)]), big(height), 0.2)


def build_dead_fish():
    """Ikan tampak samping, kepala di kanan, 64 x 32 px dengan latar tembus pandang."""
    width, tall = 64, 32
    image = np.zeros((tall, width, 4), np.uint8)
    ramp = [to_rgb(c) for c in ("#4d6470", "#6f8a92", "#98adad", "#c3cdc2", "#e6e6d4")]
    fin, dark = to_rgb("#7d8f86"), to_rgb("#25323a")
    middle = 15.5
    solid = np.zeros((tall, width), bool)

    def put(x, y, color):
        image[y, x] = (*color.astype(int), 255)
        solid[y, x] = True

    def half(x):
        """Setengah tinggi badan: pangkal ekor ramping, terlebar sepertiga dari kepala, moncong lancip."""
        points = ((14, 1.8), (20, 3.6), (28, 6.4), (38, 8.4), (46, 8.0), (52, 6.2), (57, 3.4), (60, 0.8))
        return float(np.interp(x, *zip(*points)))

    # Ekor bercabang.
    for x in range(3, 16):
        spread = np.interp(x, (3, 15), (10.5, 1.6))
        notch = np.interp(x, (3, 9), (5.5, 0.0))
        for y in range(tall):
            if notch <= abs(y - middle) <= spread:
                put(x, y, fin * (0.82 if (y + x // 3) % 3 == 0 else 1.0))
    # Sirip punggung dan sirip perut.
    for x in range(27, 44):
        for y in range(int(middle - half(x) - np.interp(x, (27, 33, 44), (0.5, 4.5, 1.0))), int(middle)):
            put(x, y, fin * (0.82 if x % 3 == 0 else 1.0))
    for x in range(28, 37):
        for y in range(int(middle), int(middle + half(x) + np.interp(x, (28, 31, 37), (3.5, 3.5, 0.0)))):
            put(x, y, fin * (0.82 if x % 3 == 0 else 1.0))
    # Badan: punggung kebiruan ke perut pucat, dengan sisik berselang.
    for x in range(14, 61):
        for y in range(tall):
            if abs(y - middle) <= half(x):
                place = (y - middle + half(x)) / max(2 * half(x), 0.1)
                level = min(4, int(place * 4.6))
                if x < 47 and level < 4 and (x + 2 * (y % 2)) % 4 == 0:
                    level += 1
                put(x, y, ramp[level])
    # Tutup insang, sirip dada, mata yang memudar, dan mulut.
    for y, x in ((11, 48), (12, 47), (13, 47), (14, 46), (15, 46), (16, 46), (17, 47), (18, 47), (19, 48)):
        put(x, y, ramp[0])
    for y in range(16, 21):
        for x in range(39 + (y - 16) // 2, 45 - (y - 16) // 2):
            put(x, y, fin)
    for y in range(11, 15):
        for x in range(51, 55):
            put(x, y, ramp[4])
    for x, y in ((51, 11), (54, 11), (52, 12), (53, 13), (52, 13), (53, 12), (51, 14), (54, 14)):
        put(x, y, dark)
    for x in (57, 58, 59):
        put(x, 17, dark)
    # Garis tepi satu piksel di luar siluetnya.
    padded = np.pad(solid, 1)
    near = padded[:-2, 1:-1] | padded[2:, 1:-1] | padded[1:-1, :-2] | padded[1:-1, 2:]
    image[near & ~solid] = (*dark.astype(int), 255)
    Image.fromarray(image).save(OUT / "tex_dead_fish.png")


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
    build_straw_end(np.random.default_rng(12))
    build_dead_fish()
    build_log_end()
    build_burlap(np.random.default_rng(12))
    build_grass(np.random.default_rng(21))
    build_wheat(np.random.default_rng(14))
    print("Tekstur ladang tersimpan di", OUT)
