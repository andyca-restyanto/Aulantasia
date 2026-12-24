"""Membuat NPC general Chapter 4 dengan mewarnai ulang sheet NPC yang sudah ada (tanpa AI).

Jalankan dari folder proyek (butuh Pillow dan NumPy):

    python tools/recolor_ch4_npcs.py            # semua varian
    python tools/recolor_ch4_npcs.py --list     # daftar varian dan sumbernya
    python tools/recolor_ch4_npcs.py --only brineport

Sumbernya `{sumber}_sheet.png` (4x8) dan `{sumber}_overworld_sheet.png` (bila ada) di
assets/sprites/; hasilnya `npc_ch4_{kota}_{peran}_sheet.png` dan `_overworld_sheet.png` di
assets/sprites/ch4/npc/. Berkas sumber tidak pernah diubah.

Hasilnya deterministik: tiap kota punya palet tetap (geser rona, saturasi, kecerahan, lalu campuran
ke satu warna khas kota). Yang diwarnai ulang hanya kain dan perlengkapan; kulit, rambut gelap,
dan garis tepi dibiarkan. Alpha disalin apa adanya, piksel transparan dibuat hitam bersih, dan tidak
ada warna yang berakhir dekat hijau kunci #00FF00. Gambar sementara (`aulantasia_placeholder`
di metadata PNG) tetap ditandai.

Potret tidak ikut: NPC general tampil tanpa potret di dialog.
"""

import argparse
import os
import sys
from multiprocessing import Pool
from pathlib import Path

import numpy as np
from PIL import Image
from PIL.PngImagePlugin import PngInfo

# Tanpa ini Python meninggalkan folder __pycache__ di tools/.
sys.dont_write_bytecode = True
from build_sprite_sheets import FRAME, limit_colors  # noqa: E402

SPRITES = Path("assets/sprites")
OUTPUT = SPRITES / "ch4" / "npc"
PLACEHOLDER_MARK = "aulantasia_placeholder"

# Palet tiap kota. Rona kain ditarik ke `hue` (derajat): selisihnya dari rona rata-rata kain sumber
# dikalikan `spread` (paling jauh MAX_OFFSET), jadi warna antarbagian baju tetap berbeda tetapi semuanya bernuansa kota itu.
# Lalu saturasi dan kecerahan dikali `sat` dan `val`, dan dicampur ke `tint` sebanyak `tint_strength`.
TOWNS: dict[str, dict] = {
    "eastwatch_ford": {"name": "Eastwatch Ford", "hue": 215, "spread": 0.45, "sat": 0.75,
                       "val": 0.95, "tint": "#4E6A82", "tint_strength": 0.3},
    "oakhaven_hollow": {"name": "Oakhaven Hollow", "hue": 42, "spread": 0.4, "sat": 0.7,
                        "val": 0.82, "tint": "#6E6236", "tint_strength": 0.3},
    "brineport": {"name": "Brineport", "hue": 200, "spread": 0.35, "sat": 0.85, "val": 0.9,
                  "tint": "#2C5A66", "tint_strength": 0.3},
    "howlfen": {"name": "Howlfen", "hue": 265, "spread": 0.35, "sat": 0.65, "val": 0.85,
                "tint": "#5A4E72", "tint_strength": 0.3},
    "burrowdeep": {"name": "Burrowdeep", "hue": 12, "spread": 0.35, "sat": 1.15, "val": 0.68,
                   "tint": "#6E3A22", "tint_strength": 0.3},
    "sunscar_terrace": {"name": "Sunscar Terrace", "hue": 38, "spread": 0.3, "sat": 0.45,
                        "val": 1.25, "tint": "#F0DDB8", "tint_strength": 0.3},
    "dawnspire_bastion": {"name": "Dawnspire Bastion", "hue": 355, "spread": 0.4, "sat": 0.95,
                          "val": 1.0, "tint": "#B8452E", "tint_strength": 0.3},
}

# (kota, peran, sumber). Sumbernya NPC general, bukan penjaga toko atau tokoh bernama dari Timur,
# dan bukan sheet pinjaman rekrutan Chapter 4 dari kota yang sama (supaya tidak tampak kembar).
VARIANTS: list[tuple[str, str, str]] = [
    ("eastwatch_ford", "villager", "npc_central_villager"),
    ("eastwatch_ford", "raftman", "npc_fisherman"),
    ("eastwatch_ford", "toll_guard", "npc_gate_guard"),
    ("oakhaven_hollow", "villager", "npc_farmer"),
    ("oakhaven_hollow", "child", "npc_village_child"),
    ("oakhaven_hollow", "inspector_guard", "npc_dock_guard"),
    ("brineport", "dock_worker", "npc_fisherman"),
    ("brineport", "guild_guard", "npc_dock_guard"),
    ("brineport", "servant", "npc_misstown_grocer"),
    ("brineport", "refugee", "npc_frostgate_refugee"),
    ("howlfen", "villager", "npc_ch4_lycan_citizen"),
    ("howlfen", "elder", "npc_ch4_lycan_citizen"),
    ("howlfen", "siege_soldier", "npc_gate_guard"),
    # Howlfen hanya dihuni Lycanthrope: penjaga fasilitas dan penghuni rumah memakai tubuh warga
    # Lycanthrope (laki-laki) atau Induk Kawanan (perempuan), masing-masing dengan palet sendiri di
    # VARIANT_PALETTES supaya tidak kembar dengan warga lain sekotanya.
    ("howlfen", "innkeeper", "npc_ch4_howlfen_packmother"),
    ("howlfen", "item_seller", "npc_ch4_lycan_citizen"),
    ("howlfen", "moonwatcher", "npc_ch4_howlfen_packmother"),
    ("howlfen", "reedcutter", "npc_ch4_lycan_citizen"),
    ("howlfen", "drummer", "npc_ch4_lycan_citizen"),
    ("howlfen", "frogcatcher", "npc_ch4_lycan_citizen"),
    ("burrowdeep", "villager", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "merchant", "npc_ch4_kobold_citizen"),
    # Burrowdeep hanya dihuni Kobold: semua peran memakai tubuh warga Kobold dengan warna baju dan sisik
    # sendiri di VARIANT_PALETTES (bukan sprite Skrit atau Corvina, supaya tidak kembar).
    ("burrowdeep", "miner", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "foreman", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "laborer", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "item_seller", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "rune_seller", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "tallyclerk", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "blaster", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "goggler", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "lampwright", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "tunnelcook", "npc_ch4_kobold_citizen"),
    # Pemeran cerita kota (`ch4_town_*`); semuanya punya palet sendiri di VARIANT_PALETTES.
    ("howlfen", "fenris", "npc_ch4_lycan_citizen"),
    ("howlfen", "cub_girl", "npc_ch4_howlfen_packmother"),
    ("howlfen", "cub_boy", "npc_ch4_lycan_citizen"),
    ("burrowdeep", "skitter", "npc_ch4_kobold_citizen"),
    ("burrowdeep", "tusk_ear", "npc_ch4_kobold_citizen"),
    ("sunscar_terrace", "villager", "npc_farmer"),
    ("sunscar_terrace", "servant", "npc_ishwara_tailor"),
    ("sunscar_terrace", "salt_worker", "npc_miner"),
    ("dawnspire_bastion", "citizen", "npc_central_villager"),
    ("dawnspire_bastion", "guard", "npc_aethelgard_commander"),
    ("dawnspire_bastion", "servant", "npc_aethelgard_grocer"),
]
# Palet sendiri untuk satu varian (mengganti sebagian palet kotanya); varian tanpa entri di sini
# memakai palet kota ditambah geser rona SECOND_VARIANT_HUE.
VARIANT_PALETTES: dict[str, dict] = {
    "npc_ch4_howlfen_innkeeper": {"hue": 330, "sat": 0.75, "val": 1.0, "tint": "#6A3A56", "tint_strength": 0.25},
    "npc_ch4_howlfen_item_seller": {"hue": 40, "sat": 0.8, "val": 0.95, "tint": "#6E5A30", "tint_strength": 0.2},
    "npc_ch4_howlfen_moonwatcher": {"hue": 225, "sat": 0.45, "val": 1.1, "tint": "#8A94B8", "tint_strength": 0.3},
    "npc_ch4_howlfen_reedcutter": {"hue": 185, "sat": 0.7, "val": 0.9, "tint": "#2E5A5E", "tint_strength": 0.25},
    "npc_ch4_howlfen_drummer": {"hue": 355, "sat": 0.9, "val": 0.85, "tint": "#7A2A2A", "tint_strength": 0.25},
    "npc_ch4_howlfen_frogcatcher": {"hue": 60, "sat": 0.6, "val": 1.0, "tint": "#6A6A3A", "tint_strength": 0.2},
    "npc_ch4_howlfen_fenris": {"hue": 220, "sat": 0.2, "val": 1.3, "tint": "#D8DCE4", "tint_strength": 0.45},
    "npc_ch4_howlfen_cub_girl": {"hue": 345, "sat": 0.9, "val": 1.1, "tint": "#C87A94", "tint_strength": 0.35},
    "npc_ch4_howlfen_cub_boy": {"hue": 200, "sat": 0.9, "val": 1.05, "tint": "#5A9AB0", "tint_strength": 0.35},
    # `scale_*` (hanya sumber di SCALED_SOURCES): geser rona, saturasi, dan kecerahan sisik.
    "npc_ch4_burrowdeep_skitter": {"hue": 325, "sat": 2.4, "val": 1.0, "tint": "#D86A9A", "tint_strength": 0.45,
        "scale_hue": 14, "scale_sat": 0.9, "scale_val": 1.08},
    "npc_ch4_burrowdeep_tusk_ear": {"hue": 210, "sat": 0.3, "val": 0.9, "tint": "#9A9AA2", "tint_strength": 0.45,
        "scale_hue": -4, "scale_sat": 0.45, "scale_val": 0.9},
    "npc_ch4_burrowdeep_villager": {"hue": 28, "sat": 1.6, "val": 0.8, "tint": "#7A5230", "tint_strength": 0.3,
        "scale_hue": 0, "scale_sat": 1, "scale_val": 0.96},
    "npc_ch4_burrowdeep_merchant": {"hue": 345, "sat": 2.2, "val": 0.8, "tint": "#8A3A44", "tint_strength": 0.35,
        "scale_hue": 6, "scale_sat": 0.95, "scale_val": 1.04},
    "npc_ch4_burrowdeep_miner": {"hue": 212, "sat": 1.9, "val": 0.72, "tint": "#3E5A78", "tint_strength": 0.35,
        "scale_hue": -6, "scale_sat": 0.9, "scale_val": 0.86},
    "npc_ch4_burrowdeep_foreman": {"hue": 8, "sat": 2.6, "val": 0.72, "tint": "#8A2E22", "tint_strength": 0.4,
        "scale_hue": -10, "scale_sat": 0.8, "scale_val": 0.74},
    "npc_ch4_burrowdeep_laborer": {"hue": 30, "sat": 0.9, "val": 0.5, "tint": "#4A3A2C", "tint_strength": 0.35,
        "scale_hue": -4, "scale_sat": 1.05, "scale_val": 0.8},
    "npc_ch4_burrowdeep_item_seller": {"hue": 48, "sat": 2.4, "val": 0.95, "tint": "#B08A34", "tint_strength": 0.35,
        "scale_hue": 10, "scale_sat": 0.85, "scale_val": 1.05},
    "npc_ch4_burrowdeep_rune_seller": {"hue": 275, "sat": 1.9, "val": 0.85, "tint": "#6A4A8E", "tint_strength": 0.4,
        "scale_hue": -8, "scale_sat": 0.75, "scale_val": 0.98},
    "npc_ch4_burrowdeep_tallyclerk": {"hue": 180, "sat": 1.9, "val": 0.8, "tint": "#2E6A6E", "tint_strength": 0.4,
        "scale_hue": 12, "scale_sat": 0.65, "scale_val": 0.92},
    "npc_ch4_burrowdeep_blaster": {"hue": 20, "sat": 3.0, "val": 0.95, "tint": "#C0622A", "tint_strength": 0.4,
        "scale_hue": -12, "scale_sat": 0.7, "scale_val": 0.66},
    "npc_ch4_burrowdeep_goggler": {"hue": 228, "sat": 1.8, "val": 0.62, "tint": "#34406E", "tint_strength": 0.4,
        "scale_hue": 8, "scale_sat": 0.8, "scale_val": 0.88},
    "npc_ch4_burrowdeep_lampwright": {"hue": 52, "sat": 2.0, "val": 1.1, "tint": "#D8C070", "tint_strength": 0.35,
        "scale_hue": 4, "scale_sat": 0.7, "scale_val": 1.08},
    "npc_ch4_burrowdeep_tunnelcook": {"hue": 35, "sat": 0.35, "val": 1.25, "tint": "#E8E0D0", "tint_strength": 0.4,
        "scale_hue": -2, "scale_sat": 1, "scale_val": 0.92},
}
# Varian kedua dari sumber yang sama di satu kota dibedakan dengan geser rona tambahan.
SECOND_VARIANT_HUE = 25
SECOND_VARIANT_VAL = 0.88

# Kulit (rona jingga, saturasi sedang) dan warna yang hampir abu-abu tidak diwarnai ulang.
SKIN_HUE = (8 / 360, 38 / 360)
SKIN_SAT = (0.16, 0.55)
SKIN_VAL = 0.45
MIN_SATURATION = 0.16
# Sumber bersisik: sisik jingganya jenuh sedangkan bajunya krem pucat, kebalikan dari kulit manusia. Sisik
# dikenali dari rona dan saturasi di seluruh badan (kepala, lengan, ekor), jadi warnanya selalu serasi.
SCALED_SOURCES = {"npc_ch4_kobold_citizen"}
SCALE_HUE = (8 / 360, 40 / 360)
SCALE_SAT = 0.52
SCALED_CLOTH_SAT = 0.06
# Garis tepi gelap dan cakar kaki (bagian terbawah siluet) sumber bersisik tidak ikut diwarnai.
SCALED_OUTLINE_VAL = 0.2
FEET_SHARE = 0.07
# Hasil di dekat hijau kunci dilunakkan supaya tidak terhapus build_sprite_sheets / TextureFallback.
KEY_HUE = (85 / 360, 155 / 360)
KEY_SAT = 0.55
SAFE_SAT = 0.4
# Rona kain paling jauh sekian dari rona khas kota.
MAX_OFFSET = 40 / 360
# Kepala (bagian atas siluet tiap frame) tidak diwarnai ulang, supaya wajah, kulit gelap, dan rambut
# tetap sama dengan sumbernya.
COLUMNS = 4
HEAD_SHARE = 0.4


def hex_to_rgb(value: str) -> np.ndarray:
    value = value.lstrip("#")
    return np.array([int(value[index:index + 2], 16) / 255 for index in (0, 2, 4)])


def rgb_to_hsv(rgb: np.ndarray) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    red, green, blue = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    high = rgb.max(axis=-1)
    low = rgb.min(axis=-1)
    span = high - low
    safe = np.where(span == 0, 1, span)
    hue = np.select(
        [span == 0, high == red, high == green],
        [0.0, ((green - blue) / safe) % 6, (blue - red) / safe + 2],
        (red - green) / safe + 4) / 6
    sat = np.where(high == 0, 0, span / np.where(high == 0, 1, high))
    return hue % 1.0, sat, high


def hsv_to_rgb(hsv: tuple[np.ndarray, np.ndarray, np.ndarray]) -> np.ndarray:
    hue, sat, val = hsv
    sector = np.floor(hue * 6).astype(int) % 6
    fraction = hue * 6 - np.floor(hue * 6)
    p = val * (1 - sat)
    q = val * (1 - sat * fraction)
    t = val * (1 - sat * (1 - fraction))
    choices = [(val, t, p), (q, val, p), (p, val, t), (p, q, val), (t, p, val), (val, p, q)]
    channels = [np.choose(sector, [choice[index] for choice in choices]) for index in range(3)]
    return np.stack(channels, axis=-1)


def head_mask(alpha: np.ndarray) -> np.ndarray:
    """True di bagian kepala tiap frame."""
    size = alpha.shape[1] // COLUMNS
    mask = np.zeros(alpha.shape, dtype=bool)
    for top in range(0, alpha.shape[0], size):
        for left in range(0, alpha.shape[1], size):
            rows = np.nonzero(alpha[top:top + size, left:left + size].max(axis=1) > 0)[0]
            if rows.size:
                head_end = rows[0] + int((rows[-1] - rows[0] + 1) * HEAD_SHARE)
                mask[top + rows[0]:top + head_end, left:left + size] = True
    return mask


def feet_mask(alpha: np.ndarray) -> np.ndarray:
    """True di telapak kaki tiap frame."""
    size = alpha.shape[1] // COLUMNS
    mask = np.zeros(alpha.shape, dtype=bool)
    for top in range(0, alpha.shape[0], size):
        for left in range(0, alpha.shape[1], size):
            rows = np.nonzero(alpha[top:top + size, left:left + size].max(axis=1) > 0)[0]
            if rows.size:
                feet_start = rows[-1] + 1 - int((rows[-1] - rows[0] + 1) * FEET_SHARE)
                mask[top + feet_start:top + rows[-1] + 1, left:left + size] = True
    return mask


def recolor(image: Image.Image, palette: dict, extra_hue: float = 0.0,
            extra_val: float = 1.0, has_scales: bool = False) -> tuple[Image.Image, int]:
    """Mengembalikan gambar baru dan jumlah piksel yang dilunakkan dari dekat hijau kunci."""
    rgba = np.asarray(image.convert("RGBA")).astype(float) / 255
    rgb, alpha = rgba[..., :3], rgba[..., 3]
    hue, sat, val = rgb_to_hsv(rgb)
    skin = ((hue >= SKIN_HUE[0]) & (hue <= SKIN_HUE[1]) & (sat >= SKIN_SAT[0])
            & (sat <= SKIN_SAT[1]) & (val >= SKIN_VAL))
    cloth = (alpha > 0) & (sat >= MIN_SATURATION) & ~skin & ~head_mask(alpha)
    scales = np.zeros(alpha.shape, dtype=bool)
    if has_scales:
        scales = ((alpha > 0) & (sat >= SCALE_SAT) & (hue >= SCALE_HUE[0]) & (hue <= SCALE_HUE[1]))
        cloth = (alpha > 0) & (sat >= SCALED_CLOTH_SAT) & (val >= SCALED_OUTLINE_VAL) & ~scales
        cloth &= ~head_mask(alpha) & ~feet_mask(alpha)
    # Rona rata-rata kain (rata-rata melingkar, berbobot saturasi).
    weight = np.where(cloth, sat, 0)
    angle = hue * 2 * np.pi
    mean = np.arctan2((np.sin(angle) * weight).sum(), (np.cos(angle) * weight).sum()) / (2 * np.pi)
    offset = ((hue - mean + 0.5) % 1.0) - 0.5
    target = (palette["hue"] + extra_hue) / 360
    new_hue = np.where(
        cloth, (target + np.clip(offset * palette["spread"], -MAX_OFFSET, MAX_OFFSET)) % 1.0, hue)
    new_sat = np.where(cloth, np.clip(sat * palette["sat"], 0, 1), sat)
    new_val = np.where(cloth, np.clip(val * palette["val"] * extra_val, 0, 1), val)
    new_hue = np.where(scales, (hue + palette.get("scale_hue", 0) / 360) % 1.0, new_hue)
    new_sat = np.where(scales, np.clip(sat * palette.get("scale_sat", 1), 0, 1), new_sat)
    new_val = np.where(scales, np.clip(val * palette.get("scale_val", 1), 0, 1), new_val)
    near_key = cloth & (new_hue >= KEY_HUE[0]) & (new_hue <= KEY_HUE[1]) & (new_sat > KEY_SAT)
    new_sat = np.where(near_key, SAFE_SAT, new_sat)
    shifted = hsv_to_rgb((new_hue, new_sat, new_val))
    # Campuran ke warna khas kota, sebanding dengan kecerahan aslinya supaya bayangan tetap ada.
    tint = hex_to_rgb(palette["tint"]) * new_val[..., None] / max(hex_to_rgb(palette["tint"]).max(), 1e-3)
    strength = palette["tint_strength"]
    mixed = np.where(cloth[..., None], shifted * (1 - strength) + np.clip(tint, 0, 1) * strength, rgb)
    mixed = np.where(scales[..., None], shifted, mixed)
    mixed = np.where((alpha > 0)[..., None], mixed, 0.0)
    out = np.concatenate([np.clip(mixed, 0, 1), alpha[..., None]], axis=-1)
    result = Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA")
    # Alpha harus tetap sama persis dengan sumbernya.
    assert np.array_equal(np.asarray(result)[..., 3], np.asarray(image.convert("RGBA"))[..., 3])
    return result, int(near_key.sum())


def save(image: Image.Image, path: Path, source: Image.Image, note: str) -> None:
    info = PngInfo()
    info.add_text("aulantasia_recolor", note)
    if PLACEHOLDER_MARK in source.info:
        info.add_text(PLACEHOLDER_MARK, str(source.info[PLACEHOLDER_MARK]))
    path.parent.mkdir(parents=True, exist_ok=True)
    if image.width > FRAME * COLUMNS:
        image = limit_colors(image)
    image.save(path, pnginfo=info, optimize=True)


def build_variants(only: list[str] | None) -> int:
    missing = 0
    seen: dict[tuple[str, str], int] = {}
    for town, role, source_id in VARIANTS:
        key = (town, source_id)
        order = seen.get(key, 0)
        seen[key] = order + 1
        if only and town not in only:
            continue
        target = f"npc_ch4_{town}_{role}"
        palette = TOWNS[town]
        extra_hue = SECOND_VARIANT_HUE * order
        extra_val = SECOND_VARIANT_VAL ** order
        if target in VARIANT_PALETTES:
            palette = {**palette, **VARIANT_PALETTES[target]}
            extra_hue, extra_val = 0.0, 1.0
        made = 0
        for suffix in ("sheet", "overworld_sheet"):
            source_path = SPRITES / f"{source_id}_{suffix}.png"
            if not source_path.exists():
                continue
            with Image.open(source_path) as source:
                source.load()
                result, softened = recolor(
                    source, palette, extra_hue, extra_val, source_id in SCALED_SOURCES)
                output = OUTPUT / f"{target}_{suffix}.png"
                save(result, output, source,
                     f"{source_id}_{suffix}.png, palet {town}, varian {order + 1}")
            made += 1
            note = f", {softened} piksel dijauhkan dari hijau kunci" if softened else ""
            print(f"BUAT   {output.as_posix()} (dari {source_path.name}{note})")
        if not made:
            missing += 1
            print(f"TUNGGU {target}: {source_id}_sheet.png belum ada")
    return missing


def main() -> None:
    parser = argparse.ArgumentParser(description="Mewarnai ulang NPC general untuk Chapter 4.")
    parser.add_argument("--only", nargs="+", choices=list(TOWNS), help="hanya kota ini")
    parser.add_argument("--list", action="store_true", help="tampilkan daftar varian saja")
    options = parser.parse_args()
    if not SPRITES.is_dir():
        sys.exit("Jalankan dari folder proyek (assets/sprites tidak ditemukan).")
    if options.list:
        for town, role, source_id in VARIANTS:
            print(f"npc_ch4_{town}_{role:<16} <- {source_id}")
        return
    with Pool(min(6, os.cpu_count() or 1)) as pool:
        missing = sum(pool.map(build_variants, [[town] for town in options.only or TOWNS], chunksize=1))
    if missing:
        print(f"{missing} varian menunggu sumbernya (warga ras baru dibuat lewat "
              "tools/openrouter_nanobanana3.py, lalu tools/build_sprite_sheets.py).")


if __name__ == "__main__":
    main()
