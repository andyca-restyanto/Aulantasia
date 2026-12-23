"""Membuat sprite sementara Chapter 5 (Meridian Gate sampai Cinderhold) dengan mewarnai ulang sheet yang sudah ada (tanpa AI).

Jalankan dari folder proyek: python tools/recolor_ch5_npcs.py [--only cinder sigrun]
`--only` membatasinya ke ID yang memuat salah satu kata itu.
Memakai `recolor()` dari recolor_ch4_npcs.py. Hasil warga dan rekrutan di assets/sprites/ch5/npc/, sheet bos di
assets/sprites/. Hanya kainnya yang berganti warna; begitu gambar aslinya ada, arahkan `assets` tokohnya ke sana.
"""
import argparse
from pathlib import Path

import numpy as np
from PIL import Image

from recolor_ch4_npcs import SPRITES, recolor, save

OUTPUT = SPRITES / "ch5" / "npc"


def tone(hue, tint, sat=0.95, val=0.95, strength=0.3, spread=0.4):
    return {"hue": hue, "spread": spread, "sat": sat, "val": val, "tint": tint, "tint_strength": strength}


# Kain Selatan: jingga tanah, merah bata, kuning kunyit; warga Central di gerbang lebih biru dan hijau.
VARIANTS = {
    "npc_ch5_gate_innkeeper": ("npc_vaelen_innkeeper", tone(265, "#6A4E7C")),
    "npc_ch5_gate_item_seller": ("npc_ch3_pawnbroker", tone(150, "#3F6A58")),
    "npc_ch5_gate_smith": ("npc_aethelgard_armorer", tone(8, "#7A3A2C")),
    "npc_ch5_gate_wil": ("npc_misstown_dock_guard", tone(212, "#3E5E86")),
    "npc_ch5_gate_jonas": ("npc_vaelen_rune_seller", tone(212, "#3E5E86")),
    "npc_ch5_gate_perla": ("npc_frostgate_innkeeper", tone(205, "#3E6A86")),
    "npc_ch5_gate_dirk": ("npc_vaelen_rider", tone(218, "#44587E")),
    "npc_ch5_gate_jailer": ("npc_aethelgard_grocer", tone(228, "#3C4468")),
    "npc_ch5_gate_anselm": ("npc_vaelen_grocer", tone(32, "#B47A34")),
    "npc_ch5_gate_doria": ("npc_misstown_innkeeper", tone(345, "#A84C5C")),
    "npc_ch5_gate_rufus": ("npc_ch3_solis_innkeeper", tone(18, "#A4542E")),
    "npc_ch5_gate_boatman": ("npc_misstown_ferryman", tone(188, "#3C6E74")),
    "npc_ch5_gate_tollkeeper": ("npc_ch3_valenport_grocer", tone(225, "#4A5478")),
    "npc_ch5_gate_seamster": ("npc_misstown_grocer", tone(312, "#8C4E7E")),
    "npc_ch5_gate_drover": ("npc_vaelen_duke", tone(24, "#8A5630")),
    "npc_ch5_gate_teacher": ("npc_ch3_valenport_innkeeper", tone(276, "#5E4A7E")),
    "npc_ch5_gate_brewer": ("npc_aethelgard_innkeeper", tone(40, "#9A7434")),
    "npc_ch5_southern_merchant": ("npc_misstown_moneylender", tone(30, "#C07A2C")),
    "npc_ch5_southern_mother": ("npc_ch3_gildencross_innkeeper", tone(12, "#B0502E")),
    "npc_ch5_southern_refugee": ("npc_ch3_ren", tone(36, "#C08A3C")),
    # Amberfield: kuning gandum, cokelat tanah, hijau daun; Liga Tuan Tanah berhijau tua dan merah anggur.
    "npc_ch5_amber_marga": ("npc_sari", tone(44, "#B8862E")),
    "npc_ch5_amber_joren": ("npc_brindle_grocer", tone(38, "#C2A468")),
    "npc_ch5_amber_sella": ("npc_refugee", tone(96, "#7C8A3E")),
    "npc_ch5_amber_pim": ("npc_refugee_child", tone(40, "#C08A34")),
    "npc_ch5_amber_kees": ("npc_farmer", tone(48, "#B89A3E")),
    "npc_ch5_amber_farmer": ("npc_fisherman", tone(30, "#A8702E")),
    "npc_ch5_amber_femke": ("npc_oakhaven_grocer", tone(42, "#C49A3C")),
    "npc_ch5_amber_baltus": ("npc_tavern_keeper", tone(26, "#8E5A34")),
    "npc_ch5_amber_tilman": ("npc_forge_assistant", tone(200, "#4C6E7E")),
    "npc_ch5_amber_ottil": ("npc_ishwara_innkeeper", tone(46, "#C89A2E")),
    "npc_ch5_amber_hanno": ("npc_wounded_villager", tone(88, "#74803C")),
    "npc_ch5_amber_innkeeper": ("npc_brindle_innkeeper", tone(20, "#A85E30")),
    "npc_ch5_amber_item_seller": ("npc_misstown_rune_seller", tone(50, "#B8963A")),
    "npc_ch5_amber_guard": ("npc_misstown_dock_guard", tone(150, "#2E5A46", val=0.85)),
    "npc_ch5_amber_guard_tall": ("npc_vaelen_rider", tone(150, "#2E5A46", val=0.85)),
    "npc_ch5_baron_crane": ("npc_misstown_mayor", tone(152, "#2E5C44", sat=1.05, val=0.9)),
    "npc_ch5_amber_landowner": ("npc_ishwara_tailor", tone(350, "#7E2E3E")),
    "npc_ch5_amber_landlady": ("npc_ch3_valenport_innkeeper", tone(345, "#8A3048")),
    # Willowmere: biru danau, hijau willow, abu-abu kayu basah.
    "npc_ch5_willow_maelis": ("npc_ch3_spire_innkeeper", tone(172, "#3E6E68")),
    "npc_ch5_willow_birger": ("npc_vaelen_armorer", tone(200, "#3C6478")),
    "npc_ch5_willow_halvar": ("npc_fisherman", tone(152, "#3E6E58")),
    "npc_ch5_willow_nils": ("npc_village_child", tone(196, "#3E7A8E")),
    "npc_ch5_willow_tove": ("npc_refugee_child", tone(160, "#4E8A74")),
    "npc_ch5_willow_ida": ("npc_ch4_oakhaven_hollow_child", tone(205, "#5A86A8")),
    "npc_ch5_willow_innkeeper": ("npc_misstown_grocer", tone(178, "#3E7C7A")),
    "npc_ch5_willow_item_seller": ("npc_aethelgard_rune_seller", tone(128, "#4E7A4E")),
    "npc_ch5_willow_rune_seller": ("npc_sylvanveil_rune_seller", tone(192, "#3A7488")),
    "npc_ch5_willow_sten": ("npc_misstown_ferryman", tone(214, "#4A6488")),
    "npc_ch5_willow_ragna": ("npc_ch3_ironhollow_innkeeper", tone(202, "#3E6A86")),
    "npc_ch5_willow_alva": ("npc_vaelen_innkeeper", tone(142, "#547C54")),
    "npc_ch5_willow_jorun": ("npc_ch3_solis_innkeeper", tone(188, "#4C7A82")),
    "npc_ch5_willow_linde": ("npc_misstown_innkeeper", tone(98, "#6E8448")),
    # Dustmarch: merah bata, kunyit, dan biru celupan para pengembara gurun.
    "npc_ch5_dust_idris": ("npc_vaelen_duke", tone(14, "#8A4A2E")),
    "npc_ch5_dust_tarek": ("npc_vaelen_rider", tone(192, "#3E6A7A")),
    "npc_ch5_dust_basim": ("npc_misstown_dock_guard", tone(345, "#7A3E4A")),
    "npc_ch5_dust_safiya": ("npc_ch3_ironhollow_innkeeper", tone(262, "#6A5A8A")),
    "npc_ch5_dust_yusra": ("npc_ch4_oakhaven_hollow_child", tone(28, "#C07A3A")),
    "npc_ch5_dust_innkeeper": ("npc_tavern_keeper", tone(20, "#9A5A34")),
    "npc_ch5_dust_item_seller": ("npc_ch3_solis_grocer", tone(16, "#B0572E")),
    "npc_ch5_dust_armor_seller": ("npc_misstown_armorer", tone(46, "#7A6A3A")),
    "npc_ch5_dust_rune_seller": ("npc_ch3_spire_rune_seller", tone(252, "#5A4A86")),
    "npc_ch5_dust_guard": ("npc_gate_guard", tone(230, "#5A5A66", sat=0.5, val=0.85)),
    "npc_ch5_dust_zaina": ("npc_ch3_gildencross_innkeeper", tone(338, "#A0486A")),
    "npc_ch5_dust_rashid": ("npc_misstown_moneylender", tone(228, "#4A5AA0")),
    "npc_ch5_dust_yazid": ("npc_farmer", tone(42, "#94793E")),
    "npc_ch5_dust_umar": ("npc_vaelen_grocer", tone(190, "#3E7A86")),
    "npc_ch5_dust_harun": ("npc_village_elder", tone(26, "#7A6A5A")),
    # Pasukan Marsekal Drace di Cinderhold.
    "npc_ch5_cinder_kessel": ("npc_zepharion_officer", tone(345, "#5E2A3A", val=0.9)),
    "npc_ch5_cinder_soldier": ("npc_misstown_dock_guard", tone(235, "#34344A", sat=0.6, val=0.7)),
    "char_ch5_zahra": ("char_ch2_lyra", tone(10, "#B8442E", sat=1.2, strength=0.5)),
    "char_ch5_nahla": ("npc_ch3_valenport_innkeeper", tone(262, "#5A3E8E", sat=1.1, strength=0.45)),
    "char_ch5_odalys": ("char_ch3_helena", tone(190, "#2F7E92", sat=1.2, strength=0.5)),
    "char_ch5_linnea": ("npc_ch3_spire_rune_seller", tone(112, "#4E8A3E", sat=1.05, strength=0.4)),
    "char_ch5_hesta": ("char_ch4_nerys", tone(42, "#C8952E", sat=1.1, strength=0.4)),
    "char_ch5_oswin": ("npc_village_elder", tone(76, "#7E8436")),
    "char_ch5_ines": ("npc_ch3_ironhollow_innkeeper", tone(182, "#2F7A80", sat=1.1)),
    "char_ch5_pippa": ("npc_ch3_solis_grocer", tone(14, "#C0522E", sat=1.1)),
}
# Cinderhold: hanya Dwarf. Warnanya abu besi, merah bara, dan tembaga; badannya dibentuk `dwarf_body()`.
DWARVES = {
    "npc_ch5_cinder_brokk": ("npc_misstown_armorer", tone(12, "#8E3E26")),
    "npc_ch5_cinder_haldis": ("npc_vaelen_innkeeper", tone(352, "#7A3440")),
    "npc_ch5_cinder_gudrik": ("npc_frostgate_grocer", tone(28, "#7A5636")),
    "npc_ch5_cinder_innkeeper": ("npc_misstown_innkeeper", tone(24, "#A8622E")),
    "npc_ch5_cinder_armor_seller": ("npc_vaelen_armorer", tone(20, "#6E4632", sat=0.8)),
    "npc_ch5_cinder_smith": ("npc_aethelgard_armorer", tone(6, "#7E3428")),
    "npc_ch5_cinder_hilda": ("npc_ch3_solis_innkeeper", tone(46, "#A8842E")),
    "npc_ch5_cinder_odd": ("npc_misstown_ferryman", tone(16, "#7C4A34")),
    "npc_ch5_cinder_runa": ("npc_misstown_grocer", tone(336, "#94485C")),
    "npc_ch5_cinder_embla": ("npc_frostgate_innkeeper", tone(142, "#4E7058")),
    "npc_ch5_cinder_stig": ("npc_aethelgard_grocer", tone(34, "#96703A")),
    "npc_ch5_cinder_striker": ("npc_vaelen_grocer", tone(10, "#743C30")),
    "npc_ch5_cinder_stoker": ("npc_misstown_dock_guard", tone(212, "#46566A")),
    "npc_ch5_cinder_child": ("npc_ch4_oakhaven_hollow_child", tone(20, "#A85A34")),
    "npc_ch5_deep_morgrund": ("npc_frostgate_captain", tone(268, "#5A4478", strength=0.4)),
    "npc_ch5_deep_ulfa": ("npc_aethelgard_commander", tone(352, "#8E3440", strength=0.4)),
    "npc_ch5_deep_sunniva": ("npc_central_villager", tone(44, "#A07C30")),
    "npc_ch5_deep_kettil": ("npc_ch3_ironhollow_armorer", tone(168, "#3E7064")),
    "npc_ch5_deep_borek": ("npc_ch3_council_envoy", tone(150, "#3E6A50")),
    "npc_ch5_deep_torvald": ("npc_misstown_armorer", tone(292, "#64447A")),
    "npc_ch5_deep_sif": ("npc_ch4_oakhaven_hollow_child", tone(272, "#6A5092")),
    "npc_ch5_deep_arnora": ("npc_vaelen_innkeeper", tone(186, "#3A6E7A")),
    "npc_ch5_deep_solveig": ("npc_central_villager", tone(228, "#4C5C8E")),
    "npc_ch5_deep_runolf": ("npc_aethelgard_armorer", tone(30, "#8E6A44", sat=0.7)),
    "npc_ch5_deep_innkeeper": ("npc_ch3_solis_innkeeper", tone(202, "#3E6884")),
    "npc_ch5_deep_item_seller": ("npc_frostgate_grocer", tone(120, "#4E7440")),
    "npc_ch5_deep_armor_seller": ("npc_misstown_armorer", tone(206, "#46607A")),
    "npc_ch5_deep_rune_seller": ("npc_misstown_innkeeper", tone(280, "#6E4C8C")),
    "npc_ch5_deep_smith": ("npc_vaelen_armorer", tone(18, "#8E4C2C")),
    "npc_ch5_deep_lampwright": ("npc_aethelgard_grocer", tone(48, "#A8882E")),
    "npc_ch5_deep_ropemaker": ("npc_misstown_ferryman", tone(92, "#64763A")),
    "npc_ch5_deep_widow": ("npc_vaelen_innkeeper", tone(240, "#4A4C74", sat=0.7)),
    "npc_ch5_deep_clerk": ("npc_misstown_customs", tone(26, "#8A5A34")),
    "npc_ch5_deep_miner": ("npc_misstown_dock_guard", tone(34, "#8A6A3A")),
    "npc_ch5_deep_child": ("npc_ch4_oakhaven_hollow_child", tone(154, "#3E8068")),
    "char_ch5_gimble": ("npc_misstown_ferryman", tone(24, "#B8702C", sat=1.1, strength=0.4)),
    "char_ch5_hargrim": ("char_ch3_stonehand", tone(210, "#4A5C78", strength=0.4)),
    "char_ch5_dagna": ("npc_ch3_ironhollow_innkeeper", tone(286, "#6E4A86", sat=1.1, strength=0.42)),
    "char_ch5_sigrun": ("char_ch4_wren", tone(4, "#8E3432", sat=1.1, strength=0.45)),
}
# Kepala Dwarf tetap, badannya dipendekkan dan dilebarkan. Angkanya bagian dari tinggi dan lebar aslinya.
DWARF_HEAD, DWARF_HEIGHT, DWARF_WIDTH = 0.42, 0.7, 1.16
# Sheet peta dan sheet arena yang disimpan di assets/sprites/.
BATTLERS = {
    "boss_ch5_brusk": ("boss_ch2_misstown_commander", tone(30, "#6E5432", sat=0.8, val=0.9, strength=0.45)),
    "boss_ch5_iron_reaper": ("boss_ch4_soul_excavator", tone(38, "#B8842C", sat=1.1, val=1.05, strength=0.55)),
    "boss_ch5_ember_warden": ("boss_aethelgard_construct", tone(16, "#B8481E", sat=1.25, val=1.0, strength=0.6)),
    "boss_ch5_morgrund": ("boss_ch3_northwatch_warden", tone(272, "#6A4E96", strength=0.45)),
    "boss_ch5_rotroot": ("mon_ch3_rime_weaver", tone(84, "#5E6E2A", sat=1.2, val=0.72, strength=0.75)),
}


# Warna untuk bagian pucat yang tidak kena `tone()`.
STAINS = {"boss_ch5_rotroot": "#6E5A34"}


def find_source(name):
    """Sheet asal dari assets/sprites/, atau dari warga Chapter 4."""
    path = SPRITES / name
    return path if path.exists() else SPRITES / "ch4" / "npc" / name


def stain(image, tint):
    """Bagian yang nyaris tak berwarna (mis. perut kristal) ikut diwarnai menurut terang gelapnya."""
    pixels = np.asarray(image.convert("RGBA")).astype(float)
    color = np.array([int(tint[i:i + 2], 16) for i in (1, 3, 5)], float)
    light = pixels[..., :3].mean(axis=-1, keepdims=True) / 255.0
    spread = np.ptp(pixels[..., :3], axis=-1, keepdims=True)
    amount = np.clip((90.0 - spread) / 50.0, 0.0, 1.0) * 0.85
    pixels[..., :3] = pixels[..., :3] * (1 - amount) + np.clip(color * (0.25 + light * 1.1), 0, 255) * amount
    return Image.fromarray(pixels.round().astype("uint8"), "RGBA")


def heat(image):
    """Cahaya biru dan ungu menjadi bara jingga di semua frame."""
    pixels = np.asarray(image.convert("RGBA")).astype(float)
    red, green, blue = pixels[..., 0], pixels[..., 1], pixels[..., 2]
    glow = np.clip((blue - np.minimum(red, green) - 18.0) / 40.0, 0.0, 1.0) * (blue >= red * 0.95)
    light = pixels[..., :3].max(axis=-1)
    ember = np.stack([light * 1.05, light * light / 255.0 * 0.66, light * 0.14], axis=-1)
    pixels[..., :3] = pixels[..., :3] * (1 - glow[..., None]) + np.clip(ember, 0, 255) * glow[..., None]
    return Image.fromarray(pixels.round().astype("uint8"), "RGBA")


def dwarf_body(image, columns, rows, shorten_only=False):
    """Setiap frame: kepala utuh, badan `DWARF_HEIGHT` kali tinggi dan `DWARF_WIDTH` kali lebar, telapak kaki tetap."""
    source = image.convert("RGBA")
    frame_w, frame_h = source.width // columns, source.height // rows
    result = Image.new("RGBA", source.size)
    # Batas kepala diambil dari frame pertama supaya tidak bergoyang antarframe.
    first = source.crop((0, 0, frame_w, frame_h)).getbbox()
    head_size = round((first[3] - first[1]) * DWARF_HEAD)
    for row in range(rows):
        for column in range(columns):
            left, top = column * frame_w, row * frame_h
            frame = source.crop((left, top, left + frame_w, top + frame_h))
            box = frame.getbbox()
            if box is None:
                continue
            cut = min(box[1] + head_size, box[3] - 2)
            body = frame.crop((0, cut, frame_w, box[3]))
            height, width = max(round(body.height * DWARF_HEIGHT), 1), round(frame_w * (1.0 if shorten_only else DWARF_WIDTH))
            body = body.resize((width, height), Image.NEAREST)
            shift = (width - frame_w) // 2
            body = body.crop((shift, 0, shift + frame_w, height))
            canvas = Image.new("RGBA", (frame_w, frame_h))
            canvas.paste(body, (0, box[3] - height))
            head = frame.crop((0, 0, frame_w, cut))
            canvas.alpha_composite(head, (0, box[3] - height - cut))
            result.paste(canvas, (left, top))
    return result


ONLY = []
# Petarung berbadan Dwarf di antara BATTLERS.
DWARF_BATTLERS = {"boss_ch5_morgrund"}


def write(source_path, target_path, palette, tint="", grid=None):
    if ONLY and not any(word in target_path.name for word in ONLY):
        return
    if not source_path.exists():
        print("LEWAT ", source_path, "(belum ada)")
        return
    with Image.open(source_path) as source:
        source.load()
        result, _softened = recolor(heat(source) if "ember" in target_path.name else source, palette)
        if tint:
            result = stain(result, tint)
        if grid:
            result = dwarf_body(result, *grid)
        save(result, target_path, source, f"{source_path.name}, sementara Chapter 5")
    print("BUAT  ", target_path.as_posix())


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", nargs="*", default=[])
    ONLY.extend(parser.parse_args().only)
    for target, (source_id, palette) in VARIANTS.items():
        for suffix in ("sheet", "overworld_sheet"):
            write(find_source(f"{source_id}_{suffix}.png"), OUTPUT / f"{target}_{suffix}.png", palette)
    for target, (source_id, palette) in DWARVES.items():
        for suffix, grid in (("sheet", (4, 8)), ("overworld_sheet", (4, 15))):
            write(find_source(f"{source_id}_{suffix}.png"), OUTPUT / f"{target}_{suffix}.png", palette, grid=grid)
    for target, (source_id, palette) in BATTLERS.items():
        for suffix, grid in (("sheet", (4, 8)), ("battle_sheet", (4, 3))):
            write(SPRITES / f"{source_id}_{suffix}.png", SPRITES / f"{target}_{suffix}.png", palette, STAINS.get(target, ""),
                  grid if target in DWARF_BATTLERS else None)
    # Rekrutan petarung juga butuh sheet arena.
    for fighter in ("char_ch5_hesta", "char_ch5_odalys", "char_ch5_zahra"):
        source_id, palette = VARIANTS[fighter]
        write(SPRITES / f"{source_id}_battle_sheet.png", OUTPUT / f"{fighter}_battle_sheet.png", palette)
    # Hargrim meminjam palu Pengawas Tungku; badannya memang sudah pendek dan lebar.
    write(SPRITES / "boss_ch3_furnace_overseer_battle_sheet.png", OUTPUT / "char_ch5_hargrim_battle_sheet.png",
          DWARVES["char_ch5_hargrim"][1], grid=(4, 3))
    source_id, palette = DWARVES["char_ch5_sigrun"]
    write(SPRITES / f"{source_id}_battle_sheet.png", OUTPUT / "char_ch5_sigrun_battle_sheet.png", palette, grid=(4, 3))
