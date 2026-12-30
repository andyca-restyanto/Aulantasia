"""Membuat sheet peta NPC Chapter 5 lewat OpenRouter, langsung dari docs/chapter5_npcs_prompts.md.

Tiap gambar memotong saldo OpenRouter (sekitar $0,042). Yang sudah ada dilewati, jadi perintah yang
sama aman diulang. NPC bertanda ★ didahulukan, lalu ☆. Hasil mentahnya di assets/sprites/ch5/.

    python tools/openrouter_ch5_npcs.py --dry-run
    python tools/openrouter_ch5_npcs.py --only npc_ch5_gate_wil
    python tools/openrouter_ch5_npcs.py --limit 10
    python tools/openrouter_ch5_npcs.py --star --directions frontleft left backleft back
"""

import argparse
import re
import sys
import time

import nano_banana as core
import openrouter_nanobanana3 as openrouter

PROMPTS = core.ROOT / "docs/chapter5_npcs_prompts.md"
OUTPUT = core.ROOT / "assets/sprites/ch5"
STYLE_SHEET = core.ROOT / "assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg"
KOBOLD_SHEET = core.ROOT / "assets/references/ch4/race_kobold.jpeg"
DIRECTIONS = ["frontleft", "left", "backleft", "back"]
NPC = re.compile(r"^### .*?\(`(npc_ch5_\w+)`\)( [★☆])?\n(.*?)```text\n(.*?)\n```", re.S | re.M)
DIRECTION = re.compile(r"^\*\*(\w+)\*\* → simpan .*?\n\n```text\n(.*?)\n```", re.S | re.M)
SECTION = re.compile(r"^### .*?\(`(npc_ch5_\w+)`\).*?\n(.*?)(?=^##|\Z)", re.S | re.M)
GENERAL = "## Empat arah lain"
UNIFORM = re.compile(r"Seragamnya .*?`(npc_ch5_\w+)`")
# Hanya pengantar tiap lampiran; deskripsi tokohnya tetap persis seperti di berkas prompt.
KOBOLD_NOTE = ("The SECOND attached image shows ONLY the KOBOLD body plan (short reptilian humanoid, "
               "scaled snout, short tail, clawed hands): copy the anatomy, ignore its layout, clothes and colors.")
UNIFORM_NOTE = ("The LAST attached image shows a colleague in the same UNIFORM: match the uniform's cut "
                "and colors, but the face, hair and build are those described below.")


def find_image(name: str):
    # PNG di npc/ adalah gambar pengganti hasil recolor, bukan gambar mentah.
    return next((path for folder in (OUTPUT, OUTPUT / "npc") for suffix in core.MIME_TYPES
                 if (folder == OUTPUT or suffix != ".png")
                 and (path := folder / f"{name}{suffix}").is_file()), None)


def read_npcs(text: str) -> list[dict]:
    npcs = []
    for who, star, notes, prompt in NPC.findall(text):
        # Gambar depannya sudah jadi dan promptnya dihapus: yang tertangkap prompt arah lain.
        has_front = "Simpan → " in notes
        uniform = UNIFORM.search(notes)
        npcs.append({"id": who, "star": star == " ★", "story": bool(star),
                     "prompt": prompt if has_front else "",
                     "uniform": uniform.group(1) if uniform else None,
                     "kobold": "kobold" in prompt.lower()})
    return sorted(npcs, key=lambda npc: (not npc["star"], not npc["story"]))


def read_directions(text: str) -> tuple[dict[str, str], dict[str, dict[str, str]]]:
    """Prompt arah yang umum, lalu milik tiap NPC. NPC tanpa prompt sendiri memakai yang umum."""
    general = dict(DIRECTION.findall(text[text.index(GENERAL):]))
    return general, {who: dict(DIRECTION.findall(body)) for who, body in SECTION.findall(text)}


def create_front(npc: dict) -> core.ImageTask:
    references, notes = [STYLE_SHEET], []
    if npc["kobold"]:
        references.append(KOBOLD_SHEET)
        notes.append(KOBOLD_NOTE)
    uniform = find_image(f"{npc['uniform']}_overworld_sheet") if npc["uniform"] else None
    if uniform:
        references.append(uniform)
        notes.append(UNIFORM_NOTE)
    prompt = npc["prompt"]
    if notes:
        prompt = prompt.replace("Use the attached sheet", "Use the FIRST attached sheet", 1)
        prompt = prompt.replace("\nCHARACTER:", "\n" + "\n".join(notes) + "\nCHARACTER:", 1)
    return create_task(npc["id"], "sheet", prompt, references)


def create_task(who: str, sheet: str, prompt: str, references: list) -> core.ImageTask:
    return core.ImageTask(
        prompt=prompt, output=OUTPUT / f"{who}_overworld_{sheet}.jpeg", references=references,
        model=openrouter.DEFAULT_MODEL, aspect_ratio="4:3", image_size="1K")


def plan(npcs: list[dict], directions: list[str], prompts: tuple, is_forced: bool = False) -> list:
    """Pembuat tugas, disusun baru saat gilirannya karena bisa meniru gambar yang baru jadi."""
    general, own = prompts
    tasks = []
    for npc in npcs:
        for sheet in directions or ["sheet"]:
            name = f"{npc['id']}_overworld_{sheet}"
            if find_image(name) and not is_forced:
                continue
            if not directions:
                if not npc["prompt"]:
                    print(f"LEWATI {name}: prompt depannya sudah dihapus dari dokumen")
                    continue
                tasks.append((name, lambda npc=npc: create_front(npc)))
                continue
            front = find_image(f"{npc['id']}_overworld_sheet")
            if front is None:
                print(f"LEWATI {name}: gambar depannya belum ada")
                continue
            tasks.append((name, lambda npc=npc, sheet=sheet, front=front: create_task(
                npc["id"], sheet, own.get(npc["id"], {}).get(sheet, general[sheet]), [front])))
    return tasks


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Membuat sheet peta NPC Chapter 5 lewat OpenRouter.")
    parser.add_argument("--only", nargs="+", metavar="ID", help="hanya ID ini")
    parser.add_argument("--star", action="store_true", help="hanya NPC bertanda ★")
    parser.add_argument("--story", action="store_true", help="hanya NPC cerita, bertanda ★ atau ☆")
    parser.add_argument("--directions", nargs="+", choices=DIRECTIONS,
                        help="buat arah lain dari gambar depan yang sudah ada")
    parser.add_argument("--force", action="store_true", help="timpa gambar yang ada; wajib dengan --only")
    parser.add_argument("--limit", type=int, help="paling banyak sekian gambar")
    parser.add_argument("--delay", type=float, default=2.0, metavar="DETIK")
    parser.add_argument("--dry-run", action="store_true", help="daftar saja, tanpa biaya")
    return parser.parse_args()


def main() -> int:
    options = parse_arguments()
    if options.force and not options.only:
        sys.exit("--force harus dipakai bersama --only.")
    text = PROMPTS.read_text(encoding="utf-8")
    npcs = read_npcs(text)
    try:
        core.pick([npc["id"] for npc in npcs], options.only, "ID")
        npcs = [npc for npc in npcs if (not options.only or npc["id"] in options.only)
                and (npc["star"] or not options.star)
                and (npc["story"] or not options.story)]
        tasks = plan(npcs, options.directions or [], read_directions(text), options.force)
        tasks = tasks[:options.limit]
        for name, _ in tasks:
            print(f"AKAN   {name}")
        print(f"{len(tasks)} gambar dari {len(npcs)} NPC")
        if options.dry_run or not tasks:
            return 0
        client = openrouter.Client(openrouter.get_api_key())
    except core.ImageError as error:
        print(f"GAGAL  {error}", file=sys.stderr)
        return 1
    made = 0
    for index, (name, make) in enumerate(tasks):
        if index:
            time.sleep(options.delay)
        try:
            task = make()
            core.check_task(task)
            openrouter.run_task(client, task)
            made += 1
        except (core.ImageError, OSError) as error:
            print(f"GAGAL  {name}: {error}", file=sys.stderr, flush=True)
            if isinstance(error, openrouter.FatalError):
                break
    print(f"Selesai: {made} dari {len(tasks)} gambar, biaya ${client.spent:.4f}.")
    return 0 if made == len(tasks) else 1


if __name__ == "__main__":
    sys.exit(main())
