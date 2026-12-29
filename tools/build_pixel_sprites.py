"""Membuat versi 128 piksel per frame dari sheet peta 256 px: pikselnya terlihat, tetapi mata dan mulutnya tetap terbaca.
Versi 64 px yang dipakai sebelumnya terlalu kasar untuk wajah. Sheet yang aslinya sudah 128 px dipakai apa adanya.

Jalankan dari root proyek: python tools/build_pixel_sprites.py
Beberapa sheet saja (awalan nama file): python tools/build_pixel_sprites.py --only hero_01 npc_ch5_amber
Gambar perbandingan sebelum dan sesudah: tambahkan --preview {folder}

Tokohnya dikumpulkan sendiri dari data tiap peta di `maps` pada data/json/pixel_sprites.json: party, Guest, penghuni
(npcs.json), warga (ambient_npcs.json), dan semua pembicara serta pemeran di scene peta itu. Hasilnya ditulis ke
assets/sprites/px128/ dengan susunan folder yang sama. Ukuran sheet, susunan frame, dan letak telapak kakinya tidak
berubah: gambarnya dikecilkan ke 128 px per frame lalu dibesarkan lagi tanpa penghalusan. Sheet asli tidak disentuh.
Sesudahnya jalankan Godot dengan --import."""
import argparse
import json
import re
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data/json"
SPRITES = ROOT / "assets/sprites"
ALPHA_CUT = 0.5
MAX_COLORS = 96
# Terangnya piksel tepi siluet dibanding warna aslinya.
OUTLINE = 0.72
# Penajaman setelah dikecilkan, supaya mata dan garis wajah tidak larut ke warna kulit.
SHARPEN = 0.35
OVERWORLD_GRID = (4, 15)
SHEET_ROWS = 8


def load(name):
    return json.loads((DATA / f"{name}.json").read_text(encoding="utf-8"))


def rows_of(table, key):
    entries = load(table)[key]
    return entries if isinstance(entries, dict) else {entry["id"]: entry for entry in entries}


def actors_of(map_id, npcs, dialogues):
    """ID semua tokoh yang bisa tampil di peta itu."""
    scene = next(path for path in (ROOT / "scenes").rglob("*.tscn") if f'map_id = "{map_id}"' in path.read_text(encoding="utf-8"))
    text = scene.read_text(encoding="utf-8")
    ids = {"hero_01", *re.findall(r'npc_id = "([^"]+)"', text)}
    wanted = set(re.findall(r'dialogue_id = "([^"]+)"', text))
    for group in re.findall(r"dialogue_ids = Array\[String\]\(\[([^\]]*)\]", text):
        wanted.update(re.findall(r'"([^"]+)"', group))
    for npc_id, npc in npcs.items():
        if any(place.get("scene_path", "").endswith("/" + scene.name) for place in npc.get("placements", [])):
            ids.add(npc_id)
            for entry in npc.get("dialogues", []):
                if entry.get("dialogue_id"):
                    wanted.add(entry["dialogue_id"])
    for citizen in load("ambient_npcs")["towns"].get(map_id, []):
        ids.add(citizen["sprite_id"])
    for key, town in load("patrols")["towns"].items():
        if map_id in (key, town.get("map_id")):
            ids.update(patrol["sprite_id"] for patrol in town["patrols"])
    # Tokoh yang dipasang `StoryStageSpawner` beserta dialognya.
    for entry in load("story_stages")["stages"].get(map_id, []):
        if entry.get("npc_id"):
            ids.add(entry["npc_id"])
        wanted.update([entry["dialogue_id"]] if entry.get("dialogue_id") else entry.get("dialogue_ids", []))
    # Lanjutan sebuah dialog (`..._02b_`) memakai awalan yang sama.
    prefixes = {match.group() for match in (re.match(r"ch\d+_s\d+_", name) for name in wanted) if match}
    for name, dialogue in dialogues.items():
        if name in wanted or name.startswith(tuple(prefixes)):
            ids.update(node["speaker_id"] for node in dialogue["nodes"] if node.get("speaker_id"))
    # Anggota yang wajib ikut selama chapter itu, juga setelah ceritanya selesai.
    chapters = {prefix.split("_")[0] for prefix in prefixes}
    for phase, entry in load("story_party").items():
        if phase.split("_")[0] in chapters:
            ids.update(entry.get("members", []) + entry.get("guests", []))
    return ids


def sheet_of(entry):
    """Sheet yang dipakai game (lihat `CharacterSprite3D.setup()`) beserta jumlah kolom dan barisnya."""
    assets, field = entry.get("assets", {}), entry.get("field_sprite", {})
    overworld = assets.get("overworld_sprite", "").replace("res://", "")
    if overworld and (ROOT / overworld).exists():
        return ROOT / overworld, (int(field.get("hframes", OVERWORLD_GRID[0])), int(field.get("vframes", OVERWORLD_GRID[1])))
    sheet = assets.get("sprite_sheet", "").replace("res://", "")
    if sheet and (ROOT / sheet).exists():
        return ROOT / sheet, (int(field.get("walk_frames", 1)), SHEET_ROWS)
    return None


def collect():
    npcs, dialogues = rows_of("npcs", "npcs"), rows_of("dialogue", "dialogues")
    tables = [rows_of("characters", "characters"), rows_of("monsters", "monsters"), npcs]
    sheets = {}
    for map_id in load("pixel_sprites")["settings"]["maps"]:
        for actor_id in sorted(actors_of(map_id, npcs, dialogues)):
            entry = next((table[actor_id] for table in tables if actor_id in table), None)
            found = sheet_of(entry) if entry else None
            if found:
                sheets[found[0]] = found[1]
    return sheets


def shrink(pixels, factor):
    """Rata-rata tiap kotak `factor` x `factor`, dibobot alpha supaya warna di balik piksel transparan tidak ikut."""
    height, width = pixels.shape[0] // factor, pixels.shape[1] // factor
    blocks = pixels.reshape(height, factor, width, factor, 4)
    alpha = blocks[..., 3:]
    weight = alpha.sum(axis=(1, 3))
    color = (blocks[..., :3] * alpha).sum(axis=(1, 3)) / np.maximum(weight, 1e-6)
    return color, weight[..., 0] / (factor * factor)


def near_edge(solid, frame):
    """Piksel badan yang bersentuhan dengan latar. Tepi frame dianggap latar, bukan sambungan frame sebelahnya."""
    height, width = solid.shape
    cells = solid.reshape(height // frame, frame, width // frame, frame)
    padded = np.pad(cells, ((0, 0), (1, 1), (0, 0), (1, 1)))
    inner = padded[:, :-2, :, 1:-1] & padded[:, 2:, :, 1:-1] & padded[:, 1:-1, :, :-2] & padded[:, 1:-1, :, 2:]
    return solid & ~inner.reshape(height, width)


def sharpen(color, solid):
    """Kebalikan dari penghalusan: tiap piksel dijauhkan dari rata-rata delapan tetangganya yang masih di badan."""
    total, count = np.zeros_like(color), np.zeros(solid.shape + (1,))
    for dy in (-1, 0, 1):
        for dx in (-1, 0, 1):
            mask = np.roll(solid, (dy, dx), (0, 1))[..., None]
            total += np.roll(color, (dy, dx), (0, 1)) * mask
            count += mask
    return np.clip(color + (color - total / np.maximum(count, 1)) * SHARPEN, 0, 1)


def limit_colors(color, solid):
    """Palet per sheet, tanpa dithering, hanya dihitung dari piksel badannya."""
    body = (color[solid] * 255).round().astype(np.uint8)
    strip = Image.fromarray(body[None])
    palette = strip.quantize(MAX_COLORS, method=Image.Quantize.MEDIANCUT, kmeans=4, dither=Image.Dither.NONE)
    result = np.zeros(color.shape, np.uint8)
    result[solid] = np.asarray(palette.convert("RGB"))[0]
    return result


def convert(job):
    source, (columns, rows), preview = job
    image = Image.open(source).convert("RGBA")
    frame_pixels = load("pixel_sprites")["settings"]["frame_pixels"]
    frame = image.width // columns
    factor = frame // frame_pixels
    name = source.relative_to(SPRITES).as_posix()
    if frame == frame_pixels:
        return f"ASLI {name}: sudah {frame} px"
    if frame * rows != image.height or factor * frame_pixels != frame or factor < 2:
        return f"LEWATI {name}: frame {frame} px tidak bisa dijadikan {frame_pixels} px"
    color, alpha = shrink(np.asarray(image, np.float64) / 255, factor)
    solid = alpha >= ALPHA_CUT
    color = sharpen(color, solid)
    color[near_edge(solid, frame_pixels)] *= OUTLINE
    small = np.dstack([limit_colors(color, solid), solid * np.uint8(255)])
    large = Image.fromarray(small).resize(image.size, Image.Resampling.NEAREST)
    target = SPRITES / "px128" / name
    target.parent.mkdir(parents=True, exist_ok=True)
    large.save(target, optimize=True)
    write_import(source, target)
    if preview:
        write_preview(image, large, frame, Path(preview) / f"{source.stem}.png")
    return f"TULIS px128/{name} ({frame} -> {frame_pixels} px, {len(np.unique(small[solid][:, :3], axis=0))} warna)"


def write_import(source, target):
    """Setelan impornya sama dengan sheet asli (tanpa kompresi dan `fix_alpha_border`); sisanya diisi Godot."""
    settings, original = target.with_suffix(".png.import"), source.with_suffix(".png.import")
    if settings.exists() or not original.exists():
        return
    params = original.read_text(encoding="utf-8").split("[params]", 1)[1].replace("fix_alpha_border=true", "fix_alpha_border=false")
    settings.write_text(f'[remap]\n\nimporter="texture"\ntype="CompressedTexture2D"\n\n[params]{params}', encoding="utf-8", newline="\n")


def write_preview(before, after, frame, path):
    """Frame diam tiap arah: atas sheet asli, bawah versi 128 px."""
    rows = [0, 3, 6, 9, 12] if before.height // frame == OVERWORLD_GRID[1] else [n * before.height // frame // 5 for n in range(5)]
    sheet = Image.new("RGBA", (256 * len(rows), 512), (108, 128, 74, 255))
    for column, row in enumerate(rows):
        for line, image in enumerate((before, after)):
            cell = image.crop((0, row * frame, frame, (row + 1) * frame)).resize((256, 256), Image.Resampling.NEAREST)
            sheet.alpha_composite(cell, (column * 256, line * 256))
    path.parent.mkdir(parents=True, exist_ok=True)
    sheet.convert("RGB").save(path)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--only", nargs="+", default=[], help="awalan nama sheet")
    parser.add_argument("--preview", help="folder gambar perbandingan")
    options = parser.parse_args()
    jobs = [(path, grid, options.preview) for path, grid in sorted(collect().items())
            if not options.only or path.name.startswith(tuple(options.only))]
    with ProcessPoolExecutor(max_workers=6) as pool:
        for line in pool.map(convert, jobs):
            print(line)
