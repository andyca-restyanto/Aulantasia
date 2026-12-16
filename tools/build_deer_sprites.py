"""Membuat sheet rusa kabut (`assets/sprites/prop_deer_mist.png`), dimainkan
`scripts/world/MistDeer.gd`.

Cara merendernya dan susunan frame-nya sama dengan sheet kuda (`animal_sprites.py`); hanya bentuk badan,
warna, dan ukurannya yang berbeda. Ubah bentuk rusa di sini, bukan di PNG-nya.
Jalankan: `python tools/build_deer_sprites.py`
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np

import animal_sprites as base
from animal_sprites import COAT, HAIR, blend, blob, chain, cone, mix, to_rgb

NAME = "deer"
# Dirender langsung di ukuran jadinya (tinggi punuk 0,64 satuan dunia), supaya besar pikselnya sama
# dengan sprite karakter (128 piksel per satuan).
base.PIXELS = 128 * 0.64
base.FRAME = (160, 160)
base.ORIGIN_ROW = 166
base.CANVAS_HEIGHT = 220
base.STRIDE = 0.17
base.RAMPS[NAME] = {
    COAT: ["#46566a", "#647a8e", "#8aa0b0", "#b2c4cd", "#d8e4e6"],
    # Tanduk.
    HAIR: ["#5d4c3d", "#80694f", "#a48a66", "#c8ae84", "#e6d3a8"],
}
base.OUTLINE[NAME] = "#232c3a"
CREAM = ["#8b96a0", "#b4bdc2", "#d8dddc", "#eef0ea", "#fbfaf2"]
# Bintik di punggung dan pinggul (x, y); jari-jarinya sekitar satu piksel.
SPOTS = [
    (-0.36, 0.91), (-0.25, 0.88), (-0.31, 0.80), (-0.15, 0.91), (-0.18, 0.81), (-0.04, 0.88),
    (-0.07, 0.79), (0.07, 0.91), (0.05, 0.81), (0.17, 0.87), (0.20, 0.78)]


class Deer(base.Animal):
    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        super().__init__(has_saddle, head_down, step, tail)
        g = head_down
        self.neck = [
            (mix((0.27, 0.84, 0), (0.29, 0.80, 0), g), 0.125 - 0.01 * g),
            (mix((0.40, 1.07, 0), (0.52, 0.60, 0), g), 0.080),
            (mix((0.48, 1.29, 0), (0.68, 0.36, 0), g), 0.062)]
        self.poll = mix((0.50, 1.33, 0.0), (0.71, 0.33, 0.0), g)
        self.nose = mix((0.74, 1.21, 0.0), (0.80, 0.07, 0.0), g)
        self.jaw = mix((0.54, 1.28, 0), (0.71, 0.27, 0), g)
        self.brow = mix((0.04, 0.07, 0.0), (0.08, 0.02, 0.0), g)
        # Arah tanduk dan telinga ikut menunduk bersama kepala.
        self.up = mix((-0.10, 1.0, 0.0), (0.75, 0.66, 0.0), g)
        self.back = mix((-1.0, -0.10, 0.0), (-0.66, 0.75, 0.0), g)
        self.legs = [(np.sign(z) * 0.07, fore, shift, lift) for z, fore, shift, lift in self.legs]

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.10 * lift
        if is_fore:
            return [
                ((0.25, 0.70, z), 0.070),
                ((0.25 + shift * 0.6 + 0.07 * lift, 0.39 + 0.04 * lift, z), 0.034),
                ((0.25 + shift - 0.03 * lift, 0.13 + y, z), 0.023),
                ((0.27 + shift - 0.04 * lift, 0.05 + y, z), 0.027)]
        return [
            ((-0.31, 0.77, z), 0.115), ((-0.26 + shift * 0.4 + 0.03 * lift, 0.56, z), 0.064),
            ((-0.40 + shift * 0.9, 0.39 + 0.05 * lift, z), 0.033),
            ((-0.37 + shift - 0.02 * lift, 0.13 + y, z), 0.024),
            ((-0.35 + shift - 0.03 * lift, 0.05 + y, z), 0.027)]

    def coat(self, p):
        d = blob(p, (-0.02, 0.81, 0), (0.36, 0.145, 0.125))
        d = blend(d, blob(p, (0.22, 0.81, 0), (0.15, 0.170, 0.115)), 0.08)
        d = blend(d, blob(p, (-0.30, 0.83, 0), (0.155, 0.155, 0.130)), 0.08)
        d = blend(d, chain(p, self.neck, 0.78, 0.05), 0.07)
        head = cone(p, self.poll, self.nose, 0.074, 0.037, 0.85)
        head = blend(head, blob(p, self.nose, (0.042, 0.038, 0.038)), 0.02)
        d = blend(d, head, 0.04)
        for side in (-1.0, 1.0):
            root = self.poll + self.back * 0.03 + self.up * 0.04 + [0, 0, side * 0.045]
            tip = root + self.back * 0.07 + self.up * 0.09 + [0, 0, side * 0.12]
            middle = (root + tip) * 0.5
            d = blend(d, cone(p, root, middle, 0.020, 0.036), 0.02)
            d = blend(d, cone(p, middle, tip, 0.036, 0.008), 0.01)
        # Ekor pendek yang terangkat sedikit.
        d = blend(d, cone(p, (-0.43, 0.90, 0), (-0.53, 0.82, self.tail * 0.5), 0.040, 0.022), 0.02)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg)), 0.05)
        return d

    def hair(self, p):
        """Tanduk muda bercabang satu."""
        d = np.full(p.shape[:-1], 9.0)
        for side in (-1.0, 1.0):
            root = self.poll + self.up * 0.06 + [0, 0, side * 0.030]
            fork = root + self.up * 0.13 + self.back * 0.05 + [0, 0, side * 0.055]
            tip = fork + self.up * 0.15 + self.back * 0.01 + [0, 0, side * 0.035]
            tine = fork + self.up * 0.09 - self.back * 0.09 + [0, 0, side * 0.02]
            d = np.minimum(d, cone(p, root, fork, 0.021, 0.018))
            d = np.minimum(d, cone(p, fork, tip, 0.018, 0.010))
            d = np.minimum(d, cone(p, fork, tine, 0.016, 0.009))
        return d

    def eye(self, p):
        along = self.poll + (self.nose - self.poll) * 0.30 + self.brow * 0.22
        return np.minimum(
            blob(p, along + [0, 0, 0.052], (0.021, 0.021, 0.018)),
            blob(p, along + [0, 0, -0.052], (0.021, 0.021, 0.018)))

    def paint(self, image, point, is_coat, level):
        x, y, z = point[..., 0], point[..., 1], point[..., 2]
        cream = np.stack([to_rgb(value) for value in CREAM])[level]
        is_body = (np.abs(x) < 0.60) & (y > 0.55)
        belly = (y < 0.735) & (x > -0.20) & (x < 0.17) & (y > 0.6)
        # Dada depan, pantat, dan ekor.
        chest = (x > 0.27) & (x < 0.50) & (y > 0.72) & (y < 1.0) & (np.abs(z) < 0.05) & (
            self.head_down < 0.3)
        rump = (x < -0.43) & (y > 0.68)
        spots = np.zeros_like(is_coat)
        for spot_x, spot_y in SPOTS:
            spots |= (x - spot_x) ** 2 + (y - spot_y) ** 2 < 0.017 ** 2
        return np.where(
            (is_coat & is_body & (belly | chest | rump | spots))[..., None], cream, image)


if __name__ == "__main__":
    with ProcessPoolExecutor() as executor:
        base.build_sheet(executor, NAME, base.get_poses(Deer), "prop_deer_mist.png")
