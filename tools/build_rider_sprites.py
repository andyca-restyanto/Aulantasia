"""Membuat sheet penunggang kuda (`assets/sprites/prop_rider_{vaelen,zepharion}.png`), dimainkan
`scripts/world/MountedRider.gd`.

Kudanya kelas `Horse` milik `build_horse_sprites.py`. Badan penunggangnya diambil dari sheet karakternya
sendiri sampai pinggang, lalu didudukkan di pelana: bagian kuda yang lebih dekat ke kamera (leher,
kepala) menutupinya, dan kakinya dirender bersama kuda. Ubah bentuknya di sini, bukan di PNG-nya.
Jalankan: `python tools/build_rider_sprites.py`

Baris sheet = arah di DIRECTIONS milik `animal_sprites.py`. Kolomnya: berdiri, menengok turun,
enam frame berpacu, lalu dua frame mengangkat kaki depan.
"""
from concurrent.futures import ProcessPoolExecutor

import numpy as np
from PIL import Image

import animal_sprites as base
import build_horse_sprites as horse
from animal_sprites import COAT, HAIR, LEATHER, OUT, blend, chain, cone

TROUSERS, BOOT = 5, 6
# Skalanya sama dengan kuda lain; frame-nya lebih besar karena ada penunggangnya.
base.FRAME = (320, 320)
base.ORIGIN_ROW = 340
base.CANVAS_HEIGHT = 432
GALLOP_FRAMES = 6
GALLOP_REACH = 0.25
GALLOP_STANCE = 0.34
# Urutan tapak saat berpacu: dua kaki belakang, dua kaki depan, lalu melayang.
GALLOP_PHASES = [0.0, 0.50, 0.12, 0.62]
REAR_PIVOT = np.array([-0.42, 0.05, 0.0])
# Titik duduk di pelana.
SEAT = (-0.01, 0.985, 0.0)
CELL = 128

base.RAMPS["vaelen"] = {
    **base.RAMPS["brown"],
    TROUSERS: ["#5d4f38", "#7d6b4d", "#9c8863", "#b8a47c", "#cebb94"],
    BOOT: ["#1f120b", "#301d12", "#45291a", "#5b3823", "#71482e"],
}
horse.LEGS["vaelen"] = horse.LEGS["brown"]
horse.STAR["vaelen"] = horse.STAR["brown"]
base.OUTLINE["vaelen"] = "#1a0d08"
base.RAMPS["zepharion"] = {
    # Kuda perang hitam: bentuknya sama, hanya warnanya yang lain.
    COAT: ["#15141b", "#21202a", "#302f3b", "#42414f", "#585766"],
    HAIR: ["#0d0c11", "#16151c", "#211f29", "#2d2b37", "#3b3946"],
    LEATHER: ["#2a1638", "#3b2150", "#4f2f69", "#654083", "#7d559c"],
    TROUSERS: ["#282c35", "#3c424d", "#565d69", "#767e8a", "#9aa2ac"],
    BOOT: ["#282c35", "#3c424d", "#565d69", "#767e8a", "#9aa2ac"],
}
base.OUTLINE["zepharion"] = "#08070b"
horse.EXPOSURE.update({"vaelen": horse.EXPOSURE["brown"], "zepharion": 0.48})
horse.MUZZLE["zepharion"] = ["#121117", "#1c1b23", "#282731", "#363541", "#474653"]

# Sheet badan penunggang. `cells` = sel (kolom, baris) tiap arah kuda; gambar yang menghadap kiri
# dicerminkan. `hip` = baris piksel yang duduk di pelana. `shaft` = kolom gagang tombak (sebelum
# dicerminkan) yang diteruskan sampai `shaft_row`.
RIDERS = {
    "vaelen": {
        "sheet": "npc_vaelen_rider_overworld_sheet.png", "hip": 84,
        "cells": [(0, 6, True), (0, 3, True), (0, 0, False), (0, 9, True), (0, 12, False)],
        "shaft": [None] * 5, "shaft_row": 0,
    },
    "zepharion": {
        "sheet": "enemy_imperial_soldier_sheet.png", "hip": 92,
        "cells": [(0, 6, False), (0, 7, False), (0, 0, False), (0, 5, False), (0, 4, False)],
        "shaft": [(76, 90), (14, 34), (36, 48), (76, 92), (80, 92)], "shaft_row": 112,
    },
}
# Condong ke depan per baris di atas pinggul, menurut arah (ke kanan layar).
LEAN = [1.0, 0.6, 0.0, 0.6, 0.0]


def load_torso(name, row):
    """Badan sampai pinggang sebagai RGBA 128x128, menghadap kanan seperti kudanya."""
    rider = RIDERS[name]
    column, line, is_flipped = rider["cells"][row]
    sheet = Image.open(OUT / rider["sheet"]).convert("RGBA")
    cell = np.array(sheet.crop((
        column * CELL, line * CELL, (column + 1) * CELL, (line + 1) * CELL)))
    keep = np.zeros((CELL, CELL), bool)
    keep[:rider["hip"]] = True
    if rider["shaft"][row] is not None:
        left, right = rider["shaft"][row]
        keep[:rider["shaft_row"], left:right] = True
    cell[~keep] = 0
    return cell[:, ::-1] if is_flipped else cell


class Mount(horse.Horse):
    """`gallop` = putaran pacuan 0-1; `rear` = sudut badan terangkat (radian)."""

    def __init__(self, name, head_down=0.0, gallop=None, rear=0.0, lean=0.0, tail=0.0):
        super().__init__(True, head_down, None, tail)
        self.name = name
        self.lean = lean
        self.rear = rear
        self.lift = 0.0
        self.tilt = rear
        self.torso = None
        if gallop is not None:
            self.stream = 1.0
            # Melayang setelah kedua kaki depan lepas dari tanah.
            self.lift = 0.05 * max(0.0, np.sin((gallop - 0.30) * 2 * np.pi))
            self.tilt = 0.06 * np.sin((gallop + 0.08) * 2 * np.pi)
            self.legs = [
                (side, is_fore, *self.gallop_leg(gallop - phase))
                for (side, is_fore), phase in zip(
                    [(0.095, False), (0.095, True), (-0.095, False), (-0.095, True)], GALLOP_PHASES)]
        elif rear > 0.0:
            self.legs = [
                (0.095, False, 0.0, 0.0), (-0.095, False, 0.10, 0.0),
                (0.095, True, 0.16, 2.2), (-0.095, True, 0.06, 2.8)]

    @staticmethod
    def gallop_leg(phase):
        phase %= 1.0
        if phase < GALLOP_STANCE:
            return GALLOP_REACH * (1.0 - 2.0 * phase / GALLOP_STANCE), 0.0
        swing = (phase - GALLOP_STANCE) / (1.0 - GALLOP_STANCE)
        return -GALLOP_REACH * np.cos(np.pi * swing), 2.1 * np.sin(np.pi * swing)

    def to_body(self, point):
        p = point - REAR_PIVOT
        c, s = np.cos(self.tilt), np.sin(self.tilt)
        turned = np.stack([
            p[..., 0] * c + p[..., 1] * s, p[..., 1] * c - p[..., 0] * s, p[..., 2]], axis=-1)
        return turned + REAR_PIVOT - [0.0, self.lift, 0.0]

    def to_world(self, place):
        x, y, z = np.array(place, float) + [0.0, self.lift, 0.0] - REAR_PIVOT
        c, s = np.cos(self.tilt), np.sin(self.tilt)
        return np.array([x * c - y * s, x * s + y * c, z]) + REAR_PIVOT

    def rider_legs(self, p):
        trousers, boots = np.full(p.shape[:-1], 9.0), np.full(p.shape[:-1], 9.0)
        for side in (-1.0, 1.0):
            hip, knee = (-0.02, 0.99, side * 0.10), (0.13, 0.80, side * 0.205)
            ankle, toe = (0.05, 0.60, side * 0.215), (0.125, 0.575, side * 0.225)
            trousers = np.minimum(trousers, cone(p, hip, knee, 0.072, 0.056))
            boots = np.minimum(boots, blend(
                cone(p, (0.115, 0.765, side * 0.208), ankle, 0.055, 0.042),
                cone(p, ankle, toe, 0.040, 0.034), 0.02))
        return trousers, boots

    def all(self, p):
        body = self.to_body(p).astype(p.dtype)
        if self.rear <= 0.0:
            fields = super().all(body)
        else:
            # Kaki belakang tetap menapak di tanah; hanya pangkalnya yang ikut terangkat.
            legs = self.legs
            self.legs = [leg for leg in legs if leg[1]]
            fields = super().all(body)
            self.legs = [leg for leg in legs if not leg[1]]
            hoof = self.hoof(p)
            for side, _, shift, lift in self.legs:
                points = self.leg_points(side, False, shift, lift)
                points[0] = (self.to_world(points[0][0]), points[0][1])
                low, thick = points[1]
                points[1] = ((self.to_world(low) + np.array(low)) * 0.5, thick)
                fields[COAT] = blend(fields[COAT], chain(p, points), 0.06)
            fields[base.HOOF] = np.minimum(fields[base.HOOF], hoof)
            self.legs = legs
        return np.concatenate([fields, np.stack(self.rider_legs(body))])

    def finish(self, frame, travel, project):
        """Badan penunggang: bidang tegak di pelana, tertutup bagian kuda yang lebih dekat."""
        column, line, depth = project(self.to_world(SEAT))
        shift = int(round(column)) - CELL // 2
        hip = RIDERS[self.name]["hip"]
        rows, columns = np.nonzero(self.torso[..., 3] > 127)
        lean = np.round((hip - rows) * self.lean).astype(int)
        to_row = rows - hip + int(round(line))
        to_column = columns + shift + np.where(rows < hip, lean, 0)
        # Leher dan kepala kuda ada di depan badan; punggung dan pahanya di bawahnya.
        is_seen = travel[to_row, to_column] > depth - 0.13
        is_seen |= (rows < hip - 4) & (travel[to_row, to_column] > depth - 0.2)
        to_row, to_column = to_row[is_seen], to_column[is_seen]
        frame[to_row, to_column] = self.torso[rows[is_seen], columns[is_seen]]
        return frame


def get_poses(name, row):
    poses = [dict(), dict(head_down=0.28, tail=0.06)]
    for index in range(GALLOP_FRAMES):
        step = index / GALLOP_FRAMES
        poses.append(dict(
            head_down=0.20 + 0.07 * np.sin(step * 2 * np.pi), gallop=step,
            lean=0.22, tail=-0.10 + 0.05 * np.sin(step * 2 * np.pi)))
    poses += [dict(rear=0.30, lean=0.12), dict(rear=0.62, lean=0.30, head_down=0.08)]
    mounts = []
    for pose in poses:
        pose["lean"] = pose.get("lean", 0.0) * LEAN[row]
        mount = Mount(name, **pose)
        mount.torso = load_torso(name, row)
        mounts.append(mount)
    return mounts


def build(pool, name):
    """Seperti `base.build_sheet`, tetapi badan penunggangnya berbeda di tiap arah."""
    size = base.FRAME
    rows = [get_poses(name, row) for row in range(len(base.DIRECTIONS))]
    columns = len(rows[0])
    jobs = [(mount, *base.DIRECTIONS[row]) for row, mounts in enumerate(rows) for mount in mounts]
    frames = list(pool.map(base.render, [name] * len(jobs), *zip(*jobs)))
    sheet = np.zeros((size[1] * len(rows), size[0] * columns, 4), np.uint8)
    for row in range(len(rows)):
        line = frames[row * columns:(row + 1) * columns]
        bottom = max(np.flatnonzero(frame[..., 3].any(axis=1))[-1] + 1 for frame in line)
        top = min(np.flatnonzero(frame[..., 3].any(axis=1))[0] for frame in line)
        assert bottom - top <= size[1], f"{name}: frame kurang tinggi ({bottom - top})"
        for column, frame in enumerate(line):
            assert not frame[:, [0, -1], 3].any(), f"{name}: frame kurang lebar"
            sheet[row * size[1]:(row + 1) * size[1],
                  column * size[0]:(column + 1) * size[0]] = frame[bottom - size[1]:bottom]
    Image.fromarray(sheet, "RGBA").save(OUT / f"prop_rider_{name}.png")
    print(name, sheet.shape[1::-1], f"{columns} x {len(rows)} frame")


if __name__ == "__main__":
    with ProcessPoolExecutor() as executor:
        for rider_name in RIDERS:
            build(executor, rider_name)
