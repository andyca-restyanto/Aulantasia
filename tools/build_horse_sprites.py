"""Membuat sheet kuda (`assets/sprites/prop_horse_{brown,graze,white}.png`), dimainkan
`scripts/world/RoamingHorse.gd`.

Badan kuda disusun dari elipsoid dan tabung meruncing yang dilebur halus (signed distance field),
lalu dirender ke piksel dengan beberapa tingkat warna dan garis tepi gelap seperti sprite karakter.
Ubah bentuk kuda di sini, bukan di PNG-nya. Jalankan: `python tools/build_horse_sprites.py`

Baris sheet = arah di DIRECTIONS (arah kiri dicerminkan oleh game). Kolomnya: berdiri, kepala
setengah turun, dua frame merumput, lalu WALK_FRAMES frame berjalan.
"""
import os
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

# Tiap frame sudah dikerjakan di proses sendiri.
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")

import numpy as np  # noqa: E402
from PIL import Image  # noqa: E402

OUT = Path(__file__).resolve().parent.parent / "assets" / "sprites"
# Tinggi punuk kuda = 1 satuan model = SCALE satuan dunia; 1 satuan dunia = 128 piksel.
SCALE = 1.0
PIXELS = 128 * SCALE
FRAME = (256, 256)
# Titik (0, 0, 0) kuda ada di tengah lebar frame; barisnya digeser sampai kuku terbawah di tepi bawah.
ORIGIN_ROW = 262
CANVAS_HEIGHT = 332
# Kanan, kanan depan, depan, kanan belakang, belakang: putaran dan kemiringan pandangan (derajat).
DIRECTIONS = [(-14.0, 13.0), (-50.0, 17.0), (-82.0, 20.0), (38.0, 9.0), (80.0, 6.0)]
WALK_FRAMES = 6
# Setengah langkah kaki, dan bagian putaran saat kaki menapak.
STRIDE = 0.16
STANCE = 0.62
LIGHT = np.array([-0.45, 0.78, 0.5])

COAT, HAIR, HOOF, LEATHER, EYE = range(5)

# Warna dari paling gelap ke paling terang.
RAMPS = {
    "brown": {
        COAT: ["#4a2413", "#6e3719", "#944f22", "#b46a30", "#cf8a48"],
        HAIR: ["#17100f", "#241817", "#352423", "#4a3430", "#5e443c"],
    },
    "graze": {
        COAT: ["#2c1813", "#43261c", "#5c3726", "#764a33", "#906044"],
        HAIR: ["#8a6a3e", "#a88450", "#c6a267", "#dcbd83", "#eed6a2"],
    },
    "white": {
        COAT: ["#6f6d7c", "#9593a1", "#b9b6be", "#d8d4d6", "#f2eeea"],
        HAIR: ["#55525f", "#737080", "#93909d", "#b2aeb8", "#cfcbd0"],
    },
}
COMMON = {
    HOOF: ["#1c1614", "#2a211e", "#3b302b", "#4d4039", "#5f5048"],
    LEATHER: ["#16302a", "#1f4439", "#2c5b4b", "#3a7460", "#4b8d76"],
    EYE: ["#0c0808"] * 5,
}
SOCK = {"brown": "dark", "graze": "light", "white": "none"}


def length(v):
    return np.sqrt(np.einsum("...i,...i", v, v))


def cone(p, a, b, ra, rb, flat=1.0):
    """Tabung meruncing dari a (jari-jari ra) ke b (rb); `flat` memipihkannya ke samping."""
    a, b = np.array(a, p.dtype), np.array(b, p.dtype)
    q = p.copy()
    mid = a[2] + (b[2] - a[2]) * 0.5
    q[..., 2] = (q[..., 2] - mid) / flat + mid
    ab = b - a
    t = np.clip(((q - a) @ ab) / (ab @ ab), 0.0, 1.0)
    d = length(q - (a + t[..., None] * ab)) - (ra + (rb - ra) * t)
    return d * min(1.0, flat)


def blob(p, c, r):
    r = np.array(r, p.dtype)
    q = (p - np.array(c, p.dtype)) / r
    k0 = length(q)
    k1 = length(q / r)
    return k0 * (k0 - 1.0) / np.maximum(k1, 1e-6)


def blend(a, b, k):
    h = np.clip(0.5 + 0.5 * (b - a) / k, 0.0, 1.0)
    return b + (a - b) * h - k * h * (1.0 - h)


def chain(p, points, flat=1.0, k=0.02):
    d = None
    for (a, ra), (b, rb) in zip(points, points[1:]):
        part = cone(p, a, b, ra, rb, flat)
        d = part if d is None else blend(d, part, k)
    return d


def walk_leg(phase):
    """Geser maju-mundur dan angkatan satu kaki pada `phase` (0-1) putaran langkah."""
    phase %= 1.0
    if phase < STANCE:
        return STRIDE * (1.0 - 2.0 * phase / STANCE), 0.0
    swing = (phase - STANCE) / (1.0 - STANCE)
    return -STRIDE * np.cos(np.pi * swing), np.sin(np.pi * swing)


def mix(a, b, t):
    return np.array(a, float) + (np.array(b, float) - np.array(a, float)) * t


class Horse:
    """`head_down` 0 = tegak, 1 = merumput. `step` None = berdiri, selain itu putaran langkah 0-1."""

    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        self.has_saddle = has_saddle
        self.tail = tail
        g = self.head_down = head_down
        self.crest = mix([(0.28, 0.99), (0.40, 1.13), (0.51, 1.27), (0.60, 1.38)],
                         [(0.36, 0.86), (0.52, 0.76), (0.66, 0.60), (0.74, 0.44)], g)
        self.neck = [
            (mix((0.33, 0.80, 0), (0.34, 0.76, 0), g), 0.175 - 0.01 * g),
            (mix((0.46, 1.04, 0), (0.54, 0.64, 0), g), 0.13),
            (mix((0.61, 1.29, 0), (0.72, 0.42, 0), g), 0.088)]
        self.poll = mix((0.645, 1.31, 0.0), (0.74, 0.40, 0.0), g)
        self.nose = mix((0.90, 1.07, 0.0), (0.83, 0.09, 0.0), g)
        self.ear_direction = mix((-0.015, 0.115, 0.0), (0.04, 0.10, 0.0), g)
        self.jaw = mix((0.69, 1.21, 0), (0.735, 0.31, 0), g)
        self.brow = mix((0.06, 0.07, 0.0), (0.09, 0.025, 0.0), g)
        # (sisi, kaki depan?, geser, angkat)
        if step is None:
            # Kaki jauh sedikit bergeser supaya keempatnya terbaca.
            self.legs = [
                (0.095, True, 0.03, 0.0), (0.095, False, -0.03, 0.0),
                (-0.095, True, -0.15, 0.0), (-0.095, False, 0.12, 0.0)]
        else:
            # Irama empat ketukan: belakang lalu depan di sisi yang sama, bergantian sisi.
            self.legs = [
                (0.095, False, *walk_leg(step)), (0.095, True, *walk_leg(step - 0.25)),
                (-0.095, False, *walk_leg(step - 0.5)), (-0.095, True, *walk_leg(step - 0.75))]

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.10 * lift
        if is_fore:
            return [
                ((0.34, 0.66, z), 0.092), ((0.34 + shift * 0.6 + 0.07 * lift, 0.37 + 0.04 * lift, z), 0.042),
                ((0.34 + shift - 0.03 * lift, 0.12 + y, z), 0.028),
                ((0.365 + shift - 0.04 * lift, 0.05 + y, z), 0.034)]
        return [
            ((-0.38, 0.74, z), 0.145), ((-0.33 + shift * 0.4 + 0.03 * lift, 0.54, z), 0.088),
            ((-0.47 + shift * 0.9, 0.36 + 0.05 * lift, z), 0.042),
            ((-0.45 + shift - 0.02 * lift, 0.12 + y, z), 0.029),
            ((-0.425 + shift - 0.03 * lift, 0.05 + y, z), 0.034)]

    def coat(self, p):
        d = blob(p, (0.0, 0.75, 0), (0.44, 0.205, 0.175))
        d = blend(d, blob(p, (0.31, 0.76, 0), (0.19, 0.225, 0.155)), 0.10)
        d = blend(d, blob(p, (-0.37, 0.80, 0), (0.20, 0.205, 0.175)), 0.10)
        d = blend(d, cone(p, (0.26, 0.93, 0), (0.06, 0.91, 0), 0.055, 0.04), 0.10)
        d = blend(d, chain(p, self.neck, 0.72, 0.06), 0.09)
        head = cone(p, self.poll, self.nose, 0.083, 0.047, 0.8)
        head = blend(head, blob(p, self.jaw, (0.085, 0.085, 0.052)), 0.05)
        head = blend(head, blob(p, self.nose, (0.056, 0.05, 0.047)), 0.03)
        d = blend(d, head, 0.05)
        for z in (-0.045, 0.045):
            root = self.poll + np.array([-0.02 - 0.01 * self.head_down, 0.06, z])
            d = blend(d, cone(p, root, root + self.ear_direction + [0, 0, z * 0.3], 0.027, 0.004), 0.02)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg)), 0.06)
        return d

    def hoof(self, p):
        d = np.full(p.shape[:-1], 9.0)
        for leg in self.legs:
            x, y, z = self.leg_points(*leg)[-1][0]
            y -= 0.05
            part = cone(p, (x + 0.01, y + 0.055, z), (x + 0.022, y, z), 0.037, 0.052)
            d = np.minimum(d, np.maximum(part, y - p[..., 1]))
        return d

    def hair(self, p):
        s = self.tail
        d = chain(p, [
            ((-0.55, 0.90, 0), 0.028), ((-0.64, 0.86, 0), 0.042),
            ((-0.70, 0.68, 0.01 + s * 0.4), 0.062), ((-0.71, 0.44, 0.02 + s * 0.9), 0.058),
            ((-0.69, 0.24, 0.02 + s * 1.3), 0.012)], 1.0, 0.04)
        # Surai: helai-helai dari punggung leher jatuh ke sisi yang terlihat.
        steps = 13
        line = self.crest
        for i in range(steps):
            t = i / (steps - 1) * (len(line) - 1)
            j = min(int(t), len(line) - 2)
            x, y = line[j] + (line[j + 1] - line[j]) * (t - j)
            fall = 0.155 if i % 2 else 0.125
            root = (x, y, 0.0)
            middle = (x - 0.005, y - fall * 0.45, 0.085)
            tip = (x - 0.035 + 0.015 * self.head_down, y - fall - 0.03, 0.10)
            d = blend(d, cone(p, root, middle, 0.034, 0.030), 0.012)
            d = blend(d, cone(p, middle, tip, 0.030, 0.006), 0.012)
        lock = self.poll + self.brow * 0.7
        d = blend(d, cone(p, self.poll + [0.0, 0.085, 0.0], lock + [0.02, 0.01, 0.03], 0.03, 0.01), 0.02)
        return d

    def leather(self, p):
        if not self.has_saddle:
            return np.full(p.shape[:-1], 9.0)
        d = cone(p, (-0.10, 0.965, 0), (0.12, 0.955, 0), 0.055, 0.05, 1.7)
        d = blend(d, blob(p, (-0.135, 1.00, 0), (0.035, 0.055, 0.10)), 0.03)
        d = blend(d, blob(p, (0.145, 1.00, 0), (0.03, 0.06, 0.05)), 0.03)
        stirrup = cone(p, (0.05, 0.88, 0.19), (0.06, 0.62, 0.20), 0.012, 0.012)
        stirrup = np.minimum(stirrup, blob(p, (0.06, 0.585, 0.20), (0.04, 0.035, 0.02)))
        return np.minimum(d, stirrup)

    def eye(self, p):
        along = self.poll + (self.nose - self.poll) * 0.27 + self.brow * 0.28
        return blob(p, along + [0, 0, 0.060], (0.019, 0.019, 0.018))

    def all(self, p):
        return np.stack([self.coat(p), self.hair(p), self.hoof(p), self.leather(p), self.eye(p)])


def to_rgb(value):
    return np.array([int(value[i:i + 2], 16) for i in (1, 3, 5)], float)


def march(horse, origin, forward, active):
    """Jarak tiap piksel ke kuda; hanya piksel di `active` yang belum selesai yang dihitung."""
    active = active.copy()
    travel = np.where(active, 0.0, 9.0).astype(np.float32)
    for _ in range(90):
        if not active.any():
            break
        distance = horse.all(origin[active] + travel[active][..., None] * forward).min(axis=0)
        travel[active] += distance * 0.75
        rows = np.flatnonzero(active)
        active.flat[rows[(np.abs(distance) < 0.0015) | (travel.flat[rows] > 4.5)]] = False
    return travel


def render(name, horse, yaw, pitch):
    """Satu frame setinggi CANVAS_HEIGHT; digeser dan dipotong di `build_sheet`."""
    width, height = FRAME[0], CANVAS_HEIGHT
    sx = (np.arange(width) + 0.5 - width / 2) / PIXELS
    sy = (ORIGIN_ROW - np.arange(height) - 0.5) / PIXELS
    u, v = np.meshgrid(sx, sy)
    yaw, pitch = np.radians(yaw), np.radians(pitch)
    right = np.array([np.cos(yaw), 0.0, np.sin(yaw)])
    forward = np.array([np.sin(yaw) * np.cos(pitch), -np.sin(pitch), -np.cos(yaw) * np.cos(pitch)])
    up = np.cross(right, forward)
    origin = u[..., None] * right + v[..., None] * up - forward * 2.0
    origin, forward = origin.astype(np.float32), forward.astype(np.float32)
    # Kasar dulu, supaya latar yang jauh dari kuda tidak ikut dihitung.
    coarse = origin[2::4, 2::4]
    near_horse = march(horse, coarse, forward, np.ones(coarse.shape[:-1], bool)) < 4.5
    for _ in range(2):
        grown = near_horse.copy()
        for axis in (0, 1):
            for offset in (1, -1):
                grown |= np.roll(near_horse, offset, axis)
        near_horse = grown
    mask = near_horse.repeat(4, 0).repeat(4, 1)
    mask = np.pad(mask, ((0, height - mask.shape[0]), (0, width - mask.shape[1])))
    travel = march(horse, origin, forward, mask)
    hit = travel < 4.5
    # Yang meleset diganti satu titik jauh supaya hitungan berikutnya aman.
    point = np.where(hit[..., None], origin + travel[..., None] * forward, 9.0)
    fields = np.full((5, height, width), 9.0)
    fields[:, hit] = horse.all(point[hit])
    hit &= fields.min(axis=0) < 0.01
    material = fields.argmin(axis=0)

    e = 0.004
    normal = np.zeros((height, width, 3))
    normal[..., 1] = 1.0
    solid = point[hit].astype(float)
    gradient = np.stack([
        horse.all(solid + np.eye(3)[i] * e).min(axis=0) - horse.all(solid - np.eye(3)[i] * e).min(axis=0)
        for i in range(3)], axis=-1)
    normal[hit] = gradient / np.maximum(np.linalg.norm(gradient, axis=-1, keepdims=True), 1e-6)
    # Cahaya tetap dari kiri atas layar, ke mana pun kudanya menghadap.
    view = LIGHT / np.linalg.norm(LIGHT)
    flat_back = np.array([-np.sin(yaw), 0.0, np.cos(yaw)])
    light = view[0] * right + np.array([0.0, view[1], 0.0]) + view[2] * flat_back
    shade = 0.5 + 0.5 * (normal @ light)
    # Lekukan (ketiak, di antara kaki) lebih gelap.
    near = np.full((height, width), 9.0)
    near[hit] = horse.all(solid + normal[hit] * 0.07).min(axis=0)
    shade = shade * (0.55 + 0.45 * np.clip(near / 0.07, 0.0, 1.0))
    x, y, z = point[..., 0], point[..., 1], point[..., 2]
    shade = np.where(material == HAIR, shade + 0.10 * np.sin(x * 95 + y * 40), shade)
    # Kaki di sisi jauh mundur ke belakang.
    if abs(yaw) < np.radians(60):
        shade = np.where((z < -0.03) & (y < 0.55), shade * 0.72, shade)

    is_head = cone(point, horse.poll, horse.nose, 0.1, 0.1) < 0.0
    if horse.has_saddle:
        blanket = (material == COAT) & (np.abs(x - 0.0) < 0.20) & (y > 0.70) & (z > -0.3)
        girth = (material == COAT) & (np.abs(x - 0.06) < 0.022) & (y < 0.72) & (y > 0.5)
        material = np.where(blanket | girth, LEATHER, material)
        shade = np.where(blanket & ((np.abs(x) > 0.175) | (y < 0.725)), shade + 0.28, shade)
        # Tali kekang.
        axis = horse.nose - horse.poll
        along = ((point - horse.poll) @ axis) / (axis @ axis)
        strap = is_head & (material == COAT) & (np.abs(along - 0.68) < 0.045)
        material = np.where(strap, LEATHER, material)

    level = np.clip(np.digitize(shade, [0.30, 0.47, 0.66, 0.84]), 0, 4)
    ramps = {**RAMPS[name], **COMMON}
    image = np.zeros((height, width, 3))
    for key, ramp in ramps.items():
        colors = np.stack([to_rgb(value) for value in ramp])
        image = np.where((material == key)[..., None], colors[level], image)

    # Moncong, kaus kaki, dan garis putih di dahi.
    is_coat = material == COAT
    muzzle = np.linalg.norm(point - horse.nose, axis=-1) < 0.068
    if name == "white":
        image = np.where((is_coat & muzzle)[..., None], image * 0.72, image)
    else:
        image = np.where((is_coat & muzzle)[..., None], image * 0.6, image)
    nostril = np.linalg.norm(point - horse.nose - [0.028, 0.005, 0.034], axis=-1) < 0.014
    nostril |= np.linalg.norm(point - horse.nose - [0.028, 0.005, -0.034], axis=-1) < 0.014
    image = np.where((is_coat & nostril)[..., None], to_rgb("#1a1010"), image)
    if SOCK[name] == "dark":
        fade = np.clip((0.40 - y) / 0.10, 0.0, 1.0)
        fade = np.round(fade * 3) / 3
        dark = np.stack([to_rgb(value) for value in RAMPS[name][HAIR]])[level] * 1.15
        image = np.where((is_coat & ~is_head)[..., None], image + (dark - image) * (fade * 0.8)[..., None], image)
    elif SOCK[name] == "light":
        light = np.stack([to_rgb(value) for value in RAMPS["white"][COAT]])[level]
        image = np.where((is_coat & (y < 0.2) & ~is_head)[..., None], light, image)

    # Garis antara bagian yang jauh kedalamannya berbeda (kaki depan badan, dagu depan leher).
    depth = np.where(hit, travel, 9.0)
    behind = np.zeros_like(hit)
    for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
        behind |= depth - np.roll(depth, (dy, dx), (0, 1)) > 0.07
    image = np.where((behind & hit)[..., None], image * 0.55, image)

    alpha = np.where(hit, 255, 0)
    edge = np.zeros_like(hit)
    for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
        edge |= np.roll(hit, (dy, dx), (0, 1))
    edge &= ~hit
    outline = {"brown": "#22110c", "graze": "#170d0b", "white": "#37343f"}[name]
    image = np.where(edge[..., None], to_rgb(outline), image)
    alpha = np.where(edge, 255, alpha)

    return np.dstack([np.clip(image, 0, 255), alpha]).astype(np.uint8)


def get_poses(has_saddle):
    """Isi kolom sheet."""
    poses = [
        Horse(has_saddle), Horse(has_saddle, head_down=0.5, tail=0.05),
        Horse(has_saddle, head_down=1.0), Horse(has_saddle, head_down=0.93, tail=0.14)]
    for i in range(WALK_FRAMES):
        step = i / WALK_FRAMES
        nod = 0.05 + 0.035 * np.sin(step * 4 * np.pi)
        poses.append(Horse(has_saddle, nod, step, 0.07 * np.sin(step * 2 * np.pi)))
    return poses


def build_sheet(pool, name, has_saddle):
    poses = get_poses(has_saddle)
    columns = len(poses)
    count = columns * len(DIRECTIONS)
    frames = list(pool.map(
        render, [name] * count, poses * len(DIRECTIONS),
        [DIRECTIONS[i // columns][0] for i in range(count)],
        [DIRECTIONS[i // columns][1] for i in range(count)]))
    sheet = np.zeros((FRAME[1] * len(DIRECTIONS), FRAME[0] * columns, 4), np.uint8)
    for row in range(len(DIRECTIONS)):
        line = frames[row * columns:(row + 1) * columns]
        # Pergeseran yang sama untuk seluruh arah itu, supaya badannya tidak melompat antar frame.
        bottom = max(np.flatnonzero(frame[..., 3].any(axis=1))[-1] + 1 for frame in line)
        top = min(np.flatnonzero(frame[..., 3].any(axis=1))[0] for frame in line)
        assert bottom - top <= FRAME[1], f"{name}: frame kurang tinggi ({bottom - top})"
        for column, frame in enumerate(line):
            assert not frame[:, [0, -1], 3].any(), f"{name}: frame kurang lebar"
            sheet[row * FRAME[1]:(row + 1) * FRAME[1],
                  column * FRAME[0]:(column + 1) * FRAME[0]] = frame[bottom - FRAME[1]:bottom]
    Image.fromarray(sheet, "RGBA").save(OUT / f"prop_horse_{name}.png")
    print(name, sheet.shape[1::-1], f"{columns} x {len(DIRECTIONS)} frame")


if __name__ == "__main__":
    with ProcessPoolExecutor() as executor:
        for horse_name in ("brown", "graze", "white"):
            build_sheet(executor, horse_name, horse_name == "white")
