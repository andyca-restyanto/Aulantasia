"""Menyusun arah samping dan belakang dari gambar arah depan untuk tokoh yang gambar arah lainnya belum
ada, supaya ia tetap terlihat menoleh saat diajak bicara.

Tiap baris gambar digeser seperti tabung yang berputar: tengahnya bergerak ke samping, tepinya tetap,
jadi garis luarnya utuh. Punggungnya adalah gambar depan yang wajahnya diganti rambut dan dadanya
diganti warna sisi bajunya. Dipakai `build_sprite_sheets.py` dan `build_sprite_faces.py`; begitu gambar
arah yang asli ada, hasil ini tidak dipakai lagi.
"""

import json
from pathlib import Path

import numpy as np
from PIL import Image

FACES = Path(__file__).resolve().parent.parent / "data" / "json" / "sprite_faces.json"
COLUMNS = 4
ROWS_PER_DIRECTION = 3

# Geseran tengah kepala dan badan tiap arah (0 = lurus, 1 = sampai ke tepi), lalu lebar kepala dan
# badan dibanding tampak depannya.
TURNS = {
    "frontleft": (0.36, 0.24, 1.0, 0.94),
    "left": (0.64, 0.46, 0.92, 0.74),
    "backleft": (-0.30, -0.22, 1.0, 0.94),
}
# Dari sini ke belakang, kepala yang menghadap samping tertutup rambut (bagian dari setengah lebar).
SIDE_HAIR = 0.5
FOREHEAD = 24


def find_head_row(solid: np.ndarray) -> int:
    return int(np.flatnonzero(solid.any(axis=1))[0])


def get_axis(solid: np.ndarray, eye_y: int, chin_y: int) -> tuple[float, float]:
    """Tengah dan setengah lebar kepala di sekitar mata."""
    spans = [np.flatnonzero(row) for row in solid[eye_y:chin_y] if row.any()]
    center = float(np.median([(span[0] + span[-1]) / 2 for span in spans]))
    return center, float(np.median([(span[-1] - span[0] + 1) / 2 for span in spans]))


def is_like(rgb: np.ndarray, skin: tuple[int, int, int], limit: float = 0.09) -> np.ndarray:
    """Piksel berwarna kulit tokoh ini, dalam terang maupun teduh."""
    color = rgb.astype(float) + 1
    share = color / color.sum(axis=-1, keepdims=True)
    target = np.array(skin, float) + 1
    distance = np.abs(share - target / target.sum()).sum(axis=-1)
    return (distance < limit) & (color.sum(axis=-1) > target.sum() * 0.5)


def erode(solid: np.ndarray, steps: int) -> np.ndarray:
    out = solid.copy()
    for _ in range(steps):
        out[1:-1, 1:-1] = (out[1:-1, 1:-1] & out[:-2, 1:-1] & out[2:, 1:-1]
                           & out[1:-1, :-2] & out[1:-1, 2:])
    return out


def build_back(frame: np.ndarray, eye_y: int, chin_y: int, skin: tuple[int, int, int]) -> np.ndarray:
    out = frame.copy()
    solid = frame[..., 3] > 127
    rgb = frame[..., :3]
    scale = frame.shape[0] / 256
    top = find_head_row(solid)
    bottom = int(np.flatnonzero(solid.any(axis=1))[-1])
    cx, head = get_axis(solid, eye_y, chin_y)
    ys, xs = np.mgrid[0:frame.shape[0], 0:frame.shape[1]]
    u = (xs - cx) / head
    luma = rgb.astype(float) @ [0.3, 0.59, 0.11]
    skinny = is_like(rgb, skin) & solid
    hairline = eye_y
    for y in range(eye_y, max(top, eye_y - int(FOREHEAD * scale)), -1):
        if skinny[y][np.abs(u[y]) < 0.25].mean() > 0.4:
            hairline = y
    inner = erode(solid, max(1, round(3 * scale)))
    # Bayangan kulit di pelipis tidak boleh terbaca sebagai rambut cokelat.
    shaded = is_like(np.clip(rgb.astype(int) * 2, 0, 255), skin, 0.13) | is_like(rgb, skin, 0.13)
    sides = inner & ~shaded & (np.abs(u) > 0.62) & (ys > hairline) & (ys < chin_y - 4 * scale)
    crown = inner & ~shaded & (np.abs(u) < 0.8) & (ys < hairline) & (ys > hairline - 9 * scale)
    hair = sides if sides.sum() > 60 * scale * scale else crown
    if hair is sides and crown.sum() > 25 * scale * scale:
        tint = np.median(rgb[sides], axis=0)
        if is_like(tint[None], tuple(np.array(skin) * (tint.sum() / sum(skin))), 0.3)[0]:
            hair = crown
    if not hair.any():
        hair = inner & (ys < eye_y)
    # Garis gelap antar helai tidak ikut dihitung.
    bright = hair & (luma >= np.percentile(luma[hair], 40))
    tone = np.median(rgb[bright], axis=0)
    # Belakang kepala: bulat, turun sedikit melewati dagu.
    first = hairline - 3 * scale
    middle = (first + chin_y) / 2
    half = (chin_y - first) / 2 + 3 * scale
    v = (ys - middle) / half
    limit = np.where(v < 0, 0.93, 0.93 * np.sqrt(np.clip(1 - np.clip(v, 0, 1) ** 2.6, 0, 1)))
    area = solid & (np.abs(u) < limit) & (ys >= first) & (v <= 1)
    column = np.floor(xs / max(1, round(2 * scale))).astype(int)
    strand = np.array([1.0, 0.94, 1.0, 1.05, 0.97, 1.0, 0.9])[(column * 3 + column // 5) % 7]
    shade = strand * (1.02 - 0.12 * np.clip(v, -1, 1)) * (1 - 0.22 * np.clip(np.abs(u), 0, 1) ** 3)
    shade = np.where(v > 0.86, shade * 0.72, shade)
    out[area, :3] = np.clip(tone * (np.round(shade * 16) / 16)[area][:, None], 0, 255)
    # Punggung: warna sisi baju di baris yang sama, tanpa kancing, janggut, dan celemek.
    waist = chin_y + int((bottom - chin_y) * 0.68)
    tones: dict[int, np.ndarray] = {}
    widths: dict[int, float] = {}
    for y in range(chin_y - int(4 * scale), waist):
        span = np.flatnonzero(solid[y])
        if span.size == 0:
            continue
        widths[y] = max(head * 0.6, min((span[-1] - span[0]) / 2, head * 1.7))
        ring = np.abs(np.abs(xs[y] - cx) / widths[y] - 0.5) < 0.09
        ring &= solid[y] & ~skinny[y] & (luma[y] > 34)
        if ring.any():
            lit = ring & (luma[y] >= np.median(luma[y][ring]))
            tones[y] = np.median(rgb[y][lit], axis=0)
    # Warna baju = yang paling banyak barisnya; baris lain (ikat pinggang, syal) dibiarkan.
    rows = sorted(tones)
    upper = [y for y in rows if y < chin_y + (waist - chin_y) * 0.7] or rows
    main = max(upper, key=lambda y: sum(np.abs(tones[y] - tones[r]).sum() < 45 for r in upper))
    cloth = np.median([tones[r] for r in upper if np.abs(tones[main] - tones[r]).sum() < 45], axis=0)
    for y in rows:
        if np.abs(tones[y] - cloth).sum() > 110 and y > chin_y + (waist - chin_y) * 0.35:
            continue
        near = cloth
        cover = (np.abs(xs[y] - cx) < widths[y] * 0.47) & solid[y] & ~area[y]
        fall = 1 - 0.16 * (np.abs(xs[y] - cx) / (widths[y] * 0.47)) ** 2
        out[y, cover, :3] = np.clip(near * (np.round(fall * 24) / 24)[cover][:, None], 0, 255)
    return out


def shift(u: np.ndarray, amount: float) -> np.ndarray:
    """Tengah tabung pindah ke `-amount`; kedua tepinya tetap."""
    return np.where(u < -amount, (u + amount) / (1 - amount), (u + amount) / (1 + amount))


def turn(frame: np.ndarray, eye_y: int, chin_y: int, settings: tuple, back: np.ndarray | None) -> np.ndarray:
    """`back` diisi untuk tampak samping: bagian belakang kepalanya memakai rambut dari punggung."""
    head_shift, body_shift, head_width, body_width = settings
    out = np.zeros_like(frame)
    solid = frame[..., 3] > 127
    cx, head = get_axis(solid, eye_y, chin_y)
    scale = frame.shape[0] / 256
    xs = np.arange(frame.shape[1])
    # Leher: geseran kepala berpindah halus ke geseran badan.
    neck = 8 * scale
    hips = chin_y + (int(np.flatnonzero(solid.any(axis=1))[-1]) - chin_y) * 0.72
    for y in np.flatnonzero(solid.any(axis=1)):
        blend = float(np.clip((y - chin_y + neck / 2) / neck, 0, 1))
        amount = head_shift + (body_shift - head_shift) * blend
        # Kaki tidak ikut digeser, supaya salah satunya tidak menipis.
        amount *= float(np.clip((hips - y) / neck, 0, 1))
        width = head_width + (body_width - head_width) * blend
        span = np.flatnonzero(solid[y])
        # Garis tepi 2 piksel tidak ikut diregang.
        left, right = cx + (span[0] - cx) * width, cx + (span[-1] - cx) * width
        center, radius = (left + right) / 2, max(1.0, (right - left) / 2)
        u = (xs - center) / radius
        inside = np.abs(u) <= 1.0
        source_u = shift(np.clip(u, -1, 1), amount)
        middle, reach = (span[0] + span[-1]) / 2, (span[-1] - span[0]) / 2
        source = np.clip(np.round(middle + source_u * reach).astype(int), 0, frame.shape[1] - 1)
        out[y, inside] = frame[y, source[inside]]
        if back is not None and blend < 0.5:
            rear = inside & ((source - cx) / head > SIDE_HAIR) & (np.abs(u) < 0.95)
            out[y, rear] = back[y, source[rear]]
    return out


def build_directions(
        frame: np.ndarray, eye_y: int, chin_y: int, skin: tuple[int, int, int]) -> dict[str, np.ndarray]:
    back = build_back(frame, eye_y, chin_y, skin)
    return {
        "frontleft": turn(frame, eye_y, chin_y, TURNS["frontleft"], None),
        "left": turn(frame, eye_y, chin_y, TURNS["left"], back),
        "backleft": turn(back, eye_y, chin_y, TURNS["backleft"], None),
        "back": back,
    }


def turn_eyes(frame: np.ndarray, boxes: list, chin_y: int) -> list:
    """Kotak mata arah depan dipindah ke tampak tiga perempat (`frontleft`)."""
    solid = frame[..., 3] > 127
    amount, _, width, _ = TURNS["frontleft"]
    eye_y = boxes[0][1] + boxes[0][3] // 2
    cx, _head = get_axis(solid, eye_y, chin_y)
    span = np.flatnonzero(solid[eye_y])
    middle, reach = (span[0] + span[-1]) / 2, (span[-1] - span[0]) / 2
    center = cx + (middle - cx) * width

    def move(x: float) -> float:
        u = (x - middle) / reach
        return center + (u * (1 - amount if u < 0 else 1 + amount) - amount) * reach * width

    moved = []
    for x, y, wide, tall in boxes:
        left, right = 2 * round(move(x) / 2), 2 * round(move(x + wide) / 2)
        moved.append([left, y, max(2, right - left), tall])
    return moved


def fill_directions(sheet: Image.Image, name: str) -> Image.Image:
    """Mengisi baris arah lain di sheet yang semua arahnya masih gambar depan. Letak mata dan warna
    kulitnya dari sprite_faces.json; sheet tanpa catatan wajah dibiarkan apa adanya."""
    entry = json.loads(FACES.read_text(encoding="utf-8")).get(name, {})
    eyes = entry.get("eyes", {}).get("0")
    if not eyes or "skin" not in entry:
        return sheet
    pixels = np.array(sheet.convert("RGBA"))
    size = sheet.width // COLUMNS
    skin = tuple(bytes.fromhex(entry["skin"].lstrip("#")))
    eye_y, chin_y = eyes[0][1] + eyes[0][3] // 2, entry["chins"][0]
    stand_top = find_head_row(pixels[:size, :size, 3] > 127)
    for row in range(ROWS_PER_DIRECTION):
        for column in range(COLUMNS):
            box = np.s_[row * size:(row + 1) * size, column * size:(column + 1) * size]
            frame = pixels[box].copy()
            # Kepala naik turun saat melangkah.
            drop = find_head_row(frame[..., 3] > 127) - stand_top
            turned = build_directions(frame, eye_y + drop, chin_y + drop, skin)
            for index, direction in enumerate(("frontleft", "left", "backleft", "back"), 1):
                top = (index * ROWS_PER_DIRECTION + row) * size
                pixels[top:top + size, column * size:(column + 1) * size] = turned[direction]
    return Image.fromarray(pixels)
