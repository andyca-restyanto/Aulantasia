"""Mengekspor versi demo (Chapter 1-5) untuk itch.io: build_web_demo/ dan zip-nya.

itch.io membatasi satu file 200 MB, sedangkan gambar proyek diimpor tanpa kompresi hilang (pck-nya di atas
700 MB). Skrip ini menyalin proyek ke folder kerja, mengubah kompresi potret dan sprite menjadi WebP lossy
HANYA di salinan itu, mengimpornya, lalu mengekspor preset "Web Demo". Proyek asli tidak berubah.

Pemakaian: python tools/export_web_demo.py --godot <Godot_console.exe> --work <folder kerja>
Folder kerja dipakai ulang, jadi ekspor berikutnya hanya mengimpor yang berubah.
Daftar shader untuk layar muat direkam terpisah: tools/web_shaders/record.mjs.
"""
import argparse
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / "build_web_demo"
ZIP_NAME = "aulantasia-demo-chapter-1-5.zip"
PRESET = "Web Demo"
FOLDERS = ["assets", "data", "scenes", "scripts", "addons"]
# Berkas akar yang dibaca Godot sendiri; tanpa susunan bus audio, versi Web berhenti saat dimuat.
FILES = ["project.godot", "export_presets.cfg", "icon.svg", "icon.svg.import", "default_bus_layout.tres"]
# Bukan bagian game: gambar mentah, acuan, dan aset Chapter 6.
SKIPPED = re.compile(r"^assets/(bugs|references|portraits/ch6|sprites/ch6|sprites/px128/ch6)/|^assets/sprites/(px128/)?[^/]*_ch6_|^assets/sprites/.*\.jpe?g(\.import)?$|^scenes/world/chapter6/")
# (pola, mutu WebP). Peta kain tetap tanpa kompresi hilang karena warnanya dibaca tepat; sheet 128 px bermutu lebih tinggi
# karena pikselnya lebih besar di layar.
QUALITY = [
	(re.compile(r"^assets/portraits/"), 0.72),
	(re.compile(r"_clothes\.png$"), None),
	(re.compile(r"^assets/sprites/px128/"), 0.5),
	(re.compile(r"^assets/sprites/.*_n\.png$"), 0.4),
	(re.compile(r"^assets/sprites/"), 0.55),
]
FILE_LIMIT = 200_000_000
TOTAL_LIMIT = 500_000_000


def get_quality(path: str):
	for pattern, quality in QUALITY:
		if pattern.search(path):
			return quality
	return None


# Usaha kompresi WebP tertinggi (bawaan Godot 2 dan 25): lebih lama, file lebih kecil, mutu sama.
WEBP_SETTINGS = """
[rendering]

textures/webp_compression/compression_method=6
textures/webp_compression/lossless_compression_factor=100.0
"""


def wanted_content(source: Path, relative: str) -> bytes:
	content = source.read_bytes()
	if relative == "project.godot":
		return content.replace(b"\r\n", b"\n").replace(b"\n[rendering]\n", WEBP_SETTINGS.encode("utf-8"), 1)
	if relative.endswith(".import"):
		quality = get_quality(relative[:-len(".import")])
		if quality is not None:
			text = content.decode("utf-8")
			text = re.sub(r"compress/mode=\d+", "compress/mode=1", text)
			text = re.sub(r"compress/lossy_quality=[\d.]+", f"compress/lossy_quality={quality}", text)
			content = text.encode("utf-8")
	return content


def sync(work: Path) -> None:
	wanted = set()
	sources = [ROOT / name for name in FILES]
	for folder in FOLDERS:
		if (ROOT / folder).exists():
			sources += [p for p in (ROOT / folder).rglob("*") if p.is_file()]
	for source in sources:
		relative = source.relative_to(ROOT).as_posix()
		if SKIPPED.search(relative):
			continue
		wanted.add(relative)
		target = work / relative
		if relative.endswith(".import") and target.exists() and target.with_suffix(".src").exists():
			# Godot menulis ulang file .import di salinan; bandingkan dengan isi yang terakhir disalin.
			if target.with_suffix(".src").read_bytes() == wanted_content(source, relative):
				continue
		elif not relative.endswith(".import") and relative != "project.godot" and target.exists():
			a, b = source.stat(), target.stat()
			if a.st_size == b.st_size and int(a.st_mtime) == int(b.st_mtime):
				continue
		target.parent.mkdir(parents=True, exist_ok=True)
		if relative == "project.godot":
			target.write_bytes(wanted_content(source, relative))
		elif relative.endswith(".import"):
			content = wanted_content(source, relative)
			target.write_bytes(content)
			target.with_suffix(".src").write_bytes(content)
		else:
			shutil.copy2(source, target)
	for folder in FOLDERS:
		for path in (work / folder).rglob("*"):
			relative = path.relative_to(work).as_posix()
			if path.is_file() and path.suffix != ".src" and relative not in wanted:
				path.unlink()


def run(godot: str, *arguments: str) -> None:
	result = subprocess.run([godot, "--headless", *arguments], capture_output=True, text=True, encoding="utf-8", errors="replace")
	problems = [line for line in (result.stdout + result.stderr).splitlines() if "ERROR" in line]
	print("\n".join(problems[:15]))
	if result.returncode != 0:
		sys.exit(f"Godot berhenti dengan kode {result.returncode}: {arguments}")


# Akhiran .gz dihindari: itch.io menandainya sebagai kiriman terkompresi.
# Penyusunan shader di awal (lihat web/shader_warmup.js). Permainan baru mulai setelah unduhan dan kelompok awal selesai.
WARMUP_SCRIPT = """<script id="shader-warmup" src="index.shader_warmup.js"></script>
		<script id="shader-warmup-start">
(function () {
	const warmup = ShaderWarmup.start(document.getElementById('canvas'), 'index.shaders.bin');
	const start = engine.start;
	engine.start = function (...parameters) {
		const bar = document.getElementById('status-progress');
		const note = document.createElement('div');
		note.textContent = 'Menyiapkan gambar. Hanya lama saat pertama kali bermain.';
		note.style.cssText = 'position: absolute; bottom: 5%; font-family: sans-serif;';
		document.getElementById('status').appendChild(note);
		return warmup.then(() => ShaderWarmup.waitForStart((ready, total) => {
			bar.max = total;
			bar.value = ready;
		})).then(() => start.apply(engine, parameters)).then(() => ShaderWarmup.play());
	};
}());
		</script>
		<script>
(function () {
	const statusOverlay"""


def add_shader_warmup(folder: Path) -> None:
	shutil.copyfile(ROOT / "web" / "shader_warmup.js", folder / "index.shader_warmup.js")
	shutil.copyfile(ROOT / "web" / "shaders.json.gz", folder / "index.shaders.bin")
	page = (folder / "index.html").read_text(encoding="utf-8")
	anchor = "\n(function () {\n\tconst statusOverlay"
	if page.count(anchor) != 1:
		sys.exit("Halaman ekspor Godot berubah; sesuaikan add_shader_warmup().")
	page = page.replace(anchor, "\n</script>\n\t\t" + WARMUP_SCRIPT)
	(folder / "index.html").write_text(page, encoding="utf-8", newline="\n")


def main() -> None:
	parser = argparse.ArgumentParser(description=__doc__)
	parser.add_argument("--godot", required=True)
	parser.add_argument("--work", required=True, type=Path)
	options = parser.parse_args()
	work = options.work.resolve()
	if work == ROOT or ROOT in work.parents:
		sys.exit("Folder kerja harus di luar proyek.")
	if work.exists() and any(work.iterdir()) and not (work / ".demo_work").exists():
		sys.exit("Folder kerja berisi hal lain; pilih folder kosong.")
	work.mkdir(parents=True, exist_ok=True)
	(work / ".demo_work").touch()
	print("Menyalin proyek...", flush=True)
	sync(work)
	print("Mengimpor...", flush=True)
	run(options.godot, "--path", str(work), "--import")
	OUTPUT.mkdir(exist_ok=True)
	(OUTPUT / ".gdignore").touch()
	print("Mengekspor...", flush=True)
	run(options.godot, "--path", str(work), "--export-release", PRESET, str(OUTPUT / "index.html"))
	add_shader_warmup(OUTPUT)
	files = sorted(p for p in OUTPUT.glob("index.*"))
	for path in files:
		if path.stat().st_size > FILE_LIMIT:
			sys.exit(f"{path.name} {path.stat().st_size / 1e6:.0f} MB, melebihi batas itch.io.")
	total = sum(p.stat().st_size for p in files)
	if total > TOTAL_LIMIT:
		sys.exit(f"Total {total / 1e6:.0f} MB melebihi batas itch.io.")
	with zipfile.ZipFile(OUTPUT / ZIP_NAME, "w", zipfile.ZIP_DEFLATED) as archive:
		for path in files:
			archive.write(path, path.name)
	print(f"Selesai: {OUTPUT / ZIP_NAME} ({(OUTPUT / ZIP_NAME).stat().st_size / 1e6:.0f} MB, isi {total / 1e6:.0f} MB)")


if __name__ == "__main__":
	main()
