"""Membuat sheet unta Dustmarch (`assets/sprites/prop_camel.png`), dimainkan `scripts/world/RoamingHorse.gd`.

Cara merendernya dan susunan frame-nya sama dengan sheet kuda (`animal_sprites.py`); hanya bentuk badan,
warna, dan pelananya yang berbeda. Ubah bentuk unta di sini, bukan di PNG-nya.
Jalankan: `python tools/build_camel_sprites.py`
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np

import animal_sprites as base
from animal_sprites import COAT, HAIR, blend, blob, chain, cone, mix, to_rgb

NAME = "camel"
base.PIXELS = 128 * 1.06
base.FRAME = (288, 288)
base.ORIGIN_ROW = 280
base.CANVAS_HEIGHT = 356
base.STRIDE = 0.16
base.RAMPS[NAME] = {
    COAT: ["#6e4a2c", "#96683c", "#bd8b54", "#d9ad74", "#efcf9c"],
    HAIR: ["#4a2f1e", "#674228", "#855a38", "#a2744a", "#bd9060"],
}
base.OUTLINE[NAME] = "#3a2517"
# Kain pelana merah bata bergaris kunyit.
CLOTH = ["#6a2018", "#8c2e20", "#b0402a", "#cc5a38", "#e07a4e"]
STRIPE = ["#96681c", "#b8862c", "#d8a63c", "#ecc25c", "#f8da88"]


class Camel(base.Animal):
    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        super().__init__(has_saddle, head_down, step, tail)
        g = head_down
        # Leher melengkung ke bawah dulu, baru naik.
        self.neck = [
            (mix((0.36, 0.92, 0), (0.36, 0.88, 0), g), 0.135),
            (mix((0.56, 0.84, 0), (0.56, 0.62, 0), g), 0.092),
            (mix((0.70, 1.02, 0), (0.70, 0.40, 0), g), 0.075),
            (mix((0.72, 1.30, 0), (0.78, 0.24, 0), g), 0.066)]
        self.poll = mix((0.72, 1.38, 0.0), (0.80, 0.22, 0.0), g)
        self.nose = mix((0.93, 1.30, 0.0), (0.90, 0.06, 0.0), g)
        self.jaw = mix((0.78, 1.33, 0), (0.81, 0.18, 0), g)
        self.brow = mix((0.02, 0.07, 0.0), (0.08, 0.02, 0.0), g)
        self.ear_direction = mix((-0.07, 0.05, 0.0), (0.02, 0.08, 0.0), g)

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.10 * lift
        if is_fore:
            return [
                ((0.30, 0.80, z), 0.095), ((0.30 + shift * 0.6 + 0.07 * lift, 0.44 + 0.04 * lift, z), 0.052),
                ((0.30 + shift - 0.03 * lift, 0.14 + y, z), 0.034), ((0.32 + shift - 0.04 * lift, 0.05 + y, z), 0.050)]
        return [
            ((-0.34, 0.84, z), 0.130), ((-0.31 + shift * 0.4 + 0.03 * lift, 0.60, z), 0.080),
            ((-0.40 + shift * 0.9, 0.41 + 0.05 * lift, z), 0.048), ((-0.38 + shift - 0.02 * lift, 0.14 + y, z), 0.034),
            ((-0.36 + shift - 0.03 * lift, 0.05 + y, z), 0.050)]

    def coat(self, p):
        d = blob(p, (0.0, 0.90, 0), (0.44, 0.205, 0.185))
        d = blend(d, blob(p, (0.28, 0.90, 0), (0.17, 0.205, 0.155)), 0.09)
        d = blend(d, blob(p, (-0.34, 0.92, 0), (0.17, 0.180, 0.155)), 0.09)
        # Punuk tunggal.
        d = blend(d, blob(p, (-0.03, 1.13, 0), (0.20, 0.215, 0.105)), 0.09)
        d = blend(d, chain(p, self.neck, 0.80, 0.06), 0.07)
        head = cone(p, self.poll, self.nose, 0.080, 0.050, 0.85)
        head = blend(head, blob(p, self.nose, (0.062, 0.056, 0.050)), 0.03)
        head = blend(head, blob(p, self.jaw, (0.075, 0.060, 0.050)), 0.04)
        d = blend(d, head, 0.04)
        for side in (-1.0, 1.0):
            root = self.poll + np.array([-0.03, 0.055, side * 0.050])
            d = blend(d, cone(p, root, root + self.ear_direction + [0, 0, side * 0.03], 0.026, 0.008), 0.02)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg)), 0.05)
        return d

    def hair(self, p):
        """Ekor tipis berjumbai, rambut di ujung punuk, dan jambul."""
        s = self.tail
        d = chain(p, [((-0.50, 0.98, 0), 0.026), ((-0.57, 0.84, s * 0.4), 0.020), ((-0.58, 0.66, s * 0.9), 0.036),
                      ((-0.57, 0.56, s * 1.1), 0.010)], 1.0, 0.03)
        d = np.minimum(d, blob(p, (-0.03, 1.325, 0), (0.085, 0.045, 0.055)))
        return np.minimum(d, blob(p, self.poll + np.array([-0.02, 0.075, 0.0]), (0.045, 0.032, 0.035)))

    def eye(self, p):
        along = self.poll + (self.nose - self.poll) * 0.30 + self.brow * 0.40
        return np.minimum(blob(p, along + [0, 0, 0.060], (0.022, 0.018, 0.018)),
                          blob(p, along + [0, 0, -0.060], (0.022, 0.018, 0.018)))

    def paint(self, image, point, is_coat, level):
        """Kain pelana di punggung, menggantung di kedua sisi."""
        x, y = point[..., 0], point[..., 1]
        cloth = is_coat & (np.abs(x + 0.02) < 0.27) & (y > 0.80) & (y < 1.18)
        stripe = cloth & ((np.abs(np.abs(x + 0.02) - 0.235) < 0.018) | (y < 0.835) | (np.abs(y - 0.93) < 0.014))
        image = np.where(cloth[..., None], np.stack([to_rgb(value) for value in CLOTH])[level], image)
        return np.where(stripe[..., None], np.stack([to_rgb(value) for value in STRIPE])[level], image)


if __name__ == "__main__":
    with ProcessPoolExecutor(max_workers=6) as executor:
        base.build_sheet(executor, NAME, base.get_poses(Camel), "prop_camel.png")
