"""Membuat dan menyunting gambar aset lewat Google Nano Banana (Gemini Interactions API).

Panduan lengkap: docs/nano_banana.md. Butuh `pip install google-genai pillow` dan environment
variable GEMINI_API_KEY. Setiap gambar ditagihkan ke akun pemilik kunci itu.

    python tools/nano_banana.py generate "a wooden crate" -o assets/textures/crate.png
    python tools/nano_banana.py batch --dry-run
    python tools/nano_banana.py batch --only char_ch3_sera
"""

import argparse
import base64
import io
import json
import os
import sys
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_CONFIG = ROOT / "tools/nano_banana_ch3.json"
DEFAULT_MODEL = "gemini-nano-banana-3"
API_KEY_VARIABLE = "GEMINI_API_KEY"
ASPECT_RATIOS = [
    "1:1", "2:3", "3:2", "3:4", "4:3", "4:5", "5:4", "9:16", "16:9", "21:9",
    "1:4", "4:1", "1:8", "8:1"]
IMAGE_SIZES = ["1K", "2K", "4K", "8K"]
BACKGROUNDS = ["auto", "transparent", "opaque"]
THINKING_LEVELS = ["minimal", "medium", "high"]
MIME_TYPES = {
    ".png": "image/png", ".jpeg": "image/jpeg", ".jpg": "image/jpeg", ".webp": "image/webp"}
OUTPUT_FORMATS = {".png": "PNG", ".jpeg": "JPEG", ".jpg": "JPEG"}
MAX_REFERENCES = 14
# Batas body permintaan 20 MB, dan base64 membesarkan berkas sepertiganya.
MAX_REFERENCE_BYTES = 14_000_000
# Gambar 4K dan 8K bisa memakan beberapa menit.
TIMEOUT_SECONDS = 600
ATTEMPTS = 3


class ImageError(Exception):
    """Kesalahan yang cukup dijelaskan ke pemakai tanpa traceback."""


@dataclass
class ImageTask:
    prompt: str
    output: Path
    references: list[Path]
    model: str = DEFAULT_MODEL
    aspect_ratio: str | None = None
    image_size: str = "1K"
    background: str = "auto"
    thinking: str = "medium"


def show_path(path: Path) -> str:
    return path.relative_to(ROOT).as_posix() if path.is_relative_to(ROOT) else str(path)


def check_task(task: ImageTask) -> None:
    """Menolak setelan yang pasti gagal sebelum ada permintaan berbayar yang dikirim."""
    suffix = task.output.suffix.lower()
    if suffix not in OUTPUT_FORMATS:
        raise ImageError(f"{task.output.name}: hasil harus .png, .jpeg, atau .jpg.")
    if task.background == "transparent" and suffix != ".png":
        raise ImageError(f"{task.output.name}: latar transparan hanya bisa disimpan sebagai .png.")
    if len(task.references) > MAX_REFERENCES:
        raise ImageError(f"Gambar referensi paling banyak {MAX_REFERENCES}.")
    for path in task.references:
        if not path.is_file():
            raise ImageError(f"Gambar referensi tidak ditemukan: {show_path(path)}")
        if path.suffix.lower() not in MIME_TYPES:
            raise ImageError(f"Jenis gambar referensi tidak didukung: {path.name}")
    if sum(path.stat().st_size for path in task.references) > MAX_REFERENCE_BYTES:
        raise ImageError("Ukuran semua gambar referensi melebihi 14 MB; perkecil dulu.")


def create_client():
    key = os.environ.get(API_KEY_VARIABLE, "").strip()
    if not key:
        raise ImageError(f"{API_KEY_VARIABLE} belum diisi. Lihat docs/nano_banana.md.")
    try:
        from google import genai
        from google.genai import types
        import PIL  # noqa: F401
    except ImportError as error:
        raise ImageError(
            f"Paket Python belum lengkap ({error.name}). "
            "Jalankan: pip install -U google-genai pillow") from error
    # Kuncinya diberikan langsung karena SDK mendahulukan GOOGLE_API_KEY bila keduanya ada.
    return genai.Client(api_key=key, http_options=types.HttpOptions(
        retry_options=types.HttpRetryOptions(attempts=ATTEMPTS)))


def build_request(task: ImageTask) -> dict:
    content = [{"type": "text", "text": task.prompt}]
    for path in task.references:
        content.append({
            "type": "image",
            "mime_type": MIME_TYPES[path.suffix.lower()],
            "data": base64.b64encode(path.read_bytes()).decode("ascii")})
    response_format = {
        "type": "image",
        "mime_type": MIME_TYPES[task.output.suffix.lower()],
        "image_size": task.image_size,
        "background": task.background}
    if task.aspect_ratio:
        response_format["aspect_ratio"] = task.aspect_ratio
    return {
        "model": task.model,
        "input": content,
        "response_format": response_format,
        "generation_config": {"thinking_level": task.thinking},
        # Tanpa ini Google menyimpan prompt dan gambarnya sampai 55 hari.
        "store": False}


def save_image(data: bytes, output: Path) -> tuple[int, int]:
    from PIL import Image

    image = Image.open(io.BytesIO(data))
    image.load()
    wanted = OUTPUT_FORMATS[output.suffix.lower()]
    output.parent.mkdir(parents=True, exist_ok=True)
    # Ditulis ke berkas sementara dulu supaya gambar lama tidak rusak bila gagal di tengah.
    temporary = output.with_name(output.name + ".tmp")
    try:
        if image.format == wanted:
            temporary.write_bytes(data)
        elif wanted == "JPEG":
            image.convert("RGB").save(temporary, wanted, quality=95, subsampling=0)
        else:
            image.save(temporary, wanted)
        temporary.replace(output)
    finally:
        temporary.unlink(missing_ok=True)
    return image.size


def run_task(client, task: ImageTask) -> None:
    try:
        interaction = client.interactions.create(
            **build_request(task), timeout=float(TIMEOUT_SECONDS))
    except Exception as error:  # Jenis error SDK berbeda-beda, dan sebagian bukan API publik.
        status = getattr(error, "status_code", None) or type(error).__name__
        raise ImageError(f"Permintaan gagal ({status}): {error}") from error
    image = interaction.output_image
    if image is None or not image.data:
        reason = (interaction.output_text or "").strip() or f"status {interaction.status}"
        raise ImageError(f"Model tidak mengembalikan gambar: {reason}")
    data = image.data if isinstance(image.data, bytes) else base64.b64decode(image.data)
    width, height = save_image(data, task.output)
    print(f"BUAT   {show_path(task.output)} ({width}x{height})", flush=True)


def run_generate(options: argparse.Namespace) -> int:
    prompt = options.prompt
    if options.prompt_file:
        prompt = options.prompt_file.read_text(encoding="utf-8")
    if not (prompt or "").strip():
        raise ImageError("Prompt kosong. Tulis prompt-nya atau pakai --prompt-file.")
    task = ImageTask(
        prompt=prompt.strip(), output=options.output.resolve(),
        references=[path.resolve() for path in options.reference], model=options.model,
        aspect_ratio=options.aspect, image_size=options.size, background=options.background,
        thinking=options.thinking)
    check_task(task)
    if task.output.exists() and not options.force:
        raise ImageError(f"{show_path(task.output)} sudah ada. Pakai --force untuk menimpanya.")
    if options.dry_run:
        print(f"AKAN   {show_path(task.output)}\n{task.prompt}")
        return 0
    run_task(create_client(), task)
    return 0


def load_config(path: Path) -> dict:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        raise ImageError(f"Konfigurasi tidak bisa dibaca: {path} ({error})") from error


class Batch:
    """Menyusun daftar gambar dari berkas konfigurasi (contoh: nano_banana_ch3.json)."""

    def __init__(self, config: dict, size: str | None, thinking: str | None) -> None:
        self.config = config
        self.defaults = dict(config["defaults"])
        if size:
            self.defaults["image_size"] = size
        if thinking:
            self.defaults["thinking"] = thinking
        self.output_dir = ROOT / config["output_dir"]
        self.existing_dir = ROOT / config["existing_dir"]

    def get_name(self, character: dict, sheet_id: str) -> str:
        return f"{character['id']}_{sheet_id}.{self.defaults['extension']}"

    def get_output(self, character: dict, sheet_id: str) -> Path:
        return self.output_dir / self.get_name(character, sheet_id)

    def find_image(self, character: dict, sheet_id: str) -> Path | None:
        """Gambar yang sudah ada, baik hasil batch ini maupun gambar mentah lama."""
        name = self.get_name(character, sheet_id)
        candidates = [self.output_dir / name, self.existing_dir / name]
        return next((path for path in candidates if path.is_file()), None)

    def get_sheets(self, character: dict) -> list[str]:
        return [
            sheet_id for sheet_id, sheet in self.config["sheets"].items()
            if not sheet.get("needs_weapon") or "weapon" in character]

    def create_task(self, character: dict, sheet_id: str) -> ImageTask:
        sheet = self.config["sheets"][sheet_id]
        # Sheet tokoh lama digambar ulang dari gambarnya sendiri, bukan dari tokoh acuan.
        redraw = (
            "redraw" in sheet and character.get("has_sheets", False)
            and self.find_image(character, sheet_id) is not None)
        source = sheet["redraw"] if redraw else sheet
        values = {
            key: "\n".join(value) if isinstance(value, list) else value
            for key, value in
            {**self.config["texts"], **sheet.get("values", {}), **character}.items()}
        references = []
        # Acuan tambahan milik tokoh itu sendiri (mis. bentuk ras Kobold), hanya di sheet pertama.
        extra = character.get("references", []) if sheet.get("character_references") and not redraw else []
        for reference in [*source["references"], *extra]:
            if reference.startswith("@"):
                name = reference[1:]
                references.append(
                    self.find_image(character, name) or self.get_output(character, name))
            else:
                references.append(ROOT / reference)
        return ImageTask(
            prompt="\n".join(source["prompt"]).format_map(values),
            output=self.get_output(character, sheet_id), references=references,
            model=self.defaults["model"], aspect_ratio=self.defaults["aspect_ratio"],
            image_size=self.defaults["image_size"], background=self.defaults["background"],
            thinking=self.defaults["thinking"])


def pick(known: list[str], wanted: list[str] | None, label: str) -> list[str]:
    unknown = sorted(set(wanted or []) - set(known))
    if unknown:
        raise ImageError(
            f"{label} tidak dikenal: {', '.join(unknown)}. Pilihan: {', '.join(known)}")
    return [item for item in known if not wanted or item in wanted]


def plan_batch(batch: Batch, options: argparse.Namespace) -> list[list[tuple[dict, str]]]:
    """Daftar (karakter, sheet) per tahap; tahap berikutnya memakai hasil tahap sebelumnya."""
    characters = {character["id"]: character for character in batch.config["characters"]}
    sheet_ids = pick(list(batch.config["sheets"]), options.sheet, "Sheet")
    stages: dict[int, list[tuple[dict, str]]] = {}
    for character_id in pick(list(characters), options.only, "Karakter"):
        character = characters[character_id]
        for sheet_id in batch.get_sheets(character):
            if sheet_id not in sheet_ids:
                continue
            existing = batch.find_image(character, sheet_id)
            if existing and not options.force:
                print(f"LEWATI {show_path(existing)} sudah ada")
                continue
            stage = batch.config["sheets"][sheet_id]["stage"]
            stages.setdefault(stage, []).append((character, sheet_id))
    return [stages[stage] for stage in sorted(stages)]


def check_plan(
        batch: Batch, stages: list[list[tuple[dict, str]]], show_prompts: bool,
        pending: set[Path] | None = None) -> None:
    """`pending`: gambar lain yang dibuat lebih dulu di batch yang sama (mis. acuan ras)."""
    planned = {batch.get_output(*item) for items in stages for item in items} | (pending or set())
    for items in stages:
        for item in items:
            task = batch.create_task(*item)
            references = task.references
            # Referensi yang baru dibuat di tahap sebelumnya diperiksa lagi saat gilirannya.
            task.references = [path for path in references if path not in planned]
            check_task(task)
            print(f"AKAN   {show_path(task.output)}")
            if show_prompts:
                names = ", ".join(show_path(path) for path in references)
                print(f"{task.prompt}\nREFERENSI: {names}\n")


def run_batch(options: argparse.Namespace) -> int:
    batch = Batch(load_config(options.config), options.size, options.thinking)
    stages = plan_batch(batch, options)
    count = sum(map(len, stages))
    if not count:
        print("Tidak ada gambar yang perlu dibuat.")
        return 0
    check_plan(batch, stages, options.show_prompts)
    size = batch.defaults["image_size"]
    price = batch.config.get("price_per_image_usd", {}).get(size)
    cost = f", perkiraan ${price * count:.2f}" if price else ""
    print(f"{count} gambar {size}{cost}")
    if options.dry_run:
        return 0
    client = create_client()
    if not options.yes and input("Lanjutkan? [y/N] ").strip().lower() not in ("y", "ya", "yes"):
        print("Dibatalkan.")
        return 0

    def attempt(item: tuple[dict, str]) -> bool:
        task = batch.create_task(*item)
        try:
            check_task(task)
            run_task(client, task)
            return True
        except (ImageError, OSError) as error:
            print(f"GAGAL  {show_path(task.output)}: {error}", file=sys.stderr, flush=True)
            return False

    failures = 0
    with ThreadPoolExecutor(max_workers=options.jobs) as pool:
        for items in stages:
            failures += list(pool.map(attempt, items)).count(False)
    print(f"Selesai: {count - failures} berhasil, {failures} gagal.")
    if failures:
        print("Jalankan lagi tanpa --force untuk membuat yang gagal saja.")
    return 1 if failures else 0


def parse_jobs(value: str) -> int:
    jobs = int(value)
    if not 1 <= jobs <= 8:
        raise argparse.ArgumentTypeError("isi 1 sampai 8")
    return jobs


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Membuat gambar aset lewat Google Nano Banana. Panduan: docs/nano_banana.md")
    commands = parser.add_subparsers(dest="command", required=True)

    generate = commands.add_parser("generate", help="satu gambar dari prompt dan referensi")
    generate.add_argument("prompt", nargs="?", help="isi gambar, atau perubahan pada referensi")
    generate.add_argument("--prompt-file", type=Path, help="baca prompt dari berkas teks")
    generate.add_argument("-o", "--output", type=Path, required=True, help=".png, .jpeg, atau .jpg")
    generate.add_argument("-r", "--reference", type=Path, action="append", default=[],
                          help="gambar lokal yang disunting atau ditiru; boleh diulang")
    generate.add_argument("--aspect", choices=ASPECT_RATIOS,
                          help="bawaan: mengikuti referensi, atau 1:1")
    generate.add_argument("--size", choices=IMAGE_SIZES, default="1K")
    generate.add_argument("--background", choices=BACKGROUNDS, default="auto")
    generate.add_argument("--thinking", choices=THINKING_LEVELS, default="medium")
    generate.add_argument("--model", default=DEFAULT_MODEL)
    generate.add_argument("--force", action="store_true", help="timpa hasil yang sudah ada")
    generate.add_argument("--dry-run", action="store_true", help="periksa saja, tanpa biaya")
    generate.set_defaults(run=run_generate)

    batch = commands.add_parser("batch", help="semua gambar di berkas konfigurasi")
    batch.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    batch.add_argument("--only", nargs="+", metavar="ID", help="hanya karakter ini")
    batch.add_argument("--sheet", nargs="+", metavar="SHEET", help="hanya sheet ini")
    batch.add_argument("--size", choices=IMAGE_SIZES, help="ganti resolusi di konfigurasi")
    batch.add_argument("--thinking", choices=THINKING_LEVELS)
    batch.add_argument("--jobs", type=parse_jobs, default=2, help="permintaan bersamaan (1-8)")
    batch.add_argument("--force", action="store_true", help="buat ulang yang sudah ada")
    batch.add_argument("--yes", action="store_true", help="jangan bertanya sebelum mulai")
    batch.add_argument("--dry-run", action="store_true", help="tampilkan daftar dan biaya saja")
    batch.add_argument("--show-prompts", action="store_true", help="tampilkan juga prompt-nya")
    batch.set_defaults(run=run_batch)
    return parser.parse_args()


def main() -> int:
    options = parse_arguments()
    try:
        return options.run(options)
    except (ImageError, OSError) as error:
        print(f"GAGAL  {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
