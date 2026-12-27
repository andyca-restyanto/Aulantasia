"""Menyusun arah samping dan belakang dari gambar arah depan untuk tokoh yang gambar arah lainnya belum
ada, supaya ia tetap terlihat menoleh saat diajak bicara.

Tiap baris gambar digeser seperti tabung yang berputar: tengahnya bergerak ke samping, tepinya tetap,
jadi garis luarnya utuh. Wajah (kedua mata beserta tepinya) digeser utuh tanpa dijepit; hanya rambut di
kiri dan kanannya yang menyempit atau melebar, jadi tampak sampingnya pun masih tiga perempat. Punggungnya adalah gambar depan yang wajahnya diganti rambut dan dadanya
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

# Geseran wajah (bagian dari setengah lebar kepala) dan badan (0 = lurus, 1 = sampai ke tepi), lalu
# lebar badan dibanding tampak depannya.
TURNS = {
    "frontleft": (0.18, 0.20, 0.95),
    "left": (0.34, 0.40, 0.82),
}
BACK_LEFT = (-0.30, -0.22, 0.94)
# Kepala dihitung sampai sekian kali setengah lebarnya; tas dan sanggul di luarnya tidak ikut digeser.
HEAD_REACH = 1.15
# Jarak wajah dari sudut luar mata, dan sisa rambut di sisi jauhnya, dalam piksel frame 256.
FACE_MARGIN = 5
FAR_HAIR = 5
FOREHEAD = 24
# Warna rambut dan baju belakang untuk yang warnanya tertukar dengan helm, tusuk konde, atau tas di gambar depannya.
BACK_COLORS = {
    "npc_ch5_deep_miner_overworld_sheet": ("#d9ad5d", "#96682c"),
    "npc_ch5_palm_diver_overworld_sheet": ("#24222a", "#333a44"),
    "npc_ch5_palm_shipwright_overworld_sheet": ("#c4934a", "#8f5f26"),
}


def parse_color(code: str) -> tuple[int, ...]:
    return tuple(bytes.fromhex(code.lstrip("#")))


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


def build_back(frame: np.ndarray, eye_y: int, chin_y: int, skin: tuple[int, int, int],
               colors: tuple[str, str] | None = None) -> np.ndarray:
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
    # Warna belakang kepala = pelipis dan rambut di atas dahi. Baris di bawah mata tidak dipakai karena
    # berisi telinga dan pipi. Kulit hanya dipakai bila hampir tidak ada warna lain (botak).
    temple = inner & (np.abs(u) < 1.0) & (ys < eye_y) & (ys > hairline - 14 * scale)
    temple &= (np.abs(u) > 0.66) | (ys < hairline)
    # Kulit yang teduh warnanya sama, hanya lebih gelap.
    hair = temple & ~is_like(np.clip(rgb.astype(int) * 2, 0, 255), skin, 0.11) & ~is_like(rgb, skin, 0.11)
    if hair.sum() > temple.sum() * 0.3:
        temple = hair
    if not temple.any():
        temple = inner & (ys < eye_y)
    # Garis gelap antar helai tidak ikut dihitung.
    bright = temple & (luma >= np.percentile(luma[temple], 45))
    tone = np.array(parse_color(colors[0])) if colors else np.median(rgb[bright], axis=0)
    # Belakang kepala: bulat, turun sedikit melewati dagu.
    first = hairline - 3 * scale
    middle = (first + chin_y) / 2
    half = (chin_y - first) / 2 + 3 * scale
    v = (ys - middle) / half
    limit = np.where(v < 0, 0.93, 0.93 * np.sqrt(np.clip(1 - np.clip(v, 0, 1) ** 2.6, 0, 1)))
    column = np.floor(xs / max(1, round(2 * scale))).astype(int)
    # Tepi atasnya bergerigi seperti ujung helai, supaya tidak tampak seperti papan.
    ragged = np.array([0, 5, 2, 8, 3, 6, 1, 7, 4])[(column * 5 + column // 4) % 9] * scale
    area = solid & (np.abs(u) < limit) & (ys >= first - ragged) & (v <= 1)
    strand = np.array([1.0, 0.95, 1.0, 1.04, 0.97, 1.0, 0.92])[(column * 3 + column // 5) % 7]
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
    if colors:
        cloth = np.array(parse_color(colors[1]))
    for y in rows:
        if not colors and np.abs(tones[y] - cloth).sum() > 110 and y > chin_y + (waist - chin_y) * 0.35:
            continue
        near = cloth
        cover = (np.abs(xs[y] - cx) < widths[y] * 0.47) & solid[y] & ~area[y]
        fall = 1 - 0.16 * (np.abs(xs[y] - cx) / (widths[y] * 0.47)) ** 2
        out[y, cover, :3] = np.clip(near * (np.round(fall * 24) / 24)[cover][:, None], 0, 255)
    return out


def shift(u: np.ndarray, amount: float) -> np.ndarray:
    """Tengah tabung pindah ke `-amount`; kedua tepinya tetap."""
    return np.where(u < -amount, (u + amount) / (1 - amount), (u + amount) / (1 + amount))


def get_face(eyes: list, scale: float) -> tuple[float, float]:
    """Tepi kiri dan kanan wajah yang tidak boleh dijepit."""
    return (min(box[0] for box in eyes) - FACE_MARGIN * scale,
            max(box[0] + box[2] for box in eyes) + FACE_MARGIN * scale)


def smooth(values: np.ndarray, reach: int) -> np.ndarray:
    padded = np.pad(values, reach, mode="edge")
    return np.convolve(padded, np.ones(2 * reach + 1) / (2 * reach + 1), mode="valid")


def map_head(solid: np.ndarray, face: tuple[float, float] | None, eye_y: int, chin_y: int,
             amount: float) -> np.ndarray:
    """Kolom asal tiap piksel kepala, untuk semua baris. `face` kosong = belakang kepala."""
    size = solid.shape[0]
    scale = size / 256
    cx, head = get_axis(solid, eye_y, chin_y)
    rows = np.flatnonzero(solid.any(axis=1))
    xs = np.arange(size, dtype=float)
    lefts, rights = np.full(size, cx - head), np.full(size, cx + head)
    for y in rows:
        span = np.flatnonzero(solid[y])
        lefts[y] = max(span[0], cx - head * HEAD_REACH)
        rights[y] = min(span[-1], cx + head * HEAD_REACH)
    out = np.tile(xs, (size, 1))
    if face is None:
        for y in rows:
            center, reach = (lefts[y] + rights[y]) / 2, max(1.0, (rights[y] - lefts[y]) / 2)
            u = (xs - center) / reach
            out[y] = np.where(np.abs(u) <= 1, center + shift(np.clip(u, -1, 1), amount) * reach, xs)
        return out
    # Baris yang sempit (dagu) punya sedikit tempat; geserannya dihaluskan supaya wajah tidak robek.
    room = np.clip(face[0] - lefts - FAR_HAIR * scale, 0, amount * head)
    top = int(rows[0])
    wide = room[eye_y - round(6 * scale):eye_y + round(6 * scale)]
    room[eye_y:chin_y + round(8 * scale)] = np.median(wide)
    room[top:] = smooth(room[top:], max(1, round(7 * scale)))
    for y in rows:
        moved = room[y]
        near = min(face[0], cx - 1)
        far = max(face[1], cx + 1)
        # Di baris yang lebih sempit dari wajahnya, tepi jauhnya tertutup garis luar.
        points = [(lefts[y], lefts[y]), (max(near - moved, lefts[y] + 1), near),
                  (far - moved, far), (max(rights[y], far + 1), max(rights[y], far + 1))]
        target, source = zip(*points)
        if near < lefts[y] + 1:
            target, source = (lefts[y], far - moved, max(rights[y], far + 1)), (
                lefts[y], far, max(rights[y], far + 1))
        out[y] = np.where((xs > lefts[y]) & (xs < rights[y]), np.interp(xs, target, source), xs)
    return out


def turn(frame: np.ndarray, eye_y: int, chin_y: int, settings: tuple,
         face: tuple[float, float] | None) -> np.ndarray:
    head_shift, body_shift, body_width = settings
    out = np.zeros_like(frame)
    solid = frame[..., 3] > 127
    cx, _head = get_axis(solid, eye_y, chin_y)
    head_source = map_head(solid, face, eye_y, chin_y, head_shift)
    scale = frame.shape[0] / 256
    xs = np.arange(frame.shape[1])
    # Leher: geseran kepala berpindah halus ke geseran badan.
    neck = 8 * scale
    rows = np.flatnonzero(solid.any(axis=1))
    hips = chin_y + (int(rows[-1]) - chin_y) * 0.72
    for y in rows:
        blend = float(np.clip((y - chin_y + neck / 2) / neck, 0, 1))
        # Kaki tidak ikut digeser, supaya salah satunya tidak menipis.
        amount = body_shift * float(np.clip((hips - y) / neck, 0, 1))
        width = 1 + (body_width - 1) * blend
        span = np.flatnonzero(solid[y])
        left, right = cx + (span[0] - cx) * width, cx + (span[-1] - cx) * width
        center, radius = (left + right) / 2, max(1.0, (right - left) / 2)
        u = (xs - center) / radius
        inside = np.abs(u) <= 1.0
        middle, reach = (span[0] + span[-1]) / 2, (span[-1] - span[0]) / 2
        body_source = middle + shift(np.clip(u, -1, 1), amount) * reach
        source = head_source[y] * (1 - blend) + body_source * blend
        source = np.clip(np.round(source).astype(int), 0, frame.shape[1] - 1)
        out[y, inside] = frame[y, source[inside]]
    return out


def build_directions(frame: np.ndarray, eye_y: int, chin_y: int, skin: tuple[int, int, int],
                     face: tuple[float, float], colors: tuple[str, str] | None = None) -> dict[str, np.ndarray]:
    back = build_back(frame, eye_y, chin_y, skin, colors)
    return {
        "frontleft": turn(frame, eye_y, chin_y, TURNS["frontleft"], face),
        "left": turn(frame, eye_y, chin_y, TURNS["left"], face),
        "backleft": turn(back, eye_y, chin_y, BACK_LEFT, None),
        "back": back,
    }


def turn_eyes(frame: np.ndarray, boxes: list, chin_y: int, direction: str) -> list:
    """Kotak mata arah depan dipindah ke tampak `direction` (kunci `TURNS`)."""
    solid = frame[..., 3] > 127
    eye_y = boxes[0][1] + boxes[0][3] // 2
    face = get_face(boxes, frame.shape[0] / 256)
    row = map_head(solid, face, eye_y, chin_y, TURNS[direction][0])[eye_y]
    moved = []
    for x, y, wide, tall in boxes:
        left = 2 * round(int(np.argmin(np.abs(row - x))) / 2)
        moved.append([left, y, wide, tall])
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
    skin = parse_color(entry["skin"])
    face = get_face(eyes, size / 256)
    eye_y, chin_y = eyes[0][1] + eyes[0][3] // 2, entry["chins"][0]
    stand_top = find_head_row(pixels[:size, :size, 3] > 127)
    for row in range(ROWS_PER_DIRECTION):
        for column in range(COLUMNS):
            box = np.s_[row * size:(row + 1) * size, column * size:(column + 1) * size]
            frame = pixels[box].copy()
            # Kepala naik turun saat melangkah.
            drop = find_head_row(frame[..., 3] > 127) - stand_top
            turned = build_directions(frame, eye_y + drop, chin_y + drop, skin, face, BACK_COLORS.get(name))
            for index, direction in enumerate(("frontleft", "left", "backleft", "back"), 1):
                top = (index * ROWS_PER_DIRECTION + row) * size
                pixels[top:top + size, column * size:(column + 1) * size] = turned[direction]
    return Image.fromarray(pixels)
