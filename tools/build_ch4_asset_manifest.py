"""Menulis docs/ch4_asset_manifest.md: daftar aset Chapter 4 dan statusnya.

Jalankan dari folder proyek setelah membuat atau mewarnai ulang gambar:

    python tools/build_ch4_asset_manifest.py

Sumbernya tools/openrouter_ch4.json (gambar baru lewat AI) dan tools/recolor_ch4_npcs.py (NPC
general hasil pewarnaan ulang). Status dibaca dari berkas yang benar-benar ada, jadi manifest ini
boleh dibuat ulang kapan saja.
"""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import recolor_ch4_npcs as recolor  # noqa: E402

CONFIG = ROOT / "tools/openrouter_ch4.json"
OUTPUT = ROOT / "docs/ch4_asset_manifest.md"
SPRITES = ROOT / "assets/sprites"
DIRECTIONS = ["overworld_sheet", "overworld_frontleft", "overworld_left", "overworld_backleft",
              "overworld_back"]


def mark(path: Path) -> str:
    return "ada" if path.is_file() else "**belum**"


def has_import(path: Path) -> str:
    return "ya" if Path(str(path) + ".import").is_file() else "belum"


def rel(path: Path) -> str:
    return path.relative_to(ROOT).as_posix()


def find_installed() -> tuple[list[str], list[str]]:
    """Sheet dan potret Chapter 4 yang dirujuk data game, dan yang belum."""
    text = "\n".join(path.read_text(encoding="utf-8")
                     for path in sorted((ROOT / "data/json").glob("*.json")))
    files = sorted({*SPRITES.glob("*ch4*.png"), *(SPRITES / "ch4/npc").glob("*.png"),
                    *(ROOT / "assets/portraits/ch4").glob("*.jpg")})
    used: list[str] = []
    unused: list[str] = []
    for path in files:
        res = "res://" + rel(path)
        prefix = res.rsplit("_", 1)[0] if path.suffix == ".jpg" else res
        (used if (res in text or f'"{prefix}"' in text) else unused).append(rel(path))
    return used, unused


def main() -> None:
    config = json.loads(CONFIG.read_text(encoding="utf-8"))
    base = json.loads((CONFIG.parent / config["base"]).read_text(encoding="utf-8"))
    raw = ROOT / base["output_dir"]
    portraits = config["portraits"]
    lines = [
        "# Manifest aset Chapter 4",
        "",
        "Dibuat oleh `tools/build_ch4_asset_manifest.py`; jangan disunting langsung. Jalankan lagi "
        "setelah batch atau pewarnaan ulang.",
        "",
        "Dua jenis aset:",
        "",
        "- **Generated (baru):** dibuat Nano Banana 3 lewat OpenRouter "
        "(`python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json`). "
        "Gambar mentah berlatar #00FF00 di `assets/sprites/ch4/` dan `assets/references/ch4/`; "
        "sheet siap pakai di `assets/sprites/` hasil `python tools/build_sprite_sheets.py --only "
        "char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_`. Potret di `assets/portraits/ch4/`.",
        "- **Recolor (pakai ulang):** NPC general dari sheet yang sudah ada, diwarnai ulang per kota "
        "tanpa AI oleh `python tools/recolor_ch4_npcs.py`, di `assets/sprites/ch4/npc/`.",
        "",
        "Filter Nearest: Godot 4 tidak menyimpan filter di `.import`; `CharacterSprite3D` (juga "
        "turunannya, `BattleSprite3D`) memasang `TEXTURE_FILTER_NEAREST` pada sprite. Potret "
        "adalah lukisan, jadi tampil dengan filter bawaan seperti potret Chapter 3. Berkas "
        "`.import` dibuat Godot (`--headless --import`) dengan setelan proyek: lossless, tanpa "
        "mipmap.",
        "",
        "## 1. Karakter (generated)",
        "",
        "| ID | Arah overworld mentah (5) | Battle mentah | Sheet overworld siap | Battle siap | Potret (5 emosi) |",
        "|---|---|---|---|---|---|",
    ]
    totals = {"generated": 0, "generated_done": 0, "recolor": 0, "recolor_done": 0}

    def count(kind: str, done: bool) -> None:
        totals[kind] += 1
        totals[f"{kind}_done"] += int(done)

    for person in base["characters"]:
        cid = person["id"]
        made = [(raw / f"{cid}_{name}.jpeg").is_file() for name in DIRECTIONS]
        for done in made:
            count("generated", done)
        battle_needed = "weapon" in person
        battle_raw = raw / f"{cid}_battle_sheet.jpeg"
        if battle_needed:
            count("generated", battle_raw.is_file())
        emotions = [(ROOT / portraits["output_dir"] / f"{cid}_{emotion}.{portraits['extension']}")
                    for emotion in portraits["emotions"]]
        for path in emotions:
            count("generated", path.is_file())
        lines.append(
            f"| `{cid}` | {sum(made)}/5 | {mark(battle_raw) if battle_needed else '-'} | "
            f"{mark(SPRITES / f'{cid}_overworld_sheet.png')} | "
            f"{mark(SPRITES / f'{cid}_battle_sheet.png') if battle_needed else '-'} | "
            f"{sum(path.is_file() for path in emotions)}/5 |")

    lines += ["", "## 2. Ras baru, musuh ras, bos, dan kuda (generated)", "",
              "| ID | Kelompok | Berkas | Status |", "|---|---|---|---|"]
    for npc in config.get("npcs", []):
        made = [(raw / f"{npc['id']}_{name}.jpeg").is_file() for name in DIRECTIONS]
        for done in made:
            count("generated", done)
        lines.append(f"| `{npc['id']}` | race (warga dasar) | `{rel(raw)}/{npc['id']}_overworld_*.jpeg` | "
                     f"{sum(made)}/5 arah |")
    for image in config["images"]:
        path = ROOT / image["output"]
        count("generated", path.is_file())
        lines.append(f"| `{image['id']}` | {image.get('group', 'horse')} | `{image['output']}` | {mark(path)} |")

    lines += ["", "## 3. NPC general Chapter 4 (recolor)", "",
              "Palet per kota ada di `TOWNS` pada `tools/recolor_ch4_npcs.py`. Kepala (40% atas siluet "
              "tiap frame) dan kulit tidak diwarnai ulang; alpha disalin persis.", "",
              "| Kota | ID | Sumber | `_sheet.png` | `_overworld_sheet.png` |", "|---|---|---|---|---|"]
    folder = SPRITES / "ch4" / "npc"
    for town, role, source in recolor.VARIANTS:
        target = f"npc_ch4_{town}_{role}"
        sheet = folder / f"{target}_sheet.png"
        overworld = folder / f"{target}_overworld_sheet.png"
        source_overworld = SPRITES / f"{source}_overworld_sheet.png"
        count("recolor", sheet.is_file() or overworld.is_file())
        lines.append(
            f"| {recolor.TOWNS[town]['name']} | `{target}` | `{source}` | {mark(sheet)} | "
            f"{mark(overworld) if source_overworld.is_file() or source.startswith('npc_ch4_') else '-'} |")

    used, unused = find_installed()
    lines += [
        "", "## 4. Terpasang di game", "",
        "Sheet dan potret yang dirujuk `data/json/` (path langsung, atau `portrait_prefix` untuk "
        "potret). Gambar mentah dan acuan tidak dimuat game, jadi tidak dihitung.", "",
        f"- Dirujuk data: {len(used)} berkas.",
        f"- Belum dirujuk: {len(unused)} berkas"
        + (":" if unused else "."),
    ]
    lines += [f"  - `{path}`" for path in unused]
    lines += [
        "", "## 5. Ringkasan", "",
        f"- Generated: {totals['generated_done']}/{totals['generated']} gambar mentah ada.",
        f"- Recolor: {totals['recolor_done']}/{totals['recolor']} NPC general ada.",
        "",
        "## 6. Melanjutkan", "",
        "1. `python tools/openrouter_nanobanana3.py --check` (gratis), lalu "
        "`python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json` membuat "
        "yang belum ada saja (`--skip-existing` adalah bawaannya).",
        "2. `python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_`",
        "3. `python tools/recolor_ch4_npcs.py` (warga Kobold dan Lycanthrope menunggu sheet dasarnya)",
        "4. `python tools/build_placeholder_sprites.py`, lalu `python tools/build_sprite_faces.py`",
        "5. Buka Godot (atau `--headless --import`) supaya `.import` dibuat, lalu jalankan lagi skrip ini.",
        "",
        "Kuda hanya acuan bentuk untuk `tools/build_horse_sprites.py`. Bos dan musuh ras sudah "
        "terdaftar di `monsters.json` dan `encounters.json` (lihat `docs/ch4_design.md` bagian 7).",
        "",
    ]
    OUTPUT.write_text("\n".join(lines), encoding="utf-8")
    print(f"BUAT   {rel(OUTPUT)}: generated {totals['generated_done']}/{totals['generated']}, "
          f"recolor {totals['recolor_done']}/{totals['recolor']}")


if __name__ == "__main__":
    main()
