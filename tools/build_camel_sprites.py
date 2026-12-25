"""Membuat sheet unta Dustmarch (`assets/sprites/prop_camel.png`), dimainkan `scripts/world/RoamingHorse.gd`.

Bentuknya unta Arab berpunuk satu: punuk lebar yang menyatu dengan punggung, leher tebal melengkung
seperti huruf U, moncong panjang berbibir tebal, perut mengecil ke belakang, dan kaki panjang berlutut
besar dengan telapak lebar. Punuknya sengaja tidak ditutup kain supaya siluetnya langsung terbaca.

Cara merendernya dan susunan frame-nya sama dengan sheet kuda (`animal_sprites.py`). Ubah bentuk unta
di sini, bukan di PNG-nya. Jalankan: `python tools/build_camel_sprites.py`
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np

import animal_sprites as base
from animal_sprites import COAT, HAIR, HOOF, LEATHER, blend, blob, chain, cone, mix, to_rgb

NAME = "camel"
base.PIXELS = 128 * 1.06
base.FRAME = (288, 288)
base.ORIGIN_ROW = 280
base.CANVAS_HEIGHT = 356
base.STRIDE = 0.17
WOOL = ["#4a2d18", "#6b4424", "#8a5a30", "#a87342", "#c08c56"]
base.RAMPS[NAME] = {
    COAT: ["#5f3c20", "#865831", "#ab7843", "#c6955a", "#dbb37c"],
    HAIR: WOOL,
    # Telapak lebar berwarna kulit, bukan kuku hitam.
    HOOF: ["#4a3220", "#63452c", "#7d5a3a", "#94704c", "#a8845e"],
    # Tali kekang merah bata.
    LEATHER: ["#5c1a14", "#7c261c", "#a03826", "#bd4e34", "#d86a48"],
}
base.OUTLINE[NAME] = "#3a2517"


class Camel(base.Animal):
    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        super().__init__(has_saddle, head_down, step, tail)
        g = head_down
        # Leher turun dulu dari dada, melengkung, lalu naik tegak.
        self.neck = [
            (mix((0.30, 0.98, 0), (0.30, 0.94, 0), g), 0.165),
            (mix((0.50, 0.89, 0), (0.50, 0.76, 0), g), 0.122),
            (mix((0.66, 0.96, 0), (0.64, 0.56, 0), g), 0.100),
            (mix((0.73, 1.14, 0), (0.71, 0.38, 0), g), 0.084),
            (mix((0.735, 1.36, 0), (0.76, 0.24, 0), g), 0.072)]
        self.poll = mix((0.735, 1.44, 0.0), (0.77, 0.19, 0.0), g)
        self.nose = mix((0.975, 1.355, 0.0), (0.93, 0.055, 0.0), g)
        self.jaw = mix((0.80, 1.375, 0), (0.80, 0.115, 0), g)
        self.brow = mix((0.02, 0.07, 0.0), (0.08, 0.02, 0.0), g)
        self.ear_direction = mix((-0.055, 0.045, 0.0), (-0.02, 0.06, 0.0), g)
        self.along = (self.nose - self.poll) / np.linalg.norm(self.nose - self.poll)

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.10 * lift
        if is_fore:
            return [
                ((0.24, 0.90, z), 0.098), ((0.255 + shift * 0.5 + 0.05 * lift, 0.60 + 0.03 * lift, z), 0.050),
                # Lutut besar.
                ((0.26 + shift * 0.65 + 0.07 * lift, 0.44 + 0.04 * lift, z), 0.056),
                ((0.26 + shift * 0.8 + 0.03 * lift, 0.32 + 0.07 * lift, z), 0.034),
                ((0.26 + shift - 0.03 * lift, 0.11 + y, z), 0.033), ((0.28 + shift - 0.04 * lift, 0.055 + y, z), 0.046)]
        return [
            ((-0.35, 0.96, z), 0.120), ((-0.29 + shift * 0.35 + 0.03 * lift, 0.70, z), 0.076),
            ((-0.385 + shift * 0.75, 0.47 + 0.05 * lift, z), 0.050),
            ((-0.385 + shift * 0.85 - 0.01 * lift, 0.34 + 0.07 * lift, z), 0.034),
            ((-0.365 + shift - 0.02 * lift, 0.11 + y, z), 0.033), ((-0.345 + shift - 0.03 * lift, 0.055 + y, z), 0.046)]

    def trunk(self, p):
        # Dada dalam, perut mengecil ke belakang.
        d = cone(p, (0.20, 0.985, 0), (-0.32, 1.045, 0), 0.215, 0.150, 0.86)
        d = blend(d, blob(p, (0.25, 0.93, 0), (0.15, 0.20, 0.145)), 0.08)
        d = blend(d, blob(p, (-0.36, 1.03, 0), (0.15, 0.15, 0.145)), 0.07)
        # Punuk: kubah lebar yang tegak jelas di atas garis punggung, sedikit condong ke belakang.
        d = blend(d, blob(p, (-0.07, 1.20, 0), (0.225, 0.275, 0.125)), 0.07)
        return blend(d, blob(p, (-0.10, 1.33, 0), (0.135, 0.155, 0.090)), 0.07)

    def head(self, p):
        head = cone(p, self.poll, self.nose, 0.080, 0.050, 0.80)
        # Batang hidung melengkung, bibir atas menggantung, rahang.
        middle = self.poll + (self.nose - self.poll) * 0.55 + self.brow * 0.25
        head = blend(head, blob(p, middle, (0.080, 0.048, 0.045)), 0.04)
        head = blend(head, blob(p, self.nose + np.array([0.012, -0.022, 0.0]), (0.050, 0.052, 0.048)), 0.03)
        lip = self.nose - self.along * 0.035 + np.array([0.0, -0.062, 0.0]) * (1.0 - 0.6 * self.head_down)
        head = blend(head, blob(p, lip, (0.042, 0.026, 0.034)), 0.012)
        return blend(head, blob(p, self.jaw, (0.085, 0.062, 0.050)), 0.04)

    def coat(self, p):
        d = blend(self.trunk(p), chain(p, self.neck, 0.76, 0.06), 0.08)
        d = blend(d, self.head(p), 0.04)
        for side in (-1.0, 1.0):
            root = self.poll + np.array([-0.035, 0.050, side * 0.050])
            tip = root + self.ear_direction + [0, 0, side * 0.030]
            d = blend(d, cone(p, root, tip, 0.024, 0.016), 0.015)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg), 1.0, 0.03), 0.05)
        return d

    def hoof(self, p):
        d = np.full(p.shape[:-1], 9.0)
        for leg in self.legs:
            x, y, z = self.leg_points(*leg)[-1][0]
            pad = blob(p, (x + 0.012, y - 0.025, z), (0.074, 0.036, 0.062))
            d = np.minimum(d, np.maximum(pad, y - 0.052 - p[..., 1]))
        return d

    def hair(self, p):
        """Ekor tipis berjumbai dan jambul pendek."""
        s = self.tail
        d = chain(p, [((-0.49, 1.08, 0), 0.026), ((-0.55, 0.94, s * 0.4), 0.018), ((-0.555, 0.76, s * 0.9), 0.034),
                      ((-0.55, 0.65, s * 1.1), 0.010)], 1.0, 0.03)
        return np.minimum(d, blob(p, self.poll + np.array([-0.035, 0.066, 0.0]), (0.045, 0.030, 0.036)))

    def leather(self, p):
        """Tali kekang: gelang di moncong dan di belakang rahang."""
        head = self.head(p) - 0.007
        away = (p - self.poll) @ self.along
        reach = np.linalg.norm(self.nose - self.poll)
        d = np.maximum(head, np.abs(away - reach * 0.66) - 0.011)
        return np.minimum(d, np.maximum(head, np.abs(away - reach * 0.06) - 0.011))

    def eye(self, p):
        along = self.poll + (self.nose - self.poll) * 0.30 + self.brow * 0.42
        return np.minimum(blob(p, along + [0, 0, 0.058], (0.021, 0.019, 0.018)),
                          blob(p, along + [0, 0, -0.058], (0.021, 0.019, 0.018)))

    def paint(self, image, point, is_coat, level):
        """Bulu wol lebih gelap di puncak punuk, tengkuk, dan bawah leher; moncong pucat dengan
        garis mulut dan lubang hidung."""
        x, y, z = point[..., 0], point[..., 1], point[..., 2]
        ramp = np.stack([to_rgb(value) for value in base.RAMPS[NAME][COAT]])
        wool = np.stack([to_rgb(value) for value in WOOL])
        rough = 0.018 * np.sin(x * 70 + z * 30) + 0.012 * np.sin(x * 131 + y * 47)
        shaggy = (y + rough > 1.425) & (x < 0.30)
        if self.head_down < 0.3:
            # Janggut leher: sisi depan bawah lengkungan.
            shaggy |= (x > 0.44) & (x < 0.80) & (y + rough * 1.5 < 0.90 + (x - 0.50) * 0.30) & (y > 0.70)
        image = np.where((is_coat & shaggy)[..., None], wool[np.minimum(level + 1, 4)], image)
        local = point - self.nose
        muzzle = np.linalg.norm(local, axis=-1) < 0.075
        image = np.where((is_coat & muzzle)[..., None], ramp[level], image)
        up = np.array([-self.along[1], self.along[0], 0.0])
        forward, height = local @ self.along, local @ up
        mouth = (np.abs(height + 0.052 - 0.10 * np.maximum(-forward, 0)) < 0.0055) & (forward > -0.095)
        nostril = (np.abs(height - 0.008 - forward * 0.5) < 0.008) & (np.abs(forward - 0.030) < 0.017) & (np.abs(z) > 0.014)
        return np.where((is_coat & (mouth | nostril) & (np.linalg.norm(local, axis=-1) < 0.13))[..., None],
                        to_rgb("#3a2517"), image)


if __name__ == "__main__":
    with ProcessPoolExecutor(max_workers=6) as executor:
        base.build_sheet(executor, NAME, base.get_poses(Camel), "prop_camel.png")
