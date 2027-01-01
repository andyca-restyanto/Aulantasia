"""Membuat tekstur bendera dari gambar acuan di assets/references/ (tanpa AI).

    python tools/build_flag_textures.py

`bendera.png` (serigala jingga Zepharion) dan `bendera 2.png` (bintang pasukan pembebasan) dipotong dari tiang dan
latar putihnya, lalu dikecilkan sampai sebesar piksel sprite. Lambang serigala untuk layar kapal perang diambil dari
bendera yang sama. Setelah itu impor, lalu jalankan build_common_props.gd (flag_black, flag_liberation).
"""
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
REFERENCES = ROOT / "assets" / "references"
TEXTURES = ROOT / "assets" / "textures"
WIDTH = 288
# (acuan, hasil, kotak kainnya tanpa tiang)
FLAGS = [
    ("bendera.png", "flag_zepharion", (100, 55, 1530, 945)),
    ("bendera 2.png", "flag_liberation", (98, 50, 1530, 950)),
]
WOLF_BOX = (400, 160, 1120, 860)
COLORS = 64


def cut_background(image):
    """Hanya putih yang tersambung ke tepi gambar yang dibuang, jadi bintang putih di tengah kain tetap ada."""
    work = image.copy()
    for corner in ((0, 0), (image.width - 1, 0), (0, image.height - 1), (image.width - 1, image.height - 1),
                   (image.width // 2, 0), (image.width // 2, image.height - 1)):
        ImageDraw.floodfill(work, corner, (255, 0, 255), thresh=70)
    pixels = np.asarray(work).astype(int)
    alpha = np.where((pixels == (255, 0, 255)).all(axis=2), 0, 255).astype(np.uint8)
    # Tepinya dikikis sedikit supaya tidak tersisa garis putih.
    return Image.fromarray(alpha).filter(ImageFilter.MinFilter(7))


def shrink(rgb, alpha, width):
    """Rata-rata berbobot alfa, jadi warna latar tidak merembes ke tepi kain."""
    size = (width, round(rgb.height * width / rgb.width))
    weight = np.asarray(alpha.resize(size, Image.BOX)).astype(float) / 255
    color = np.asarray(rgb).astype(float) * (np.asarray(alpha)[..., None] / 255)
    layers = [np.asarray(Image.fromarray(color[..., n].astype(np.float32)).resize(size, Image.BOX)) for n in range(3)]
    small = np.stack(layers, axis=2) / np.maximum(weight, 0.01)[..., None]
    image = Image.fromarray(small.clip(0, 255).astype(np.uint8)).quantize(COLORS, dither=Image.Dither.NONE).convert("RGB")
    image.putalpha(Image.fromarray(np.where(weight > 0.5, 255, 0).astype(np.uint8)))
    return image


def main():
    for source, name, box in FLAGS:
        image = Image.open(REFERENCES / source).convert("RGB")
        alpha = cut_background(image)
        shrink(image.crop(box), alpha.crop(box), WIDTH).save(TEXTURES / f"{name}.png", optimize=True)
        print("TULIS", name)
    wolf = Image.open(REFERENCES / FLAGS[0][0]).convert("RGB").crop(WOLF_BOX)
    pixels = np.asarray(wolf).astype(int)
    orange = np.where(pixels[..., 0] - pixels[..., 2] > 90, 255, 0).astype(np.uint8)
    shrink(wolf, Image.fromarray(orange), 192).save(TEXTURES / "emblem_zepharion.png", optimize=True)
    print("TULIS emblem_zepharion")


if __name__ == "__main__":
    main()
