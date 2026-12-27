"""Menyusun siklus lari delapan langkah untuk tokoh yang gambar larinya patah-patah (sekarang Raiden).

Gambar aslinya hanya empat pose tiap arah, dan kaki yang maju selalu kaki yang sama. Di sini kepala dan
badannya diambil dari satu pose supaya tidak bergoyang, lengannya dipotong lalu diayun di bahu, dan kedua
kakinya digambar ulang per langkah: celana dari bentuk kapsul, sepatu dari gambar aslinya.

Jalan ke arah kamera juga disusun ulang supaya badannya tidak menoleh ke kiri dan kanan.

Jalan ke samping dan serong memakai cara yang sama dengan larinya, karena gambar aslinya melangkah dengan kaki
yang sama terus, dan di serong belakang kepala serta sepatunya berganti arah.

Hasilnya `{id}_overworld_sheet.png` dengan lima baris tiap arah: diam, jalan 0-3, jalan 4-7, lari 0-3, lari 4-7.
Jalankan sesudah `build_sprite_sheets.py`, lalu `build_sprite_normals.py` dan `build_sprite_faces.py`:
    python tools/build_run_cycle.py [--preview folder]
"""
import argparse
import math
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

from build_sprite_sheets import limit_colors

SPRITES = Path(__file__).resolve().parent.parent / "assets/sprites"
CHARACTER = "hero_01"
FRAME = 256
COLUMNS = 4
# Baris tiap arah: aslinya diam, jalan, lari; hasilnya diam, jalan 0-3, jalan 4-7, lari 0-3, lari 4-7.
SOURCE_ROWS, ROWS = 3, 5
STEPS = 8
GROUND = 254
OVERSAMPLE = 4

THIGH, SHIN, BOOT_TOP = 43.0, 55.0, 14.0
# (sudut paha ke depan, tekukan lutut) satu kaki; kaki satunya terlambat empat langkah.
LEG_KEYS = [(44, 22), (27, 42), (0, 30), (-28, 16), (-34, 62), (-8, 98), (32, 100), (55, 72)]
# Badan melayang sebentar saat kedua kaki lepas dari tanah.
FLIGHT = [0, 0, 1, 5, 0, 0, 1, 5]
PANTS = {"near": [(33, 38, 62), (48, 57, 82), (64, 75, 99)], "far": [(27, 30, 50), (35, 40, 65), (45, 53, 78)]}
OUTLINE = (14, 14, 22)
VEST = [(98, 60, 38), (128, 82, 50)]

# Lengan arah samping dan serong: lengan atas dan siku digambar, sarung tangannya dari gambar asli.
UPPER_ARM, FOREARM = 27.0, 19.0
SLEEVE = [(38, 72, 118), (55, 105, 160), (65, 121, 179)]
SKIN = [(196, 126, 94), (240, 180, 130), (252, 204, 156)]
SHOULDER_TURN = 3.0
# Cara melangkah. `arm_back` dan `arm_front` = (sudut lengan atas ke depan, tekukan siku) di kedua ujung ayunan.
# `bob` = tinggi badan (piksel di atas titik terendahnya) tiap langkah: turun saat menumpu, naik saat melayang.
# `clearance` = jarak kaki tumpuan dari tanah. `thigh`, `shin`, `boot_top`, `radii` = ukuran kaki.
# `deepest_bend` = batas tekukan tambahan kaki tumpuan; selebihnya pangkal pahanya naik di balik tunik.
RUN = {"keys": LEG_KEYS, "arm_back": (-58, 62), "arm_front": (24, 84), "bob": [3, 0, 2, 5], "clearance": [0, 0, 0, 3],
       "thigh": THIGH, "shin": SHIN, "boot_top": BOOT_TOP, "radii": [15, 12.5, 10.5], "deepest_bend": 60}
# Sebagian naik turunnya badan saat berjalan sudah dari `CharacterSprite3D.apply_stride()`.
WALK = {"keys": [(27, 5), (22, 14), (5, 8), (-10, 6), (-20, 16), (-8, 46), (16, 50), (31, 26)],
        "arm_back": (-21, 6), "arm_front": (15, 20), "bob": [0, 1, 3, 2], "clearance": [0, 0, 0, 0],
        "thigh": 32.0, "shin": 39.0, "boot_top": 12.0, "radii": [13, 12.5, 11.5], "deepest_bend": 12}

# Tiap arah: `base` = (arah, frame) kepala dan badannya. `forward` = arah maju di layar. `hips` dan `shoulders` =
# sendi [jauh, dekat]. `remove` = lengan asli yang dibuang dari badannya, `patches` = kain di balik lengan dekat.
# `glove` = sarung tangan: (sumber, poligon, pergelangan, ujung kepalan).
SIDE_GLOVE = ((1, 8), [(177, 124), (189, 112), (200, 118), (209, 130), (208, 143), (196, 152), (181, 147), (183, 134)], (185, 121), (197, 145))
VIEWS = {
    1: {"base": (1, 8), "forward": (-0.8, 0.13), "hips": [(121, 173), (138, 174)], "shoulders": [(101, 112), (149, 107)],
        "boot": (1, 8), "boot_box": (46, 206, 104, 256), "boot_knee": (88, 199), "boot_heel": (74, 246),
        "remove": [[(40, 90), (72, 90), (76, 106), (92, 104), (98, 106), (98, 136), (84, 141), (60, 146), (40, 128)],
                   [(141, 96), (152, 90), (168, 90), (182, 100), (192, 112), (210, 126), (208, 142), (196, 153), (181, 148), (181, 130), (170, 118), (168, 123), (142, 121)]],
        "patches": [([(140, 100), (145, 97), (152, 98), (157, 106), (160, 124), (140, 122)], VEST[1])],
        "glove": SIDE_GLOVE},
    2: {"base": (2, 8), "forward": (-1.0, 0.0), "hips": [(129, 171), (126, 174)], "shoulders": [(116, 111), (138, 109)],
        "boot": (2, 8), "boot_box": (36, 207, 98, 256), "boot_knee": (88, 199), "boot_heel": (74, 246),
        "remove": [[(56, 108), (82, 106), (84, 124), (92, 118), (100, 118), (101, 148), (76, 150), (56, 134)],
                   [(127, 97), (153, 95), (172, 102), (182, 118), (192, 134), (189, 151), (174, 156), (162, 146), (162, 132), (155, 119), (153, 127), (128, 128)]],
        "patches": [([(127, 98), (146, 98), (152, 110), (157, 128), (127, 128)], VEST[1])],
        "glove": SIDE_GLOVE},
    3: {"base": (3, 8), "forward": (-0.8, -0.13), "hips": [(139, 171), (124, 173)], "shoulders": [(148, 107), (106, 117)],
        "boot": (3, 8), "boot_box": (48, 210, 104, 256), "boot_knee": (90, 201), "boot_heel": (76, 247),
        "remove": [[(142, 93), (142, 104), (147, 112), (150, 126), (166, 130), (178, 156), (204, 156), (204, 130), (180, 95)],
                   [(40, 97), (80, 100), (94, 107), (104, 107), (111, 115), (113, 130), (104, 139), (90, 151), (60, 153), (40, 130)]],
        "patches": [([(103, 110), (114, 107), (116, 130), (110, 141), (100, 142), (101, 126)], VEST[1])],
        "glove": ((3, 8), [(174, 128), (187, 119), (198, 130), (201, 143), (192, 155), (176, 150), (176, 138)], (181, 126), (189, 150))},
}
# Sama untuk jalan. `lean` = lengan menjauh dari badan (piksel di pergelangan). `patches` = kain di balik lengan.
WALK_BOOT = {"boot": (2, 4), "boot_box": (70, 211, 124, 256), "boot_knee": (118, 210), "boot_heel": (105, 247)}
WALK_VIEWS = {
    1: {"base": (1, 5), "forward": (-0.8, 0.13), "hips": [(117, 176), (138, 177)], "shoulders": [(97, 113), (157, 112)],
        "lean": (-6, 5), **WALK_BOOT, "glove": SIDE_GLOVE, "patches": [],
        "remove": [[(92, 100), (101, 104), (100, 135), (99, 148), (98, 160), (97, 186), (76, 186), (80, 120)],
                   [(152, 104), (160, 100), (180, 120), (180, 190), (153, 190), (153, 172), (154, 160), (157, 148), (157, 138), (151, 132), (150, 115)]]},
    2: {"base": (2, 5), "forward": (-1.0, 0.0), "hips": [(122, 176), (131, 177)], "shoulders": [(110, 113), (149, 113)],
        "lean": (-3, 3), **WALK_BOOT, "glove": SIDE_GLOVE,
        "patches": [([(138, 112), (146, 105), (154, 108), (154, 134), (149, 150), (140, 150)], VEST[1]),
                    ([(136, 153), (149, 153), (152, 181), (136, 181)], SLEEVE[1])],
        "remove": [[(100, 108), (105, 108), (106, 118), (104, 132), (103, 150), (104, 160), (102, 172), (101, 190), (86, 190), (90, 120)],
                   [(142, 112), (147, 106), (155, 104), (170, 125), (170, 190), (152, 190), (139, 186), (138, 170), (143, 158), (147, 150), (147, 137), (141, 133), (140, 120)]]},
    3: {"base": (3, 5), "forward": (-0.8, -0.13), "hips": [(139, 176), (117, 177)], "shoulders": [(156, 112), (100, 113)],
        "lean": (6, -6), **WALK_BOOT, "patches": [],
        "glove": ((3, 8), [(174, 128), (187, 119), (198, 130), (201, 143), (192, 155), (176, 150), (176, 138)], (181, 126), (189, 150)),
        "remove": [[(153, 100), (175, 100), (182, 186), (158, 186), (157, 165), (157, 148), (155, 136), (154, 120), (155, 108)],
                   [(92, 98), (101, 103), (104, 112), (106, 124), (104, 134), (100, 138), (99, 150), (97, 186), (76, 186), (76, 120)]]},
}
# Arah lurus: badannya gabungan dua pose (`halves`: kiri dan kanan layar) supaya tidak tertutup lengan yang maju.
# `arms`: lengan kiri dan kanan layar. Sepatunya dua gambar, menapak dan terangkat, tanpa diputar.
STRAIGHT = {
    0: {"halves": ((0, 9), (0, 11)), "split": (128, 96), "forward": (0.0, 0.3), "hips": (112, 143), "hip_y": 172,
        "boot": ((0, 9), (127, 220, 153, 256)), "lifted": ((0, 9), (102, 203, 126, 235)),
        "arms": (
            {"at": (97, 102), "back": ((0, 9), [(101, 92), (90, 88), (77, 97), (71, 111), (62, 124), (62, 147), (77, 149), (85, 134), (89, 119), (101, 119)], (97, 102)),
             "front": ((0, 11), [(103, 97), (92, 97), (75, 114), (69, 138), (73, 151), (92, 152), (112, 151), (123, 143), (123, 129), (112, 124), (100, 123), (103, 119)], (96, 104))},
            {"at": (161, 102), "back": ((0, 11), [(157, 90), (168, 88), (181, 97), (187, 110), (194, 122), (193, 145), (182, 149), (172, 138), (169, 119), (157, 117)], (161, 102)),
             "front": ((0, 9), [(159, 98), (168, 95), (183, 116), (187, 136), (181, 151), (165, 153), (145, 152), (131, 143), (131, 131), (145, 125), (157, 124), (157, 113)], (165, 104))}),
        "behind": False},
    4: {"halves": ((4, 9), (4, 9)), "split": (128, 96), "forward": (0.0, -0.3), "hips": (114, 144), "hip_y": 168,
        "boot": ((4, 9), (102, 205, 129, 256)), "lifted": ((4, 9), (131, 189, 153, 233)),
        "arms": (
            {"at": (99, 104), "back": ((4, 11), [(104, 94), (90, 96), (77, 111), (71, 128), (63, 145), (64, 160), (81, 162), (87, 148), (88, 130), (95, 124), (104, 119)], (101, 103)),
             "front": ((4, 9), [(97, 103), (88, 107), (75, 117), (71, 136), (73, 147), (90, 148), (98, 141)], (96, 108))},
            {"at": (157, 104), "back": ((4, 9), [(156, 93), (170, 94), (181, 107), (187, 128), (192, 140), (191, 158), (171, 160), (168, 134), (164, 123), (156, 121)], (158, 103)),
             "front": ((4, 11), [(160, 100), (168, 101), (181, 117), (185, 135), (183, 147), (166, 148), (160, 139)], (162, 108))}),
        "behind": True},
}
STRAIGHT_SWING = 26.0

# Jalan ke arah kamera: kotak (kiri, atas, kanan, bawah) kaki dan lengan bawahnya, dan besar geraknya.
WALK_LEGS = (104, 182, 158, 256)
WALK_LEFT_LEG, WALK_RIGHT_LEG = (104, 184, 127, 246), (130, 184, 158, 246)
WALK_LEFT_ARM, WALK_RIGHT_ARM = (76, 134, 102, 184), (158, 134, 186, 184)
WALK_TRAIL, WALK_ARM = 7, 4


def cell(sheet, direction, frame):
    x, y = frame % COLUMNS * FRAME, (direction * SOURCE_ROWS + frame // COLUMNS) * FRAME
    return sheet.crop((x, y, x + FRAME, y + FRAME))


def polygon_mask(points):
    mask = Image.new("L", (FRAME, FRAME))
    ImageDraw.Draw(mask).polygon([tuple(p) for p in points], fill=255)
    return np.array(mask) > 0


def grow(mask, steps=1):
    for _ in range(steps):
        wide = mask.copy()
        wide[1:] |= mask[:-1]
        wide[:-1] |= mask[1:]
        wide[:, 1:] |= mask[:, :-1]
        wide[:, :-1] |= mask[:, 1:]
        mask = wide
    return mask


def keep_largest(image):
    """Membuang serpihan garis tepi lengan yang tertinggal di luar badan."""
    left = np.array(image)[..., 3] > 0
    best = np.zeros_like(left)
    while left.any():
        part = np.zeros_like(left)
        part[tuple(np.argwhere(left)[0])] = True
        size = 0
        while part.sum() != size:
            size = part.sum()
            part = grow(part, 4) & left
        left &= ~part
        if size > best.sum():
            best = part
    return cut(image, best)


def outline_cut(image, removed):
    """Memberi garis tepi pada bagian badan yang tadinya tertutup lengan."""
    pixels = np.array(image)
    pixels[(pixels[..., 3] > 0) & grow(removed & (pixels[..., 3] == 0), 1)] = (*OUTLINE, 255)
    return Image.fromarray(pixels)


def cut(image, mask):
    pixels = np.array(image)
    pixels[~mask] = 0
    return Image.fromarray(pixels)


def without_legs(image):
    """Badan sampai tepi bawah tunik; celana dan sepatunya dibuang."""
    pixels = np.array(image).astype(int)
    red, blue = pixels[..., 0], pixels[..., 2]
    opaque = pixels[..., 3] > 127
    rows = np.arange(FRAME)[:, None]
    # Tunik biru terang; celananya biru tua keabu-abuan.
    cloth = opaque & (blue > 95) & (blue - red > 48) & (rows > 144)
    dark = opaque & (pixels[..., :3].max(axis=2) < 60)
    # Sabuk dan ujung rompi masih ada sedikit di bawah batas itu.
    leather = opaque & (red - blue > 14) & (rows < 166)
    keep = (opaque & (rows < 156)) | cloth | leather | (grow(cloth | leather, 2) & dark)
    # Lipatan gelap di dalam tunik ikut dipertahankan.
    keep |= opaque & ~grow(~grow(keep, 3), 3)
    return cut(image, keep)


def rotate(image, angle, source, target):
    """Memutar gambar `angle` derajat searah jarum jam di `source`, lalu menaruh titik itu di `target`."""
    c, s = math.cos(math.radians(angle)), math.sin(math.radians(angle))
    matrix = (c, s, source[0] - c * target[0] - s * target[1], -s, c, source[1] + s * target[0] - c * target[1])
    big = image.resize((FRAME * OVERSAMPLE,) * 2, Image.NEAREST)
    k = OVERSAMPLE
    big = big.transform(big.size, Image.AFFINE, (matrix[0], matrix[1], matrix[2] * k, matrix[3], matrix[4], matrix[5] * k), Image.NEAREST)
    # Piksel tengah tiap petak, bukan rata-rata, supaya tepinya tetap tajam.
    return Image.fromarray(np.array(big)[k // 2::k, k // 2::k])


def limb(points, radii, tones, has_flat_end=False):
    """Kaki celana: kapsul mengecil lewat `points`, berbayang tiga nada dan bergaris tepi."""
    y, x = np.mgrid[0:FRAME, 0:FRAME].astype(float)
    best = np.full((FRAME, FRAME), 1e9)
    side = np.zeros((FRAME, FRAME))
    for (ax, ay), (bx, by), ra, rb in zip(points, points[1:], radii, radii[1:]):
        dx, dy = bx - ax, by - ay
        length = max(math.hypot(dx, dy), 0.01)
        t = np.clip(((x - ax) * dx + (y - ay) * dy) / length ** 2, 0, 1)
        ox, oy, radius = x - ax - t * dx, y - ay - t * dy, ra + (rb - ra) * t
        distance = np.hypot(ox, oy) - radius
        closer = distance < best
        best[closer] = distance[closer]
        # Cahaya dari kiri atas.
        side[closer] = ((-ox * 0.8 - oy * 0.6) / radius)[closer]
    if has_flat_end:
        (ax, ay), (bx, by) = points[-2:]
        length = max(math.hypot(bx - ax, by - ay), 0.01)
        best = np.maximum(best, ((x - bx) * (bx - ax) + (y - by) * (by - ay)) / length)
    result = np.zeros((FRAME, FRAME, 4), np.uint8)
    body = best <= 0
    result[body] = (*tones[1], 255)
    result[body & (side < -0.35)] = (*tones[0], 255)
    result[body & (side > 0.12) & (side < 0.72)] = (*tones[2], 255)
    result[(best > 0) & (best <= 1.6)] = (*OUTLINE, 255)
    return Image.fromarray(result)


def shade(image, factor):
    pixels = np.array(image).astype(float)
    pixels[..., :3] *= factor
    return Image.fromarray(pixels.astype(np.uint8))


def leg_points(view, hip, key, thigh_length=THIGH, shin_length=SHIN):
    fx, fy = view["forward"]
    thigh, shin = math.radians(key[0]), math.radians(key[0] - key[1])
    knee = (hip[0] + thigh_length * math.sin(thigh) * fx, hip[1] + thigh_length * (math.cos(thigh) + math.sin(thigh) * fy))
    heel = (knee[0] + shin_length * math.sin(shin) * fx, knee[1] + shin_length * (math.cos(shin) + math.sin(shin) * fy))
    return knee, heel


def draw_leg(view, gait, boot, hip, key, tone):
    knee, heel = leg_points(view, hip, key, gait["thigh"], gait["shin"])
    k0, h0 = view["boot_knee"], view["boot_heel"]
    turn = math.degrees(math.atan2(heel[1] - knee[1], heel[0] - knee[0]) - math.atan2(h0[1] - k0[1], h0[0] - k0[0]))
    length = max(math.hypot(heel[0] - knee[0], heel[1] - knee[1]), 1)
    cuff = tuple(knee[i] + (heel[i] - knee[i]) / length * gait["boot_top"] for i in (0, 1))
    leg = limb([hip, knee, cuff], gait["radii"], PANTS[tone])
    leg.alpha_composite(outlined(rotate(shade(boot, 1.0 if tone == "near" else 0.8), turn, k0, knee), 2))
    return leg


def lowest(image):
    rows = np.nonzero(np.array(image)[..., 3].any(axis=1))[0]
    return int(rows[-1])


def shift(image, x, y):
    result = Image.new("RGBA", image.size)
    result.paste(image, (x, y))
    return result


def outlined(image, steps=1):
    """Garis tepi utuh di sekeliling potongan gambar; hasil putaran membuat garis aslinya terputus-putus."""
    pixels = np.array(image)
    solid = pixels[..., 3] > 0
    pixels[grow(solid, steps) & ~solid] = (*OUTLINE, 255)
    return Image.fromarray(pixels)


def draw_arm(sheet, view, gait, side, swing):
    """`side` 0 = lengan jauh, 1 = dekat. `swing` 1 = terayun penuh ke belakang, -1 = penuh ke depan."""
    fx, fy = view["forward"]
    amount = (1 - swing) / 2
    lift, bend = (back + (front - back) * amount for back, front in zip(gait["arm_back"], gait["arm_front"]))
    shoulder = view["shoulders"][side]
    shoulder = (shoulder[0] - swing * SHOULDER_TURN * fx, shoulder[1])

    lean = view.get("lean", (0, 0))[side] / (UPPER_ARM + FOREARM)

    def reach(start, length, degrees):
        angle = math.radians(degrees)
        return (start[0] + length * (math.sin(angle) * fx + lean), start[1] + length * (math.cos(angle) + math.sin(angle) * fy))

    elbow = reach(shoulder, UPPER_ARM, lift)
    wrist = reach(elbow, FOREARM, lift + bend)
    result = limb([shoulder, elbow, wrist], [8.5, 8, 7], SKIN)
    source, points, pivot, tip = view["glove"]
    turn = math.degrees(math.atan2(wrist[1] - elbow[1], wrist[0] - elbow[0]) - math.atan2(tip[1] - pivot[1], tip[0] - pivot[0]))
    glove = cut(cell(sheet, *source), polygon_mask(points))
    glove = rotate(glove, turn, pivot, wrist)
    # Garis tepinya di bawah lengan, supaya tidak memotong kulit di pergelangan.
    result = Image.alpha_composite(outlined(glove), result)
    result.alpha_composite(glove)
    hem = tuple(shoulder[i] + (elbow[i] - shoulder[i]) * 0.68 for i in (0, 1))
    result.alpha_composite(limb([shoulder, hem], [11, 11.5], SLEEVE, has_flat_end=True))
    return result if side else shade(result, 0.86)


def torso(sheet, view):
    image = without_legs(cell(sheet, *view["base"]))
    removed = polygon_mask(view["remove"][0]) | polygon_mask(view["remove"][1])
    image = keep_largest(cut(image, ~removed))
    pixels = np.array(image)
    for points, color in view["patches"]:
        area = polygon_mask(points)
        pixels[area & removed] = (*color, 255)
        pixels[area & removed & grow(~area & (pixels[..., 3] == 0), 2)] = (*OUTLINE, 255)
    return outline_cut(Image.fromarray(pixels), removed)


def cut_boot(sheet, view):
    x0, y0, x1, y1 = view["boot_box"]
    source = np.array(cell(sheet, *view["boot"])).astype(int)
    box = np.zeros((FRAME, FRAME), bool)
    box[y0:y1, x0:x1] = True
    brown = box & (source[..., 3] > 127) & (source[..., 0] - source[..., 2] > 14)
    # Lipatan gelap di dalam sepatu ikut, garis tepinya tidak: itu dipasang lagi sesudah diputar.
    inside = ~grow(~grow(brown, 2), 2)
    return cut(cell(sheet, *view["boot"]), box & (brown | inside) & (source[..., 3] > 127))


def bent(key, extra):
    """Kaki tumpuan yang menekuk lebih dalam; betisnya tetap semiring semula supaya telapaknya tetap rata."""
    return key[0] + extra, key[1] + extra


def side_frames(sheet, view, gait):
    body = torso(sheet, view)
    boot = cut_boot(sheet, view)
    half = STEPS // 2

    def stance(side, step, extra):
        return draw_leg(view, gait, boot, view["hips"][side], bent(gait["keys"][step], extra), "near" if side else "far")

    def target(step):
        return GROUND - gait["clearance"][step]

    # Badan setinggi mungkin, asalkan kaki tumpuannya masih sampai ke tanah di semua langkah.
    base = max(target(step) - lowest(stance(1, step, 0)) + gait["bob"][step] for step in range(half))
    # Tekukannya dihitung sekali untuk kedua kaki, supaya langkah kiri dan kanan sama.
    bends = [min(range(0, gait["deepest_bend"], 2), key=lambda extra: abs(lowest(stance(1, step, extra)) + base - gait["bob"][step] - target(step)))
             for step in range(half)]
    frames = []
    for step in range(STEPS):
        side, own = (1, step) if step < half else (0, step - half)
        drop = base - gait["bob"][own]
        planted = stance(side, own, bends[own])
        planted = shift(planted, 0, target(own) - drop - lowest(planted))
        swinging = stance(1 - side, own + half, 0)
        swinging = shift(swinging, 0, min(0, GROUND - drop - lowest(swinging)))
        legs, front = (swinging, planted) if side else (planted, swinging)
        legs = legs.copy()
        legs.alpha_composite(front)
        # Kaki dekat maju = lengan dekat ke belakang.
        swing = math.cos((step + 0.5) / STEPS * math.tau)
        frame = draw_arm(sheet, view, gait, 0, -swing)
        frame.alpha_composite(legs)
        frame.alpha_composite(body)
        frame.alpha_composite(draw_arm(sheet, view, gait, 1, swing))
        frames.append(shift(frame, 0, drop))
    return frames


def straight_torso(sheet, view):
    left, right = (np.array(without_legs(cell(sheet, *source))) for source in view["halves"])
    x, y = view["split"]
    left[y:, x:] = right[y:, x:]
    removed = np.zeros((FRAME, FRAME), bool)
    for side, spec in enumerate(view["arms"]):
        removed |= polygon_mask(spec["back"][1]) if spec["back"][0] == view["halves"][side] else polygon_mask(spec["front"][1])
    return outline_cut(keep_largest(cut(Image.fromarray(left), ~removed)), removed)


def straight_leg(sheet, view, side, key, is_front):
    knee, heel = leg_points(view, (view["hips"][side], view["hip_y"]), key)
    is_lifted = key[1] > 55
    source, (x0, y0, x1, y1) = view["lifted" if is_lifted else "boot"]
    boot = cell(sheet, *source).crop((x0, y0, x1, y1))
    pixels = np.array(boot).astype(int)
    brown = (pixels[..., 3] > 127) & (pixels[..., 0] - pixels[..., 2] > 14)
    boot = cut(boot, grow(brown, 2) & (pixels[..., 3] > 127) & (brown | (pixels[..., :3].max(axis=2) < 48)))
    # Gambar sepatunya milik satu kaki; kaki satunya cerminannya.
    if (sum(view["hips"]) / 2 > (x0 + x1) / 2) != (side == 0):
        boot = boot.transpose(Image.FLIP_LEFT_RIGHT)
    cuff = (knee[0], knee[1] + (heel[1] - knee[1]) * BOOT_TOP / SHIN + 3)
    leg = limb([(view["hips"][side], view["hip_y"]), knee, cuff], [13, 12, 10], PANTS["near" if is_front else "far"])
    leg.alpha_composite(shade(boot, 1.0 if is_front else 0.85), (round(cuff[0] - boot.width / 2), round(cuff[1] - 4)))
    return leg


def straight_frames(sheet, direction):
    view = STRAIGHT[direction]
    body = straight_torso(sheet, view)
    frames = []
    for step in range(STEPS):
        keys = [LEG_KEYS[(step + 4) % STEPS], LEG_KEYS[step]]
        # Kaki yang lebih dekat ke kamera digambar belakangan.
        reach = [math.sin(math.radians(key[0])) + math.sin(math.radians(key[0] - key[1])) for key in keys]
        toward = 1 if view["forward"][1] > 0 else -1
        order = sorted((0, 1), key=lambda side: reach[side] * toward)
        legs = Image.new("RGBA", (FRAME, FRAME))
        for place, side in enumerate(order):
            legs.alpha_composite(straight_leg(sheet, view, side, keys[side], place == 1))
        drop = GROUND - FLIGHT[step] - lowest(legs)
        swing = math.cos((step + 0.5) / STEPS * math.tau)
        layers = [[], []]
        for side, spec in enumerate(view["arms"]):
            amount = swing if side == 1 else -swing
            source, points, pivot = spec["back"] if amount > 0 else spec["front"]
            piece = cut(cell(sheet, *source), polygon_mask(points))
            # Dari kedua ujung ayunannya lengan bertemu tergantung lurus di samping badan.
            outward = (1 if amount > 0 else -1) * (1 if side == 1 else -1)
            piece = rotate(piece, outward * (1 - abs(amount)) * STRAIGHT_SWING, pivot, spec["at"])
            layers[0 if (amount > 0) != view["behind"] else 1].append(piece)
        frame = Image.new("RGBA", (FRAME, FRAME))
        for layer in (*layers[0], legs, body, *layers[1]):
            frame.alpha_composite(layer)
        frames.append(shift(frame, 0, drop))
    return frames


def stretch(image, box, extra):
    """Memanjangkan isi `box` ke bawah sebanyak `extra` piksel (negatif = memendekkan); atasnya tetap."""
    x0, y0, x1, y1 = box
    pixels = np.array(image)
    part = pixels[y0:y1, x0:x1].copy()
    pixels[y0:y1, x0:x1] = 0
    rows = (np.arange(y1 - y0 + extra) * (y1 - y0) / (y1 - y0 + extra)).astype(int)
    pixels[y0:y0 + len(rows), x0:x1] = part[rows]
    return Image.fromarray(pixels)


def front_walk(sheet):
    """Jalan ke arah kamera. Dua gambar aslinya menoleh ke kiri dan kanan sehingga badannya mengibas; di sini
    kepala dan badan keempatnya sama, dan hanya kaki serta lengan bawahnya yang bergerak."""
    left_step = cell(sheet, 0, 5)
    right_step = left_step.copy()
    # Sepatu langkah kiri menonjol sedikit di luar kotak kakinya.
    right_step.paste((0, 0, 0, 0), (0, 190, FRAME, FRAME))
    right_step.paste(cell(sheet, 0, 7).crop(WALK_LEGS), WALK_LEGS[:2])
    frames = []
    for step, trailing, forward in ((left_step, WALK_RIGHT_LEG, 1), (right_step, WALK_LEFT_LEG, 0)):
        # Kaki belakang masih menapak, dan lengan di seberang kaki depan terayun maju (tampak lebih panjang).
        contact = stretch(step, trailing, WALK_TRAIL)
        for side, box in enumerate((WALK_LEFT_ARM, WALK_RIGHT_ARM)):
            contact = stretch(contact, box, WALK_ARM if side == forward else -WALK_ARM)
        frames += [contact, step]
    return frames


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--preview", metavar="FOLDER")
    options = parser.parse_args()
    path = SPRITES / f"{CHARACTER}_overworld_sheet.png"
    sheet = Image.open(path).convert("RGBA")
    if sheet.height != 5 * SOURCE_ROWS * FRAME:
        raise SystemExit(f"{path.name} sudah berisi siklus lari baru; buat ulang dulu dengan build_sprite_sheets.py --only {CHARACTER}")
    frames = [straight_frames(sheet, d) if d in STRAIGHT else side_frames(sheet, VIEWS[d], RUN) for d in range(5)]
    # Arah lurus tetap empat langkah; tiap gambarnya dipakai dua kali.
    back = [cell(sheet, 4, COLUMNS + column) for column in range(COLUMNS)]
    walks = [side_frames(sheet, WALK_VIEWS[d], WALK) if d in WALK_VIEWS else
             [frame for frame in (back if d else front_walk(sheet)) for _ in range(2)] for d in range(5)]
    if options.preview:
        for name, cycles in (("run", frames), ("walk", walks)):
            strip = Image.new("RGBA", (STEPS * FRAME, len(cycles) * FRAME), (120, 140, 120, 255))
            for row, cycle in enumerate(cycles):
                for column, frame in enumerate(cycle):
                    strip.alpha_composite(frame, (column * FRAME, row * FRAME))
            strip.convert("RGB").save(Path(options.preview) / f"{name}_cycle.png")
        return
    result = Image.new("RGBA", (sheet.width, 5 * ROWS * FRAME))
    for direction in range(5):
        still = sheet.crop((0, direction * SOURCE_ROWS * FRAME, sheet.width, (direction * SOURCE_ROWS + 1) * FRAME))
        result.paste(still, (0, direction * ROWS * FRAME))
        for step, frame in enumerate(walks[direction] + frames[direction]):
            result.paste(frame, (step % COLUMNS * FRAME, (direction * ROWS + 1 + step // COLUMNS) * FRAME))
    limit_colors(result).save(path, optimize=True)
    print(f"TULIS {path.name} {result.size}")


if __name__ == "__main__":
    main()
