"""Membuat sheet unta Dustmarch (`assets/sprites/prop_camel.png`), dimainkan `scripts/world/RoamingHorse.gd`.

Bentuk, warna, dan garis tepinya mengikuti `assets/references/unta_reference.jpg`: punuk besar yang
menyatu dengan punggung, leher tebal melengkung U, kepala besar mendatar bermata sayu, dan telapak lebar.
Semua titik badan ditulis dalam koordinat gambar acuan itu (diperbesar 3 kali, 1080 px) lewat `at()` dan
`px()`, jadi mudah dicocokkan lagi.

Cara merendernya dan susunan frame-nya sama dengan sheet kuda (`animal_sprites.py`). Ubah bentuk unta
di sini, bukan di PNG-nya. Jalankan: `python tools/build_camel_sprites.py`
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np

import animal_sprites as base
from animal_sprites import COAT, HAIR, HOOF, blend, blob, chain, cone, mix, to_rgb

NAME = "camel"
base.PIXELS = 128 * 1.06
base.FRAME = (288, 288)
base.ORIGIN_ROW = 280
base.CANVAS_HEIGHT = 356
base.STRIDE = 0.16
# Tampak sampingnya hampir lurus seperti gambar acuan.
base.DIRECTIONS = [(-8.0, 9.0), (-48.0, 15.0), (-82.0, 18.0), (38.0, 9.0), (80.0, 6.0)]
# Sedikit lebih gelap dari gambar acuan, karena matahari gurun menerangkannya lagi.
FUR = ["#5a3314", "#7f4c1e", "#9c652a", "#b57f38", "#c08c44"]
base.RAMPS[NAME] = {
    COAT: FUR,
    HAIR: ["#3c1f0c", "#4d2a11", "#643816", "#7a481f", "#8c5626"],
    HOOF: ["#4c2b11", "#6b3f1a", "#875526", "#a06c32", "#ad7a3a"],
}
INK = "#3b1e0c"
base.OUTLINE[NAME] = INK

# Satu piksel gambar acuan (1080 px) dalam satuan model, serta kolom dan baris titik (0, 0).
UNIT = 0.00168
CENTER_X, GROUND_Y = 470, 960


def px(value):
    return value * UNIT


def at(x, y, z=0.0):
    return ((x - CENTER_X) * UNIT, (GROUND_Y - y) * UNIT, z)


class Camel(base.Animal):
    def __init__(self, has_saddle, head_down=0.0, step=None, tail=0.0):
        super().__init__(has_saddle, head_down, step, tail)
        g = head_down
        self.neck = [
            (mix(at(570, 400), at(570, 420), g), px(122)),
            (mix(at(700, 452), (0.45, 0.72, 0), g), px(88)),
            (mix(at(795, 408), (0.57, 0.55, 0), g), px(74)),
            (mix(at(838, 320), (0.67, 0.41, 0), g), px(66)),
            (mix(at(845, 215), (0.755, 0.28, 0), g), px(62))]
        # Kepala punya ruang sendiri: `along` ke moncong, `up` ke ubun-ubun.
        self.poll = mix(at(862, 148), (0.79, 0.215, 0), g)
        angle = np.radians(-58.0 * g)
        self.along = np.array([np.cos(angle), np.sin(angle), 0.0])
        self.up = np.array([-np.sin(angle), np.cos(angle), 0.0])
        self.nose = self.on_head(985, 152)

    def on_head(self, x, y, z=0.0):
        """Titik kepala di gambar acuan ke ruang model, ikut menunduk."""
        return self.poll + self.along * px(x - 862) + self.up * px(148 - y) + np.array([0.0, 0.0, z])

    @staticmethod
    def leg_points(z, is_fore, shift, lift):
        y = 0.13 * lift
        if is_fore:
            points = [
                (at(508, 440, z * 0.9), px(92), 0.0, 0.0), (at(503, 590, z), px(44), 0.30, 0.0),
                (at(512, 742, z), px(35), 0.62, 0.11), (at(498, 835, z), px(19), 0.88, -0.01),
                (at(498, 918, z), px(21), 1.0, -0.05)]
        else:
            points = [
                (at(150, 445, z * 0.9), px(84), 0.0, 0.0), (at(166, 585, z), px(50), 0.25, 0.03),
                (at(110, 712, z), px(33), 0.68, 0.04), (at(122, 840, z), px(19), 0.90, -0.02),
                (at(128, 918, z), px(21), 1.0, -0.04)]
        rise = (0.0, 0.1, 0.45, 0.8, 1.0)
        return [((p[0] + shift * follow + bend * lift, p[1] + y * up, p[2]), r)
                for (p, r, follow, bend), up in zip(points, rise)]

    def trunk(self, p):
        # Perut bulat, bokong, dada, dan gumba.
        d = blob(p, at(325, 425), (px(225), px(178), 0.200))
        d = blend(d, blob(p, at(165, 432), (px(88), px(125), 0.150)), 0.10)
        d = blend(d, blob(p, at(490, 420), (px(135), px(160), 0.175)), 0.08)
        d = blend(d, blob(p, at(560, 335), (px(105), px(85), 0.120)), 0.08)
        # Punuk: kubah besar yang melandai ke punggung.
        d = blend(d, blob(p, at(340, 285), (px(165), px(95), 0.140)), 0.07)
        return blend(d, blob(p, at(345, 208), (px(88), px(88), 0.095)), 0.13)

    def head(self, p):
        q = p - self.poll
        local = np.stack([q @ self.along, q @ self.up, q[..., 2]], axis=-1).astype(p.dtype)

        def spot(x, y):
            return (px(x - 862), px(148 - y), 0.0)

        d = blob(local, spot(866, 148), (px(62), px(66), 0.092))
        d = blend(d, cone(local, spot(880, 160), spot(980, 152), px(60), px(52), 0.80), 0.03)
        # Moncong tebal, bibir bawah, dan alis.
        d = blend(d, blob(local, spot(990, 150), (px(46), px(54), 0.074)), 0.05)
        d = blend(d, blob(local, spot(985, 190), (px(40), px(22), 0.052)), 0.012)
        for side in (-1.0, 1.0):
            d = blend(d, blob(local, (*spot(882, 112)[:2], side * 0.068), (px(30), px(16), 0.022)), 0.02)
            # Telinga kecil berbentuk daun, mengarah ke belakang.
            root = np.array(spot(824, 126)) + [0, 0, side * 0.066]
            tip = np.array(spot(788, 112)) + [0, 0, side * 0.092]
            d = blend(d, cone(local, root, tip, px(11), px(23), 0.6), 0.010)
        return d

    def coat(self, p):
        d = blend(self.trunk(p), chain(p, self.neck, 0.80, 0.05), 0.06)
        d = blend(d, self.head(p), 0.022)
        for leg in self.legs:
            d = blend(d, chain(p, self.leg_points(*leg), 1.0, 0.012), 0.016)
        return d

    def hoof(self, p):
        """Telapak lebar berjari dua."""
        d = np.full(p.shape[:-1], 9.0)
        for leg in self.legs:
            x, y, z = self.leg_points(*leg)[-1][0]
            for side in (-1.0, 1.0):
                toe = blob(p, (x + px(18), y - px(20), z + side * 0.026), (px(47), px(23), 0.036))
                d = np.minimum(d, np.maximum(toe, y - px(42) - p[..., 1]))
        return d

    def hair(self, p):
        """Ekor tipis berjumbai gelap."""
        s = self.tail
        return chain(p, [
            (at(84, 420), px(15)), (at(62, 510, s * 0.4), px(11)), (at(42, 585, s * 0.9), px(17)),
            (at(30, 660, s * 1.2), px(3))], 1.0, 0.02)

    def eye(self, p):
        return np.full(p.shape[:-1], 9.0)

    def paint(self, image, point, is_coat, level):
        """Mata sayu, alis, lubang hidung, dan mulut, digambar seperti di gambar acuan."""
        q = point - self.poll
        # Kembali ke koordinat gambar acuan.
        x = 862 + (q @ self.along) / UNIT
        y = 148 - (q @ self.up) / UNIT
        z = np.abs(point[..., 2])
        ramp = np.stack([to_rgb(value) for value in FUR])
        near = is_coat & (np.linalg.norm(point - self.poll, axis=-1) < 0.40) & (x > 800)
        # Moncong dasar digelapkan; di sini warnanya sama dengan bulunya.
        image = np.where((is_coat & (np.linalg.norm(point - self.nose, axis=-1) < 0.075))[..., None], ramp[level], image)

        def draw(where, color):
            nonlocal image
            image = np.where((near & where)[..., None], to_rgb(color), image)

        side = z > 0.035
        socket = ((x - 886) / 30) ** 2 + ((y - 136) / 20) ** 2 < 1
        draw(side & socket, FUR[1])
        draw(side & (((x - 887) / 24) ** 2 + ((y - 137) / 13) ** 2 < 1), "#1c0d06")
        draw(side & (((x - 893) / 5) ** 2 + ((y - 133) / 5) ** 2 < 1), "#e8d2a8")
        # Kelopak atas yang berat, lalu alis.
        lid = 126 + (x - 886) * 0.10
        draw(side & (np.abs(y - lid) < 5) & (np.abs(x - 888) < 31), INK)
        brow = 104 + ((x - 884) / 11) ** 2
        draw(side & (np.abs(y - brow) < 4.5) & (np.abs(x - 880) < 28), FUR[0])
        nostril = np.hypot((x - 984) / 1.15, y - 128)
        draw((z > 0.018) & (np.abs(nostril - 13) < 5) & ((y < 128) | (x < 980)), INK)
        mouth = 176 + (x - 960) * 0.16
        draw((x > 950) & (np.abs(y - mouth) < 4.5), INK)
        return image

    def finish(self, frame, travel, project):
        """Garis tepi dua piksel, setebal gambar acuannya."""
        solid = frame[..., 3] > 0
        edge = np.zeros_like(solid)
        for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
            edge |= np.roll(solid, (dy, dx), (0, 1))
        edge &= ~solid
        frame = frame.copy()
        frame[edge] = (*to_rgb(INK).astype(np.uint8), 255)
        return frame


if __name__ == "__main__":
    with ProcessPoolExecutor(max_workers=6) as executor:
        base.build_sheet(executor, NAME, base.get_poses(Camel), "prop_camel.png")
