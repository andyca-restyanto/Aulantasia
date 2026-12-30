"""Mengarahkan data game dari gambar sementara Chapter 6 ke gambar aslinya.

Hanya mengubah tokoh yang gambar mentahnya sudah ada di assets/sprites/ch6/ (atau ch6/npc/) dan sudah dipotong oleh
tools/build_sprite_sheets.py, jadi aman dijalankan berulang kali. Jalankan dari folder proyek:

    python tools/link_ch6_art.py [--dry-run]
"""

import argparse
import json
import re
from pathlib import Path

DATA = Path("data/json")
SPRITES = Path("assets/sprites")
RAW = SPRITES / "ch6"
FILES = ["characters", "npcs", "monsters"]
ENTRY = re.compile(r'"id": "(\w+_ch6_\w+)"')
ASSETS = re.compile(r'^( *)"assets": (\{[^{}]*\})', re.M)
# Musuh yang tadinya hanya punya sheet jalan belum punya keterangan sheet pertarungan.
BATTLE_SPRITE = {
    "hframes": 4, "vframes": 3, "stance": [0, 1, 2, 3], "windup": [4, 5, 6, 7], "strike": [8, 9, 10],
    "recover": 11, "stance_fps": 4, "drawn_direction": -1}


def has_raw(name: str) -> bool:
    # PNG di npc/ adalah gambar pengganti hasil recolor, bukan gambar mentah.
    return any((RAW / f"{name}.{suffix}").exists() for suffix in ("jpeg", "jpg", "webp", "png")) or any(
        (RAW / "npc" / f"{name}.{suffix}").exists() for suffix in ("jpeg", "jpg", "webp"))


def get_new_assets(owner: str, assets: dict) -> dict:
    # Yang baru punya gambar depan dilengkapi build_placeholder_sprites.py sesudah ini, kecuali bos.
    has_map = has_raw(f"{owner}_overworld_sheet") and (
        not owner.startswith("boss_") or (SPRITES / f"{owner}_overworld_sheet.png").exists())
    has_battle = has_raw(f"{owner}_battle_sheet") and (SPRITES / f"{owner}_battle_sheet.png").exists()
    result = dict(assets)
    if has_map:
        result["overworld_sprite"] = f"res://{SPRITES.as_posix()}/{owner}_overworld_sheet.png"
    if has_battle:
        result["battle_sheet"] = f"res://{SPRITES.as_posix()}/{owner}_battle_sheet.png"
    # Sheet jalan disusun dari sprite peta, atau dari sheet pertarungan bila musuhnya tidak punya sprite peta.
    if has_map or (has_battle and "overworld_sprite" not in assets and not owner.startswith("char_")):
        result["sprite_sheet"] = f"res://{SPRITES.as_posix()}/{owner}_sheet.png"
    return result


def link(text: str) -> tuple[str, list[str]]:
    changed = []
    position = 0
    while match := ENTRY.search(text, position):
        owner = match.group(1)
        found = ASSETS.search(text, match.end())
        position = match.end()
        following = ENTRY.search(text, match.end())
        if found is None or (following and following.start() < found.start()):
            continue
        indent, old = found.group(1), json.loads(found.group(2))
        new = get_new_assets(owner, old)
        if new == old:
            continue
        block = format_field("assets", new, indent)
        if "battle_sheet" in new and '"battle_sprite"' not in text[match.end():found.start()]:
            block = f"{format_field('battle_sprite', BATTLE_SPRITE, indent)},\n{block}"
        text = text[:found.start()] + block + text[found.end():]
        changed.append(owner)
    return text, changed


def format_field(key: str, value: dict, indent: str) -> str:
    return f'{indent}"{key}": ' + json.dumps(value, ensure_ascii=False, indent=2).replace("\n", "\n" + indent)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mengarahkan data game ke gambar asli Chapter 6.")
    parser.add_argument("--dry-run", action="store_true", help="tampilkan saja, tanpa mengubah data")
    options = parser.parse_args()
    for name in FILES:
        path = DATA / f"{name}.json"
        text, changed = link(path.read_bytes().decode("utf-8"))
        json.loads(text)
        for owner in changed:
            print(f"{'AKAN DIUBAH' if options.dry_run else 'DIUBAH'}  {name}.json: {owner}")
        if changed and not options.dry_run:
            path.write_bytes(text.encode("utf-8"))
        if not changed:
            print(f"{name}.json: tidak ada yang perlu diubah")


if __name__ == "__main__":
    main()
