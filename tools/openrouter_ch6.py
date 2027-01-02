"""Membuat gambar Chapter 6 lewat OpenRouter, langsung dari empat berkas docs/chapter6_*_prompts.md. Grup `ch1` berisi
NPC cerita sampingan Chapter 1 (docs/chapter1_npcs_prompts.md).

Tiap gambar memotong saldo OpenRouter (sekitar $0,042), jadi skrip ini menanyakan dulu sebelum mulai. Yang sudah
ada dilewati, jadi perintah yang sama aman diulang. Tujuan dan lampiran tiap gambar dibaca dari baris "Simpan" dan
"Lampirkan" di atas promptnya.

    python tools/openrouter_ch6.py --dry-run
    python tools/openrouter_ch6.py --group npcs --star --kind map
    python tools/openrouter_ch6.py --only char_ch6_aveline
"""

import argparse
import re
import sys
import time
from dataclasses import dataclass

import nano_banana as core
import openrouter_nanobanana3 as openrouter

GROUPS = {
    "ch1": "docs/chapter1_npcs_prompts.md",
    "npcs": "docs/chapter6_npcs_prompts.md",
    "recruits": "docs/chapter6_characters_prompts.md",
    "monsters": "docs/chapter6_monsters_prompts.md",
    "bosses": "docs/chapter6_bosses_prompts.md",
}
PROMPT = re.compile(r"^Simpan → `([^`]+)`\n\nLampirkan → ([^\n]+)\n\n```text\n(.*?)\n```", re.S | re.M)
STAR = re.compile(r"^### .*?\(`(\w+)`\) ★$", re.M)
NAME = re.compile(r"(\w+?)_(overworld|battle)_(\w+)|(\w+)_(neutral|angry|sad|surprised|happy)")
# Urutan pengerjaan: gambar yang ditiru gambar lain dibuat lebih dulu.
KINDS = ["map", "directions", "battle", "portrait"]
PRICE = 0.042


@dataclass
class Picture:
    owner: str
    kind: str
    stage: int
    task: core.ImageTask

    @property
    def name(self) -> str:
        return self.task.output.stem


def identify(stem: str) -> tuple[str, str, int]:
    """Pemilik, jenis, dan urutan sebuah gambar menurut nama filenya."""
    owner, sheet, part, person, emotion = NAME.fullmatch(stem).groups()
    if person:
        return person, "portrait", 2 if emotion == "neutral" else 3
    if sheet == "battle":
        return owner, "battle", 2 if owner.startswith("boss_") else 1
    return owner, "map" if part == "sheet" else "directions", 0 if part == "sheet" else 1


def create_picture(output: str, references: list[str], prompt: str) -> Picture:
    owner, kind, stage = identify(core.Path(output).stem)
    return Picture(owner, kind, stage, core.ImageTask(
        prompt=prompt, output=core.ROOT / output, references=[core.ROOT / path for path in references],
        model=openrouter.DEFAULT_MODEL, aspect_ratio="1:1" if kind == "portrait" else "4:3", image_size="1K"))


def read_pictures(text: str) -> list[Picture]:
    """Semua gambar satu berkas. Prompt umum ber-`{id}` dipakai untuk tiap tokoh yang punya sprite peta di sana."""
    entries = [(output, re.findall(r"`([^`]+)`", references), prompt)
               for output, references, prompt in PROMPT.findall(text)]
    pictures = [create_picture(*entry) for entry in entries if "{id}" not in entry[0]]
    walkers = [picture.owner for picture in pictures if picture.kind == "map"]
    for output, references, prompt in entries:
        if "{id}" in output:
            pictures += [create_picture(output.replace("{id}", owner),
                                        [path.replace("{id}", owner) for path in references], prompt)
                         for owner in walkers]
    return pictures


def exists(picture: Picture) -> bool:
    output = picture.task.output
    # PNG di npc/ adalah gambar pengganti hasil recolor, bukan gambar mentah.
    return any(output.with_suffix(suffix).is_file() or (
        suffix != ".png" and (output.parent / "npc" / f"{output.stem}{suffix}").is_file()) for suffix in core.MIME_TYPES)


def use_existing_references(task: core.ImageTask) -> None:
    """Gambar yang dibuat manual boleh memakai akhiran lain (mis. .jpg), jadi lampirannya disesuaikan."""
    task.references = [next((other for suffix in core.MIME_TYPES
                             if not path.is_file() and (other := path.with_suffix(suffix)).is_file()), path)
                       for path in task.references]


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Membuat gambar Chapter 6 lewat OpenRouter.")
    parser.add_argument("--group", nargs="+", choices=GROUPS, default=list(GROUPS), help="hanya kelompok ini")
    parser.add_argument("--kind", nargs="+", choices=KINDS, default=KINDS,
                        help="map = sprite peta arah depan, directions = empat arah lain")
    parser.add_argument("--only", nargs="+", metavar="ID", help="hanya ID ini")
    parser.add_argument("--star", action="store_true", help="hanya NPC bertanda ★")
    parser.add_argument("--force", action="store_true", help="timpa gambar yang ada; wajib dengan --only")
    parser.add_argument("--limit", type=int, help="paling banyak sekian gambar")
    parser.add_argument("--delay", type=float, default=2.0, metavar="DETIK")
    parser.add_argument("--yes", action="store_true", help="jangan bertanya sebelum mulai")
    parser.add_argument("--dry-run", action="store_true", help="daftar saja, tanpa biaya")
    return parser.parse_args()


def plan(options: argparse.Namespace) -> list[Picture]:
    pictures, stars = [], set()
    for group in options.group:
        text = (core.ROOT / GROUPS[group]).read_text(encoding="utf-8")
        pictures += read_pictures(text)
        stars |= set(STAR.findall(text))
    core.pick(sorted({picture.owner for picture in pictures}), options.only, "ID")
    pictures = [picture for picture in pictures if picture.kind in options.kind
                and (not options.only or picture.owner in options.only)
                and (not options.star or picture.owner in stars)
                and (options.force or not exists(picture))]
    return sorted(pictures, key=lambda picture: picture.stage)[:options.limit]


def report(pictures: list[Picture]) -> None:
    """Daftar pekerjaan, termasuk lampiran yang belum ada dan tidak akan dibuat di sini."""
    coming = {picture.task.output for picture in pictures}
    for picture in pictures:
        use_existing_references(picture.task)
        missing = [core.show_path(path) for path in picture.task.references
                   if not path.is_file() and path not in coming]
        print(f"AKAN   {picture.name}" + (f"  (lampiran belum ada: {', '.join(missing)})" if missing else ""))
    print(f"{len(pictures)} gambar, sekitar ${len(pictures) * PRICE:.2f}")


def main() -> int:
    options = parse_arguments()
    if options.force and not options.only:
        sys.exit("--force harus dipakai bersama --only.")
    try:
        pictures = plan(options)
        report(pictures)
        if options.dry_run or not pictures:
            return 0
        client = openrouter.Client(openrouter.get_api_key())
    except core.ImageError as error:
        print(f"GAGAL  {error}", file=sys.stderr)
        return 1
    if not options.yes and not openrouter.confirm():
        return 0
    made = 0
    for index, picture in enumerate(pictures):
        if index:
            time.sleep(options.delay)
        try:
            use_existing_references(picture.task)
            core.check_task(picture.task)
            openrouter.run_task(client, picture.task)
            made += 1
        except (core.ImageError, OSError) as error:
            print(f"GAGAL  {picture.name}: {error}", file=sys.stderr, flush=True)
            if isinstance(error, openrouter.FatalError):
                break
    print(f"Selesai: {made} dari {len(pictures)} gambar, biaya ${client.spent:.4f}.")
    return 0 if made == len(pictures) else 1


if __name__ == "__main__":
    sys.exit(main())
