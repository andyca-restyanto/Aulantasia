"""Membuat gambar aset dengan Nano Banana 3 lewat OpenRouter (Chat Completions).

Panduan lengkap: docs/openrouter.md. Butuh `pip install requests pillow` dan OPENROUTER_API_KEY,
dari environment variable atau berkas `.env` di folder proyek. Setiap gambar memotong saldo
OpenRouter pemilik kunci itu.

    python tools/openrouter_nanobanana3.py --check
    python tools/openrouter_nanobanana3.py --prompt "a wooden crate" --output assets/crate.png
    python tools/openrouter_nanobanana3.py --batch --dry-run
    python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --dry-run

Aturan batch (nama berkas, tahap, gambar yang dilewati) dan penyimpanannya dipakai bersama
`nano_banana.py`, yang menghubungi Google langsung.
"""

import argparse
import base64
import difflib
import os
import re
import subprocess
import sys
import time
from pathlib import Path

import nano_banana as core
from nano_banana import ImageError, ImageTask, show_path

DEFAULT_MODEL = "google/gemini-nano-banana-3"
DEFAULT_CONFIG = core.ROOT / "tools/openrouter_ch3.json"
API_KEY_VARIABLE = "OPENROUTER_API_KEY"
ENV_FILE = core.ROOT / ".env"
BASE_URL = os.environ.get("OPENROUTER_BASE_URL", "https://openrouter.ai/api/v1").rstrip("/")
APP_TITLE = "Chronicles of Aulantasia"
# Hanya penanda aplikasi di OpenRouter, jadi alamatnya tidak harus bisa dibuka.
APP_URL = os.environ.get("OPENROUTER_APP_URL", "https://chronicles-of-aulantasia.local")
# `horse`, `boss`, dan `race` adalah gambar lepas di `images` (kunci `group`, bawaan `horse`);
# `portrait` disusun dari `portraits` di konfigurasi.
GROUPS = ["character", "npc", "horse", "boss", "race", "portrait"]
# Permintaan yang ditolak sebelum dikerjakan, jadi aman diulang tanpa ditagih dua kali.
RETRY_STATUSES = {429, 503, 529}
# Kesalahan yang pasti terulang di gambar berikutnya; batch langsung berhenti.
FATAL_STATUSES = {401, 402, 403, 404}
# OpenRouter menahan saldo sebesar batas ini selama gambar dikerjakan. Satu gambar 1K memakai
# sekitar 2.000 token; tanpa batas, saldo yang masih cukup pun ditolak.
MAX_TOKENS = {"512": 8192, "1K": 8192, "2K": 12288}
RATIO_TOLERANCE = 0.04
HINTS = {
    401: f"Kunci ditolak. Periksa {API_KEY_VARIABLE} di environment variable atau .env.",
    402: "Saldo kurang (gambar butuh saldo akun minimal $1.00) atau batas kunci habis. Isi di https://openrouter.ai/settings/credits.",
    403: "Permintaan diblokir: izin kunci, atau isi prompt ditolak moderasi.",
    408: "Waktu habis di OpenRouter. Coba lagi.",
    413: "Gambar referensi terlalu besar. Perkecil dulu.",
    429: "Terlalu banyak permintaan. Tunggu sebentar lalu jalankan lagi.",
}


class FatalError(ImageError):
    """Kesalahan yang membuat permintaan berikutnya percuma."""


def read_env_file(path: Path) -> dict[str, str]:
    values = {}
    if path.is_file():
        for line in path.read_text(encoding="utf-8-sig").splitlines():
            name, separator, value = line.strip().removeprefix("export ").partition("=")
            if separator and not name.startswith("#"):
                values[name.strip()] = value.strip().strip("\"'")
    return values


def check_env_ignored() -> None:
    """Berkas .env yang bisa ter-commit membocorkan kunci, jadi dihentikan sebelum dipakai."""
    if not ENV_FILE.is_file():
        return
    try:
        result = subprocess.run(
            ["git", "check-ignore", "-q", ENV_FILE.name], cwd=ENV_FILE.parent, check=False)
    except OSError:
        return  # Tanpa git tidak ada yang bisa ter-commit dari sini.
    if result.returncode == 1:
        raise FatalError("Berkas .env belum diabaikan git. Tambahkan baris .env di .gitignore dulu.")


def find_api_key() -> str:
    """Kunci dari environment variable atau .env; kosong bila belum diisi."""
    check_env_ignored()
    key = os.environ.get(API_KEY_VARIABLE, "").strip()
    return key or read_env_file(ENV_FILE).get(API_KEY_VARIABLE, "")


def missing_key_message() -> str:
    return (f"{API_KEY_VARIABLE} belum diisi. Set environment variable itu, atau tulis "
            f"{API_KEY_VARIABLE}=sk-or-... di {show_path(ENV_FILE)}. Lihat docs/openrouter.md.")


def get_api_key() -> str:
    key = find_api_key()
    if not key:
        raise FatalError(missing_key_message())
    return key


def print_prompts_instead(tasks: list[ImageTask]) -> int:
    """Tanpa kunci: hentikan, tetapi cetak promptnya supaya bisa dipakai di alat lain."""
    print(f"GAGAL  {missing_key_message()}", file=sys.stderr)
    print("Prompt dicetak di bawah supaya bisa dijalankan manual.\n", file=sys.stderr)
    for task in tasks:
        names = ", ".join(show_path(path) for path in task.references) or "-"
        print(f"=== {show_path(task.output)} ({task.aspect_ratio or 'bebas'})\n"
              f"REFERENSI: {names}\n{task.prompt}\n")
    return 1


def import_requests():
    try:
        import PIL  # noqa: F401
        import requests
    except ImportError as error:
        raise FatalError(
            f"Paket Python belum lengkap ({error.name}). "
            "Jalankan: pip install -U requests pillow") from error
    return requests


class Client:
    def __init__(self, key: str) -> None:
        self.requests = import_requests()
        self.spent = 0.0
        self.headers = {
            "Authorization": f"Bearer {key}",
            "HTTP-Referer": APP_URL,
            "X-Title": APP_TITLE,
            # Tanpa ini OpenRouter membuat halaman publik untuk aplikasi yang belum dikenalnya.
            "X-OpenRouter-App-Visibility": "hidden"}

    def send(self, method: str, path: str, body: dict | None = None) -> dict:
        for attempt in range(core.ATTEMPTS):
            try:
                response = self.requests.request(
                    method, f"{BASE_URL}{path}", headers=self.headers, json=body,
                    timeout=(20, core.TIMEOUT_SECONDS))
            except self.requests.RequestException as error:
                # Tidak diulang sendiri: gambarnya mungkin sudah dikerjakan dan ditagih.
                raise ImageError(f"Tidak bisa menghubungi OpenRouter: {error}") from error
            # Saldo masih tertahan permintaan sebelumnya, bukan benar-benar habis.
            is_held = response.status_code == 402 and "in-flight" in response.text
            if not (response.status_code in RETRY_STATUSES or is_held) or attempt == core.ATTEMPTS - 1:
                break
            delay = response.headers.get("Retry-After", "")
            time.sleep(min(int(delay), 60) if delay.isdigit() else (
                20 if is_held else 3 * 2 ** attempt))
        try:
            data = response.json()
        except ValueError:
            data = {"error": {"message": response.text[:300] or "respons kosong"}}
        if not isinstance(data, dict):
            raise ImageError(f"Respons OpenRouter tidak dikenal: {str(data)[:300]}")
        if not response.ok or data.get("error"):
            self.raise_error(response.status_code, data.get("error"), (body or {}).get("model"))
        return data

    def raise_error(self, status: int, error: object, model: str | None) -> None:
        error = error if isinstance(error, dict) else {"message": str(error)}
        code = error.get("code")
        # Kesalahan saat gambar dikerjakan datang dengan status 200 dan kode aslinya di isi.
        if status < 400 and isinstance(code, int):
            status = code
        metadata = error.get("metadata")
        metadata = metadata if isinstance(metadata, dict) else {}
        message = f"OpenRouter menolak ({status}): {error.get('message', 'tanpa penjelasan')}"
        if metadata.get("provider_name"):
            message += f"\n       Penyedia: {metadata['provider_name']}"
        if metadata.get("raw"):
            message += f"\n       Pesan asli: {str(metadata['raw'])[:600]}"
        if status in HINTS:
            message += f"\n       {HINTS[status]}"
        wrong_model = model is not None and (
            status == 404 or (status == 400 and "model" in message.lower()))
        if wrong_model:
            message += f"\n{self.describe_models(model)}"
        raise (FatalError if status in FATAL_STATUSES or wrong_model else ImageError)(message)

    def list_image_models(self) -> list[str]:
        data = self.send("GET", "/models?output_modalities=image")
        return [entry["id"] for entry in data.get("data", [])]

    def describe_models(self, model: str) -> str:
        try:
            models = self.list_image_models()
        except ImageError:
            return "       Daftar model: https://openrouter.ai/models?output_modalities=image"
        if model in models:
            return (f"       Model {model} ada di OpenRouter; yang ditolak setelan atau "
                    "penyedianya. Baca pesan di atas.")
        similar = difflib.get_close_matches(model, models, n=4, cutoff=0.5)
        similar += [name for name in models if "banana" in name and name not in similar]
        lines = "\n".join(f"         --model {name}" for name in similar or models[:8])
        return f"       Model '{model}' tidak ada di OpenRouter. Yang mirip:\n{lines}"

    def create_image(self, task: ImageTask) -> bytes:
        data = self.send("POST", "/chat/completions", build_request(task))
        cost = (data.get("usage") or {}).get("cost")
        if isinstance(cost, (int, float)):
            self.spent += cost
        choice = (data.get("choices") or [{}])[0]
        if choice.get("error"):
            self.raise_error(200, choice["error"], task.model)
        message = choice.get("message") or {}
        for url in find_image_urls(message):
            return self.load_image(url)
        reason = message.get("refusal") or get_text(message).strip()
        reason = reason or f"finish_reason {choice.get('native_finish_reason') or choice.get('finish_reason')}"
        raise ImageError(
            f"Model tidak mengembalikan gambar: {reason[:400]}\n"
            f"       Pastikan {task.model} termasuk model gambar, atau ubah kalimat promptnya.")

    def load_image(self, url: str) -> bytes:
        if url.startswith("data:"):
            return base64.b64decode(url.partition(",")[2])
        # Tanpa header kita: kunci API tidak boleh ikut terkirim ke server penyimpan gambar.
        try:
            response = self.requests.get(url, timeout=120)
            response.raise_for_status()
        except self.requests.RequestException as error:
            raise ImageError(f"Gambar sudah dibuat tetapi gagal diunduh: {error}") from error
        return response.content


def build_request(task: ImageTask) -> dict:
    content = []
    for path in task.references:
        mime_type = core.MIME_TYPES[path.suffix.lower()]
        encoded = base64.b64encode(path.read_bytes()).decode("ascii")
        content.append({
            "type": "image_url", "image_url": {"url": f"data:{mime_type};base64,{encoded}"}})
    content.append({"type": "text", "text": task.prompt})
    image_config = {"image_size": task.image_size}
    if task.aspect_ratio:
        image_config["aspect_ratio"] = task.aspect_ratio
    if task.background != "auto":
        image_config["background"] = task.background
    request = {
        "model": task.model,
        "messages": [{"role": "user", "content": content}],
        "modalities": ["image", "text"],
        "image_config": image_config}
    if task.image_size in MAX_TOKENS:
        request["max_tokens"] = MAX_TOKENS[task.image_size]
    return request


def get_text(message: dict) -> str:
    content = message.get("content")
    if isinstance(content, list):
        return " ".join(part.get("text") or "" for part in content if isinstance(part, dict))
    return content or ""


def find_image_urls(message: dict) -> list[str]:
    """Gambar ada di `images`; sebagian model menaruhnya di `content` atau di dalam teks."""
    parts = list(message.get("images") or [])
    if isinstance(message.get("content"), list):
        parts += message["content"]
    urls = []
    for part in parts:
        image = part.get("image_url") if isinstance(part, dict) else None
        url = image.get("url") if isinstance(image, dict) else image
        if url:
            urls.append(url)
    text = get_text(message)
    urls += re.findall(r"data:image/[\w.+-]+;base64,[A-Za-z0-9+/=]+", text)
    urls += re.findall(r"!\[[^\]]*\]\((https?://[^\s)]+)\)", text)
    return urls


def run_task(client: Client, task: ImageTask) -> None:
    before = client.spent
    data = client.create_image(task)
    try:
        width, height = core.save_image(data, task.output)
    except (OSError, ValueError) as error:
        raise ImageError(f"Gambar dari OpenRouter tidak bisa disimpan: {error}") from error
    cost = client.spent - before
    note = f", ${cost:.4f}" if cost else ""
    print(f"BUAT   {show_path(task.output)} ({width}x{height}{note})", flush=True)
    if task.aspect_ratio:
        columns, rows = map(int, task.aspect_ratio.split(":"))
        if abs(width / height / (columns / rows) - 1) > RATIO_TOLERANCE:
            print(f"       Perhatian: rasionya bukan {task.aspect_ratio}.", flush=True)


def check_references(task: ImageTask) -> None:
    for path in task.references:
        others = [other.name for other in path.parent.glob(f"{path.stem}.*")
                  if other.suffix.lower() in core.MIME_TYPES]
        if not path.is_file() and others:
            raise ImageError(
                f"Gambar referensi tidak ditemukan: {show_path(path)}. Yang ada: {others[0]}")


def run_single(options: argparse.Namespace) -> int:
    prompt = options.prompt
    if options.prompt_file:
        prompt = options.prompt_file.read_text(encoding="utf-8")
    if not (prompt or "").strip() or not options.output:
        raise ImageError("Isi --prompt (atau --prompt-file) dan --output, atau pakai --batch.")
    task = ImageTask(
        prompt=prompt.strip(), output=options.output.resolve(),
        references=[path.resolve() for path in options.ref_image], model=options.model,
        aspect_ratio=options.aspect_ratio, image_size=options.size or "1K",
        background=options.background)
    check_references(task)
    core.check_task(task)
    if task.output.exists() and not options.force:
        raise ImageError(f"{show_path(task.output)} sudah ada. Pakai --force untuk menimpanya.")
    if options.dry_run:
        print(f"AKAN   {show_path(task.output)} ({task.model})\n{task.prompt}")
        return 0
    key = find_api_key()
    if not key:
        return print_prompts_instead([task])
    run_task(Client(key), task)
    return 0


def fill(lines: list[str] | str, values: dict) -> str:
    text = "\n".join(lines) if isinstance(lines, list) else lines
    return text.format_map(values) if values else text


def plan_images(images: list[dict], defaults: dict, options: argparse.Namespace,
                texts: dict | None = None) -> list[ImageTask]:
    """Gambar lepas di luar susunan karakter x sheet: kuda, bos, dan acuan ras."""
    values = {key: "\n".join(value) if isinstance(value, list) else value
              for key, value in (texts or {}).items()}
    tasks = []
    for image in images:
        if options.only and image["id"] not in options.only:
            continue
        output = core.ROOT / image["output"]
        if output.exists() and not options.force:
            print(f"LEWATI {show_path(output)} sudah ada")
            continue
        tasks.append(ImageTask(
            prompt=fill(image["prompt"], {**values, **image.get("values", {})}), output=output,
            references=[core.ROOT / path for path in image["references"]],
            model=options.model, aspect_ratio=image["aspect_ratio"],
            image_size=defaults["image_size"], background=defaults["background"]))
    return tasks


def plan_portraits(portraits: dict, defaults: dict, options: argparse.Namespace) -> list[ImageTask]:
    """Potret dialog: semua `neutral` dulu (meniru sheet arah depan), lalu emosi lain yang
    meniru `neutral`-nya. Latarnya abu-abu terang karena potret ditampilkan apa adanya."""
    folder = core.ROOT / portraits["output_dir"]
    texts = {key: "\n".join(value) if isinstance(value, list) else value
             for key, value in portraits["texts"].items()}
    first, rest = [], []
    for person in portraits["characters"]:
        if options.only and person["id"] not in options.only:
            continue
        neutral = folder / f"{person['id']}_neutral.{portraits['extension']}"
        for emotion in portraits["emotions"]:
            output = folder / f"{person['id']}_{emotion}.{portraits['extension']}"
            if output.exists() and not options.force:
                print(f"LEWATI {show_path(output)} sudah ada")
                continue
            values = {**texts, **person, "emotion": emotion,
                      "expression": person.get("expressions", {}).get(
                          emotion, portraits["emotions"][emotion])}
            if emotion == "neutral":
                source = portraits["neutral"]
                references = [core.ROOT / path.format_map(person) for path in source["references"]]
            else:
                source = portraits["variant"]
                references = [neutral]
            task = ImageTask(
                prompt=fill(source["prompt"], values), output=output, references=references,
                model=options.model, aspect_ratio="1:1", image_size=defaults["image_size"],
                background=defaults["background"])
            (first if emotion == "neutral" else rest).append(task)
    return first + rest


def run_batch(options: argparse.Namespace) -> int:
    if options.prompt or options.prompt_file or options.output or options.ref_image:
        raise ImageError("--batch memakai prompt dan nama berkas dari konfigurasinya sendiri.")
    config = core.load_config(options.config)
    base = core.load_config(options.config.parent / config["base"])
    groups = options.group or GROUPS
    people = (base["characters"] if "character" in groups else []) + (
        config.get("npcs", []) if "npc" in groups else [])
    images = [image for image in config.get("images", [])
              if image.get("group", "horse") in groups]
    portraits = config.get("portraits") if "portrait" in groups else None
    portrait_ids = [person["id"] for person in portraits["characters"]] if portraits else []
    known = list(dict.fromkeys(
        [entry["id"] for entry in people + images] + portrait_ids))
    core.pick(known, options.only, "ID")

    batch = core.Batch({**base, "characters": people}, options.size, None)
    batch.defaults["model"] = options.model
    options.only = options.only or known
    stages = []
    if any(entry["id"] in options.only for entry in people):
        wanted = argparse.Namespace(
            only=[entry["id"] for entry in people if entry["id"] in options.only],
            sheet=options.sheet, force=options.force)
        stages = core.plan_batch(batch, wanted)
    # Acuan `before` yang dipakai tokoh terpilih ikut dibuat bila belum ada.
    wanted_refs = {path for entry in people if entry["id"] in options.only
                   for path in entry.get("references", [])}
    options.only = options.only + [
        image["id"] for image in images
        if image.get("before") and image["output"] in wanted_refs and image["id"] not in options.only]
    texts = config.get("texts", base.get("texts"))
    # `before`: acuan yang dipakai sheet tokoh (mis. bentuk ras), jadi dibuat paling awal.
    before = [] if options.sheet else plan_images(
        [image for image in images if image.get("before")], batch.defaults, options, texts)
    later = [image for image in images if not image.get("before")]
    after = [] if options.sheet else plan_images(
        [image for image in later if image.get("group", "horse") != "horse"],
        batch.defaults, options, texts)
    if portraits and not options.sheet:
        after += plan_portraits(portraits, batch.defaults, options)
    # Kuda hanya acuan bentuk, jadi paling akhir bila saldo tidak cukup untuk semuanya.
    if not options.sheet:
        after += plan_images(
            [image for image in later if image.get("group", "horse") == "horse"],
            batch.defaults, options, texts)
    if not stages and not before and not after:
        print("Tidak ada gambar yang perlu dibuat.")
        return 0

    for task in before:
        print(f"AKAN   {show_path(task.output)}")
        if options.show_prompts:
            print(f"{task.prompt}\n")
    core.check_plan(batch, stages, options.show_prompts, {task.output for task in before})
    for task in after:
        print(f"AKAN   {show_path(task.output)}")
        if options.show_prompts:
            print(f"{task.prompt}\n")
    count = sum(map(len, stages)) + len(before) + len(after)
    price = base.get("price_per_image_usd", {}).get(batch.defaults["image_size"])
    cost = f", perkiraan ${price * count:.2f}" if price and options.model == DEFAULT_MODEL else ""
    print(f"{count} gambar {batch.defaults['image_size']}{cost} ({options.model})")
    if options.dry_run:
        return 0
    key = find_api_key()
    if not key:
        planned = before + [batch.create_task(*item) for items in stages for item in items] + after
        return print_prompts_instead(planned)
    client = Client(key)
    if not options.yes and not confirm():
        print("Dibatalkan.")
        return 0

    failed: list[str] = []
    made: list[str] = []
    # Baru disusun saat gilirannya: arah lain memakai gambar arah depan yang baru jadi.
    makers = [lambda task=task: task for task in before]
    makers += [lambda item=item: batch.create_task(*item) for items in stages for item in items]
    makers += [lambda task=task: task for task in after]
    for index, make in enumerate(makers):
        if index:
            time.sleep(options.delay)
        task = make()
        try:
            core.check_task(task)
            run_task(client, task)
            made.append(show_path(task.output))
        except (ImageError, OSError) as error:
            failed.append(show_path(task.output))
            print(f"GAGAL  {show_path(task.output)}: {error}", file=sys.stderr, flush=True)
            if isinstance(error, FatalError):
                print("Batch dihentikan; gambar berikutnya akan gagal karena sebab yang sama.",
                      file=sys.stderr)
                break
    print(f"\nSelesai: {len(made)} berhasil, {len(failed)} gagal, "
          f"{count - len(made) - len(failed)} belum dicoba. Biaya ${client.spent:.4f}.")
    for title, names in (("Berhasil", made), ("Gagal", failed)):
        if names:
            print(f"{title}:")
            print("\n".join(f"  {name}" for name in names))
    if failed:
        print("Jalankan lagi tanpa --force untuk membuat yang belum ada saja.")
    return 1 if failed else 0


def confirm() -> bool:
    try:
        return input("Lanjutkan? [y/N] ").strip().lower() in ("y", "ya", "yes")
    except EOFError:
        return False


def run_check(options: argparse.Namespace) -> int:
    """Memeriksa kunci dan nama model tanpa membuat gambar, jadi tanpa biaya."""
    client = Client(get_api_key())
    info = client.send("GET", "/key").get("data", {})
    remaining = info.get("limit_remaining")
    limit = "tanpa batas khusus" if remaining is None else f"sisa batas ${remaining:.2f}"
    print(f"Kunci diterima: terpakai ${info.get('usage') or 0:.2f}, {limit}.")
    if options.model not in client.list_image_models():
        raise ImageError(client.describe_models(options.model).strip())
    print(f"Model {options.model} tersedia.")
    return 0


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Membuat gambar aset dengan Nano Banana 3 lewat OpenRouter. "
                    "Panduan: docs/openrouter.md")
    parser.add_argument("--model", default=DEFAULT_MODEL, help=f"bawaan: {DEFAULT_MODEL}")
    parser.add_argument("--size", choices=core.IMAGE_SIZES, help="bawaan: 1K")
    existing = parser.add_mutually_exclusive_group()
    existing.add_argument("--skip-existing", action="store_true",
                          help="batch melewati gambar yang sudah ada (sudah bawaannya)")
    existing.add_argument("--force", action="store_true", help="timpa hasil yang sudah ada")
    parser.add_argument("--dry-run", action="store_true", help="periksa saja, tanpa biaya")
    parser.add_argument("--check", action="store_true",
                        help="periksa kunci dan nama model, tanpa biaya")

    single = parser.add_argument_group("satu gambar")
    single.add_argument("--prompt", help="isi gambar, atau perubahan pada gambar referensi")
    single.add_argument("--prompt-file", type=Path, help="baca prompt dari berkas teks")
    single.add_argument("--output", type=Path, help=".png, .jpeg, atau .jpg")
    single.add_argument("--ref-image", type=Path, action="append", default=[],
                        help="gambar lokal yang ditiru atau disunting; boleh diulang")
    single.add_argument("--aspect-ratio", choices=core.ASPECT_RATIOS)
    single.add_argument("--background", choices=core.BACKGROUNDS, default="auto")

    batch = parser.add_argument_group("batch (Chapter 3 bawaan; Chapter 4: --config tools/openrouter_ch4.json)")
    batch.add_argument("--batch", action="store_true", help="semua gambar yang belum ada")
    batch.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    batch.add_argument("--group", nargs="+", choices=GROUPS, help="hanya kelompok ini")
    batch.add_argument("--only", nargs="+", metavar="ID", help="hanya ID ini")
    batch.add_argument("--sheet", nargs="+", metavar="SHEET",
                       help="hanya sheet ini, misalnya overworld_sheet")
    batch.add_argument("--show-prompts", action="store_true", help="tampilkan juga promptnya")
    batch.add_argument("--delay", type=float, default=2.0, metavar="DETIK",
                       help="jeda antarpermintaan (bawaan: 2)")
    batch.add_argument("--yes", action="store_true", help="jangan bertanya sebelum mulai")
    return parser.parse_args()


def main() -> int:
    options = parse_arguments()
    try:
        if options.check:
            return run_check(options)
        return run_batch(options) if options.batch else run_single(options)
    except (ImageError, OSError) as error:
        print(f"GAGAL  {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
