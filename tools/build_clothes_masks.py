"""Membuat peta kain untuk sprite penjaga toko, supaya satu sprite bisa berganti warna baju di tiap kota.

Jalankan dari folder proyek (butuh Pillow dan NumPy):

    python tools/build_clothes_masks.py

Hasilnya `{sheet}_clothes.png` di samping sheet-nya (putih = kain yang berganti warna) dan warna rata-rata
kain aslinya di `clothes_base` pada `data/json/keeper_looks.json`. Warnanya diganti `character_sprite.gdshader`.
Jalankan lagi setelah sheet-nya dibuat ulang atau `looks` diganti ke sprite lain (tambahkan dulu di CLOTHES).
"""

import json
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

sys.dont_write_bytecode = True
from recolor_ch4_npcs import rgb_to_hsv  # noqa: E402

SPRITES = Path("assets/sprites")
LOOKS = Path("data/json/keeper_looks.json")
COLUMNS, ROWS = 4, 15
# Kain tiap sprite: rentang rona (derajat), saturasi dan terang terendah, dan bagian atas badan (kepala)
# yang tidak ikut. `collar` = bagian atas badan dan saturasi terendah kerah yang menempel di kepala.
CLOTHES = {
    "npc_ch3_valenport_innkeeper": {"hue": (165, 220), "sat": 0.3, "val": 0.12, "head": 0.25},
    "npc_ch3_solis_innkeeper": {"hue": (36, 58), "sat": 0.42, "val": 0.3, "head": 0.3},
    "npc_ch3_ironhollow_armorer": {"hue": (-10, 32), "sat": 0.35, "val": 0.14, "head": 0.36},
    "npc_ch3_spire_rune_seller": {"hue": (212, 315), "sat": 0.3, "val": 0.14, "head": 0.42,
                                  "collar": (0.32, 0.5)},
}


def build_mask(name: str) -> str:
    rule = CLOTHES[name]
    with Image.open(SPRITES / f"{name}_overworld_sheet.png") as sheet:
        pixels = np.asarray(sheet.convert("RGBA")).astype(float) / 255
    hue, sat, val = rgb_to_hsv(pixels[..., :3])
    low, high = rule["hue"]
    degrees = (hue * 360 - low) % 360
    mask = (pixels[..., 3] > 0.5) & (degrees <= high - low) & (sat >= rule["sat"]) & (val >= rule["val"])
    size = mask.shape[1] // COLUMNS
    for top in range(0, mask.shape[0], size):
        for left in range(0, mask.shape[1], size):
            rows = np.flatnonzero((pixels[top:top + size, left:left + size, 3] > 0.5).any(axis=1))
            head = rows[0] + int((rows[-1] - rows[0] + 1) * rule["head"])
            cut = head
            if "collar" in rule:
                share, vivid = rule["collar"]
                cut = rows[0] + int((rows[-1] - rows[0] + 1) * share)
                area = np.s_[top + cut:top + head, left:left + size]
                mask[area] &= sat[area] >= vivid
            mask[top:top + cut, left:left + size] = False
    # Bintik di dalam lipatan kain ikut kainnya, dan bintik sendirian di luar kain dibuang.
    image = Image.fromarray(mask.astype(np.uint8) * 255).filter(ImageFilter.MedianFilter(3))
    image = Image.fromarray(np.where(pixels[..., 3] > 0.5, np.asarray(image), 0).astype(np.uint8))
    image.save(SPRITES / f"{name}_overworld_sheet_clothes.png", optimize=True)
    color = np.median(pixels[np.asarray(image) > 0][:, :3], axis=0)
    return "#%02x%02x%02x" % tuple((color * 255).round().astype(int))


def main() -> None:
    table = json.loads(LOOKS.read_text(encoding="utf-8"))
    for facility, look in table["looks"].items():
        look["clothes_base"] = build_mask(look["npc_id"])
        print(f"BUAT   {look['npc_id']}_overworld_sheet_clothes.png ({facility}, {look['clothes_base']})")
    LOOKS.write_text(json.dumps(table, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
