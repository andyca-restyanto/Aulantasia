"""Membuat sheet kuda (`assets/sprites/prop_horse_{brown,graze,white,saddled,dawnspire,brineport}.png`), dimainkan
`scripts/world/RoamingHorse.gd`.

Bentuk dan warnanya mengikuti `assets/references/horse_reference.jpeg`. Semua kuda di game, termasuk
yang ditunggangi (`build_rider_sprites.py`), memakai kelas `Horse` di sini, jadi ubah bentuknya di
sini, bukan di PNG-nya. Cara merender dan susunan frame-nya ada di `animal_sprites.py`.
Jalankan: `python tools/build_horse_sprites.py` (`--only dawnspire brineport` untuk sebagian)
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np

import animal_sprites as base
from animal_sprites import COAT, EYE, HAIR, HOOF, LEATHER, blend, blob, chain, cone, mix, to_rgb

# Dirender langsung di ukuran jadinya (tinggi punuk 1,088 satuan dunia), supaya besar pikselnya sama
# dengan sprite karakter (128 piksel per satuan).
base.PIXELS = 128 * 1.088
base.FRAME = (288, 288)
base.ORIGIN_ROW = 300
base.CANVAS_HEIGHT = 384

HEAD_LENGTH = 0.43
# Batas terang tiap tingkat warna.
LEVELS = [0.26, 0.37, 0.47, 0.57, 0.67, 0.77, 0.87]
BAY_HAIR = ["#0d0b0a", "#15110f", "#1e1815", "#29211d", "#352b26", "#433731", "#54463f", "#67574f"]
BAY_LEG = ["#140f0d", "#1d1613", "#271e1a", "#322721", "#3e312a", "#4b3c33", "#5a493f", "#6b594d"]
GRAY_COAT = ["#4d4e57", "#6d6f77", "#8d8f95", "#a9abac", "#c1c2c0", "#d2d3cf", "#e1e2dc", "#f0f0ea"]
HOOVES = ["#1f1915", "#2e2620", "#3e342c", "#4e4339", "#5f5246", "#706253", "#847563", "#988874"]
GREEN = ["#122823", "#17352d", "#1f4439", "#285246", "#316152", "#3d7562", "#4c8c76", "#62a28b"]
base.COMMON[HOOF] = HOOVES
base.COMMON[LEATHER] = GREEN

base.RAMPS.update({
    "brown": {
        COAT: ["#2f170e", "#472314", "#62321d", "#7a4021", "#914f26", "#a65f2e", "#b97640", "#cd9159"],
        HAIR: BAY_HAIR},
    # Cokelat yang lebih tua, supaya kuda sekandang tidak kembar.
    "graze": {
        COAT: ["#210f0a", "#34180f", "#482316", "#5c2f1b", "#703b21", "#85492a", "#9a5d39", "#b0764f"],
        HAIR: BAY_HAIR},
    "white": {
        COAT: GRAY_COAT,
        HAIR: ["#494b50", "#62646a", "#7c7e82", "#96989a", "#afb1b0", "#c4c5c2", "#d7d8d3", "#e9e9e3"]},
    # Chapter 4, acuannya `assets/references/ch4/horse_ch4_*.jpeg`. Kuda perang Dawnspire: abu-abu
    # berbintik dengan kain pelana jingga yang menjuntai.
    "dawnspire": {
        COAT: GRAY_COAT,
        HAIR: ["#494b50", "#62646a", "#7c7e82", "#96989a", "#afb1b0", "#c4c5c2", "#d7d8d3", "#e9e9e3"],
        LEATHER: ["#3a1608", "#56210b", "#73300f", "#924014", "#b0521a", "#c86a26", "#d98a3c", "#e6a95a"]},
    # Kuda beban Brineport: kuning kecokelatan, surai dan kaki hitam, alas pelana biru.
    "brineport": {
        COAT: ["#3d2410", "#583518", "#744820", "#8e5b2a", "#a56e36", "#b98245", "#c99758", "#d8ad70"],
        HAIR: BAY_HAIR,
        LEATHER: ["#141c27", "#1d2836", "#273546", "#324357", "#3e5268", "#4c6279", "#5d748b", "#71879d"]},
})
base.OUTLINE.update({
    "brown": "#1a0d08", "graze": "#130906", "white": "#33343b", "dawnspire": "#2c2d33",
    "brineport": "#1c1008"})
# Warna kaki bawah; yang tidak ada di sini kakinya sewarna badan.
LEGS = {"brown": BAY_LEG, "graze": BAY_LEG, "brineport": BAY_LEG}
MUZZLE = {
    "brown": ["#1a1310", "#261d18", "#352a23", "#453830", "#56483d", "#68594c", "#7b6b5c", "#8f7f6e"],
    "white": ["#26262a", "#38383c", "#4c4c50", "#616164", "#777777", "#8d8c8a", "#a5a19d", "#bdb5ae"],
}
MUZZLE["graze"] = MUZZLE["brown"]
MUZZLE["dawnspire"] = MUZZLE["white"]
STAR = {"brown": "#d8c3ad", "graze": "#cbb49e"}
DAPPLED = {"white", "dawnspire"}
# Kain pelana yang menjuntai sampai perut.
CAPARISON = {"dawnspire"}
# Terang dasarnya; sengaja agak gelap karena matahari di peta mencerahkannya lagi.
EXPOSURE = {"brown": 0.31, "graze": 0.35, "white": 0.27, "dawnspire": 0.27, "brineport": 0.33}


def shades(ramp, level):
    """`level` 0-7; gradasi yang lebih pendek dibagi rata."""
    return np.stack([to_rgb(value) for value in ramp])[level * len(ramp) // 8]


class Horse(base.Animal):
    """`stream` = seberapa jauh ekornya terbawa ke belakang."""

    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        super().__init__(has_saddle, head_down, step, tail)
        self.stream = 0.0 if step is None else 0.45
        g = head_down
        self.crest = mix(
            [(0.575, 1.345), (0.50, 1.285), (0.40, 1.185), (0.30, 1.075), (0.20, 0.975)],
            [(0.775, 0.535), (0.71, 0.63), (0.61, 0.735), (0.46, 0.865), (0.25, 0.965)], g)
        self.neck = [
            (mix((0.31, 0.80, 0), (0.33, 0.76, 0), g), 0.205 - 0.02 * g),
            (mix((0.46, 1.04, 0), (0.56, 0.62, 0), g), 0.142),
            (mix((0.585, 1.225, 0), (0.725, 0.44, 0), g), 0.104)]
        self.poll = mix((0.615, 1.275, 0.0), (0.755, 0.435, 0.0), g)
        self.nose = mix((0.885, 0.94, 0.0), (0.845, 0.055, 0.0), g)
        # Sumbu kepala: sepanjang hidung, dan tegak lurus ke arah dahi.
        self.along = (self.nose - self.poll) / np.linalg.norm(self.nose - self.poll)
        self.up = np.array([-self.along[1], self.along[0], 0.0])
        self.ear_direction = mix((0.02, 0.135, 0.0), (0.085, 0.105, 0.0), g)

    def head_point(self, along, up, side=0.0):
        """Titik di kepala: `along` 0 = ubun-ubun, 1 = ujung hidung; `up` ke arah dahi."""
        return self.poll + self.along * (along * HEAD_LENGTH) + self.up * up + [0.0, 0.0, side]

    def to_head(self, point):
        offset = point - self.poll
        return (offset @ self.along) / HEAD_LENGTH, offset @ self.up

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.115 * lift
        side = np.sign(z)
        if is_fore:
            return [
                ((0.335, 0.66, z), 0.092),
                ((0.345 + shift * 0.6 + 0.085 * lift, 0.385 + 0.045 * lift, z), 0.050),
                ((0.345 + shift * 0.68 + 0.07 * lift, 0.335 + 0.05 * lift, z), 0.036),
                ((0.34 + shift - 0.05 * lift, 0.145 + y, z + side * 0.004), 0.031),
                ((0.342 + shift - 0.055 * lift, 0.115 + y, z + side * 0.004), 0.040),
                ((0.372 + shift - 0.07 * lift, 0.058 + y, z + side * 0.006), 0.034)]
        return [
            ((-0.37, 0.72, z), 0.150),
            ((-0.315 + shift * 0.4 + 0.03 * lift, 0.555, z), 0.096),
            ((-0.465 + shift * 0.85, 0.395 + 0.05 * lift, z), 0.052),
            ((-0.462 + shift * 0.92, 0.335 + 0.06 * lift, z), 0.037),
            ((-0.45 + shift - 0.02 * lift, 0.145 + y, z), 0.032),
            ((-0.445 + shift - 0.025 * lift, 0.115 + y, z), 0.041),
            ((-0.413 + shift - 0.035 * lift, 0.058 + y, z), 0.035)]

    def coat(self, p):
        # Rongga dada, perut yang naik ke pinggang, lalu pinggul yang membulat.
        d = blob(p, (0.12, 0.735, 0), (0.33, 0.225, 0.190))
        d = blend(d, blob(p, (-0.14, 0.765, 0), (0.32, 0.190, 0.178)), 0.08)
        d = blend(d, cone(p, (0.22, 0.925, 0), (0.02, 0.89, 0), 0.055, 0.05), 0.08)
        for side in (-1.0, 1.0):
            d = blend(d, blob(p, (-0.36, 0.825, side * 0.062), (0.205, 0.165, 0.125)), 0.05)
            # Bahu miring dan otot dada depan.
            d = blend(d, cone(
                p, (0.235, 0.90, side * 0.085), (0.375, 0.665, side * 0.105), 0.075, 0.088), 0.035)
            d = blend(d, blob(p, (0.43, 0.665, side * 0.058), (0.085, 0.105, 0.068)), 0.03)
        d = blend(d, chain(p, self.neck, 0.66, 0.06), 0.06)
        d = blend(d, self.head(p), 0.028)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg), 1.0, 0.016), 0.035)
        return d

    def head(self, p):
        at = self.head_point
        d = cone(p, at(0.06, 0.0), at(0.56, 0.004), 0.084, 0.064, 0.76)
        d = blend(d, cone(p, at(0.45, 0.004), at(0.93, -0.004), 0.064, 0.050, 0.86), 0.03)
        d = blend(d, cone(p, at(0.40, -0.045), at(0.86, -0.034), 0.040, 0.030), 0.03)
        # Pipi besar yang membulat, moncong, dan dagu.
        d = blend(d, blob(p, at(0.235, -0.052), (0.104, 0.104, 0.064)), 0.014)
        d = blend(d, blob(p, at(0.945, -0.004), (0.060, 0.060, 0.056)), 0.03)
        d = blend(d, blob(p, at(0.90, -0.050), (0.036, 0.030, 0.034)), 0.016)
        for side in (-1.0, 1.0):
            # Tulang alis, tulang pipi, dan bibir lubang hidung.
            d = blend(d, blob(p, at(0.30, 0.042, side * 0.040), (0.034, 0.018, 0.018)), 0.02)
            d = blend(d, cone(
                p, at(0.40, -0.002, side * 0.052), at(0.64, -0.006, side * 0.044), 0.016, 0.008), 0.014)
            d = blend(d, blob(p, at(0.955, 0.020, side * 0.040), (0.024, 0.022, 0.018)), 0.012)
        return np.minimum(d, self.ears(p))

    def ears(self, p):
        d = np.full(p.shape[:-1], 9.0)
        for side in (-1.0, 1.0):
            root = self.head_point(-0.02, 0.058, side * 0.046)
            direction = self.ear_direction + np.array([0.0, 0.0, side * 0.024])
            middle = root + direction * 0.42
            d = np.minimum(d, blend(
                cone(p, root, middle, 0.024, 0.033), cone(p, middle, root + direction, 0.033, 0.003), 0.01))
        return d

    def hoof(self, p):
        d = np.full(p.shape[:-1], 9.0)
        for leg in self.legs:
            x, y, z = self.leg_points(*leg)[-1][0]
            y -= 0.058
            part = cone(p, (x + 0.008, y + 0.058, z), (x + 0.024, y, z), 0.039, 0.056)
            d = np.minimum(d, np.maximum(part, y - p[..., 1]))
        return d

    def hair(self, p):
        g, s, back = self.head_down, self.tail, self.stream
        # Ekor: pangkal tinggi, lalu tebal dan terurai jadi beberapa ujung runcing.
        dock = [((-0.525, 0.885, 0), 0.030), ((-0.605 - 0.03 * back, 0.885 + 0.04 * back, 0), 0.040)]
        d = chain(p, dock + [
            ((-0.685 - 0.07 * back, 0.82 + 0.03 * back, 0.01 + s * 0.3), 0.054),
            ((-0.700 - 0.15 * back, 0.62 + 0.05 * back, 0.02 + s * 0.8), 0.056),
            ((-0.690 - 0.24 * back, 0.43 + 0.08 * back, 0.02 + s * 1.2), 0.040),
            ((-0.665 - 0.33 * back, 0.25 + 0.12 * back, 0.02 + s * 1.5), 0.005)], 1.0, 0.03)
        for x, y, z, start in (
                (-0.745, 0.33, 0.045, 0.62), (-0.625, 0.36, 0.05, 0.60), (-0.71, 0.40, -0.03, 0.66),
                (-0.755, 0.47, 0.02, 0.74), (-0.63, 0.48, 0.055, 0.72)):
            lag = 0.92 - y
            root = (-0.695 - 0.15 * back, start + 0.05 * back, 0.02 + s * 0.8)
            tip = (x - back * 0.55 * lag, y + 0.14 * back, z + s * 1.2)
            d = blend(d, cone(p, root, tip, 0.040, 0.003), 0.008)
        # Surai: helai runcing yang panjangnya tidak rata, jatuh ke sisi yang terlihat.
        line = self.crest
        lengths = (0.14, 0.20, 0.16, 0.23, 0.18, 0.25, 0.19, 0.26, 0.20, 0.25, 0.19, 0.23, 0.16, 0.19, 0.12)
        d = np.minimum(d, chain(p, [((*at, 0.004), 0.028) for at in line], 1.0, 0.02))
        for i, fall in enumerate(lengths):
            t = i / (len(lengths) - 1) * (len(line) - 1)
            j = min(int(t), len(line) - 2)
            x, y = line[j] + (line[j + 1] - line[j]) * (t - j)
            middle = (x + 0.012, y - fall * 0.5, 0.092 + 0.01 * (i % 2) + 0.012 * g)
            tip = (x - 0.012 + 0.03 * g, y - fall - 0.02, 0.112 + (0.02 + 0.03 * g) * min(1.0, i / 9))
            d = blend(d, cone(p, (x, y, 0.005), middle, 0.030, 0.027), 0.008)
            d = blend(d, cone(p, middle, tip, 0.026, 0.002), 0.006)
        # Jambul di antara telinga, menutupi dahi.
        root = self.head_point(-0.06, 0.080)
        for along, up, side in (
                (0.20, 0.083, 0.0), (0.27, 0.070, 0.022), (0.17, 0.072, 0.046), (0.22, 0.072, -0.026),
                (0.13, 0.066, -0.050)):
            middle = self.head_point(along * 0.45, 0.094, side * 0.75)
            d = blend(d, cone(p, root, middle, 0.028, 0.022), 0.010)
            d = blend(d, cone(p, middle, self.head_point(along, up, side), 0.021, 0.002), 0.006)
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
        # Matanya dilukis di `color()`: bola mata yang menonjol membuatnya tampak melotot.
        return np.full(p.shape[:-1], 9.0)

    def color(self, pixels):
        name, material, point = pixels.name, pixels.material, pixels.point
        x, y, z = point[..., 0], point[..., 1], point[..., 2]
        along, up = self.to_head(point)
        is_coat = material == COAT
        is_head = is_coat & (cone(point, self.poll, self.nose, 0.125, 0.10) < 0.0)
        is_leg = is_coat & (y < 0.56) & ~is_head
        shade = (pixels.shade - 0.5) * 1.22 + EXPOSURE[name]
        # Kulit leher di bawah surai ikut diwarnai, supaya helainya tidak tampak berlubang.
        material = np.where(is_coat & ~is_head & self.is_under_mane(point), HAIR, material)
        is_coat = material == COAT

        # Alur otot mengikuti arah bahu dan leher.
        grain = np.sin((x * 0.80 + y * 0.45) * 58.0 + np.sin(y * 21.0) * 1.4)
        shade = np.where(is_coat & ~is_leg & ~is_head, shade + 0.030 * grain, shade)
        shade = np.where(is_head, shade + 0.022 * np.sin(up * 150.0 + along * 5.0), shade)
        strands = np.sin(x * 150 + y * 34) + 0.6 * np.sin(x * 83 - y * 20)
        is_tail = (material == HAIR) & (x < -0.5)
        strands = np.where(is_tail, np.sin(x * 120 + z * 130 + y * 14), strands)
        shade = np.where(material == HAIR, shade + 0.11 * strands - 0.03, shade)
        shade = np.where(is_coat & ~is_head, shade + self.get_muscles(x, y, np.abs(z)), shade)
        # Kaki di sisi jauh mundur ke belakang.
        if abs(pixels.yaw) < np.radians(60):
            shade = np.where((z < -0.03) & (y < 0.60) & ~is_head, shade * 0.74, shade)
        if name in DAPPLED:
            shade += self.get_dapples(x, y, z) * (is_coat & ~is_head)
        if self.has_saddle:
            blanket = is_coat & (np.abs(x) < 0.20) & (y > 0.70) & ~is_head
            if name in CAPARISON:
                blanket |= is_coat & (np.abs(x - 0.01) < 0.25) & (y > 0.62) & ~is_head
            girth = is_coat & (np.abs(x - 0.06) < 0.022) & (y < 0.72) & (y > 0.5)
            strap = is_head & (np.abs(along - 0.70) < 0.035)
            strap |= is_head & (np.abs(along - 0.10 - up * 1.2) < 0.030) & (up < 0.05)
            material = np.where(blanket | girth | strap, LEATHER, material)
            shade = np.where(blanket & ((np.abs(x) > 0.175) | (y < 0.725)), shade + 0.24, shade)
            is_coat = material == COAT

        level = np.clip(np.digitize(shade, LEVELS), 0, 7)
        image = np.zeros((*shade.shape, 3))
        for key, ramp in {**base.COMMON, **base.RAMPS[name]}.items():
            image = np.where((material == key)[..., None], shades(ramp, level), image)

        if name in LEGS:
            # Stoking gelap dari atas lutut, memudar bertahap ke warna badan.
            fade = np.round(np.clip((0.50 - y) / 0.11, 0.0, 1.0) * 4) / 4
            image = np.where(
                (is_leg & is_coat)[..., None],
                image + (shades(LEGS[name], level) - image) * fade[..., None], image)
        self.paint_face(image, pixels, level, is_head & is_coat, along, up)
        return image

    def is_under_mane(self, point):
        result = np.zeros(point.shape[:-1], bool)
        for (x0, y0), (x1, y1) in zip(self.crest, self.crest[1:]):
            edge = np.array([x1 - x0, y1 - y0])
            t = ((point[..., 0] - x0) * edge[0] + (point[..., 1] - y0) * edge[1]) / (edge @ edge)
            below = np.hypot(point[..., 0] - x0 - t * edge[0], point[..., 1] - y0 - t * edge[1])
            result |= (t > -0.1) & (t < 1.1) & (below < 0.085 + 0.02 * np.sin(point[..., 0] * 110))
        return result & (point[..., 2] > -0.02)

    def paint_face(self, image, pixels, level, is_head, along, up):
        name, point = pixels.name, pixels.point
        side = np.abs(point[..., 2])
        length = (along - 0.325) * HEAD_LENGTH
        # Moncong kelabu.
        fade = np.round(np.clip((along - 0.76 - up * 0.6) / 0.13, 0.0, 1.0) * 3) / 3
        muzzle = shades(MUZZLE.get(name, MUZZLE["brown"]), level)
        image[is_head] += ((muzzle - image) * fade[..., None])[is_head]
        if name in STAR:
            star = is_head & (np.abs(along - 0.31) < 0.055 - side * 2.4) & (up > 0.035)
            image[star] = to_rgb(STAR[name])
        # Bagian dalam telinga.
        root = self.head_point(-0.02, 0.058, 0.0)
        axis = self.ear_direction / np.linalg.norm(self.ear_direction)
        height = (point - root) @ axis
        is_ear = (height > 0.030) & (height < 0.108) & (pixels.material == COAT) & (
            self.ears(point) < 0.012)
        is_inner = is_ear & (pixels.normal @ self.ear_front() + pixels.normal[..., 2] * np.sign(point[..., 2]) * 0.5 > 0.72)
        image[is_inner] *= 0.45
        # Lekuk di belakang dan di bawah pipi.
        jaw_x, jaw_y = (along - 0.235) * HEAD_LENGTH, up + 0.052
        jaw = np.abs(np.hypot(jaw_x, jaw_y) - 0.100) < 0.006
        image[(pixels.material == COAT) & jaw & (jaw_x < 0.075) & (jaw_y < 0.045) & (side > 0.02)] *= 0.62
        # Mulut dan lubang hidung.
        mouth = is_head & (np.abs(up + 0.034 - (along - 0.9) * 0.05) < 0.0045) & (
            along > 0.80) & (along < 1.04)
        image[mouth] *= 0.45
        nostril = ((along - 0.965) * HEAD_LENGTH / 0.015) ** 2 + ((up - 0.016) / 0.012) ** 2 < 1.0
        image[is_head & nostril & (side > 0.022)] = to_rgb("#0f0b0a")
        # Mata kecil berbentuk almond di bawah tulang alis: kelopak, bola mata, lalu kilau.
        is_side = is_head & (side > 0.030)
        lid = (length / 0.027) ** 2 + ((up - 0.020) / 0.020) ** 2 < 1.0
        image[is_side & lid] *= 0.60
        ball = (length / 0.021) ** 2 + ((up - 0.017) / 0.0140) ** 2 < 1.0
        image[is_side & ball] = to_rgb("#0d0a09")
        glint = (np.abs(length + 0.003) < 0.0042) & (np.abs(up - 0.022) < 0.0042)
        image[is_side & glint] = to_rgb("#c9cdd2")

    def ear_front(self):
        front = np.array([self.ear_direction[1], -self.ear_direction[0], 0.0])
        return front / np.linalg.norm(front)

    @staticmethod
    def get_muscles(x, y, side):
        """Lekuk gelap dan kilau di bahu, siku, dan paha, seperti pada gambar acuannya."""
        result = np.zeros_like(x)
        for (x0, y0), (x1, y1), bend, width, strength in (
                ((0.17, 0.93), (0.245, 0.60), -0.03, 0.011, -0.16),
                ((0.21, 0.88), (0.30, 0.66), -0.02, 0.020, 0.12),
                ((-0.19, 0.86), (-0.205, 0.64), 0.035, 0.012, -0.16),
                ((-0.25, 0.89), (-0.27, 0.70), 0.03, 0.022, 0.12),
                ((0.40, 1.00), (0.36, 0.78), 0.02, 0.012, -0.12)):
            t = np.clip((y - y0) / (y1 - y0), 0.0, 1.0)
            line = x0 + (x1 - x0) * t + bend * np.sin(np.pi * t)
            is_near = (np.abs(x - line) < width * np.sqrt(np.abs(np.sin(np.pi * t)))) & (side > 0.05)
            result = np.where(is_near, strength, result)
        return result

    @staticmethod
    def get_dapples(x, y, z):
        """Bercak terang tak beraturan di perut samping dan pinggul."""
        u, v = (x + np.abs(z) * 0.9) / 0.047, y / 0.047
        result = np.zeros_like(x)
        for du in (-1, 0, 1):
            for dv in (-1, 0, 1):
                cell_u, cell_v = np.floor(u) + du, np.floor(v) + dv
                noise = np.sin(cell_u * 127.1 + cell_v * 311.7) * 43758.5
                other = np.sin(cell_u * 269.5 + cell_v * 183.3) * 24634.6
                noise, other = noise - np.floor(noise), other - np.floor(other)
                near = np.hypot(u - cell_u - 0.2 - 0.6 * noise, v - cell_v - 0.2 - 0.6 * other)
                result = np.maximum(result, near < 0.28 + 0.16 * noise)
        area = (x < 0.16) & (y > 0.62) & (y < 0.96)
        return np.where(area, result * 0.22 - 0.12, 0.0)


# Nama sheet, warna, dan berpelana atau tidak.
SHEETS = [
    ("brown", "brown", False), ("graze", "graze", False), ("white", "white", True),
    # Kuda penunggang Vaelen setelah penunggangnya turun.
    ("saddled", "brown", True),
    # Chapter 4.
    ("dawnspire", "dawnspire", True), ("brineport", "brineport", True),
]

if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", nargs="*", help="nama sheet (mis. dawnspire), supaya sheet lain tidak ditulis ulang")
    chosen = parser.parse_args().only
    with ProcessPoolExecutor() as executor:
        for sheet, horse_name, has_saddle in SHEETS:
            if chosen and sheet not in chosen:
                continue
            base.build_sheet(
                executor, horse_name, base.get_poses(Horse, has_saddle), f"prop_horse_{sheet}.png")
