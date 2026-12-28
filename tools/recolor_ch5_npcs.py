"""Membuat sprite sementara Chapter 5 (Meridian Gate sampai Palmreach) dengan mewarnai ulang sheet yang sudah ada (tanpa AI).

Jalankan dari folder proyek: python tools/recolor_ch5_npcs.py [--only cinder sigrun]
`--only` membatasinya ke ID yang memuat salah satu kata itu.
Memakai `recolor()` dari recolor_ch4_npcs.py. Hasil warga dan rekrutan di assets/sprites/ch5/npc/, sheet bos di
assets/sprites/. Hanya kainnya yang berganti warna. Yang gambar aslinya sudah ada (tools/build_sprite_sheets.py) dilewati.
"""
import argparse
import os
from multiprocessing import Pool
from pathlib import Path

import numpy as np
from PIL import Image

import recolor_ch4_npcs as palettes
from build_sprite_sheets import find_source as find_raw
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
    # Warga acak ladang: tubuhnya dari NPC lain yang kelima arahnya digambar, bukan dari tokoh Gema.
    "npc_ch5_amber_field_watch": ("npc_ch5_amber_tilman", tone(96, "#6E7C34", strength=0.45)),
    "npc_ch5_amber_field_mother": ("npc_ch5_gate_doria", tone(34, "#B8862E", strength=0.45)),
    "npc_ch5_amber_field_smith": ("npc_ch5_raven_mason", tone(14, "#96482E", strength=0.45)),
    "npc_ch5_amber_field_widow": ("npc_ch5_willow_ragna", tone(18, "#A4582E", strength=0.5)),
    "npc_ch5_amber_field_hand": ("npc_ch5_willow_halvar", tone(42, "#B08A34", strength=0.5)),
    "npc_ch5_amber_field_visitor": ("npc_ch5_gate_perla", tone(110, "#6A7E3A", strength=0.45)),
    "npc_ch5_amber_field_seller": ("npc_ch5_gate_jonas", tone(38, "#B0762E", strength=0.45)),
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
    # Palmreach: biru laut, merah layar, dan kuning kunyit; armada Drusk biru gelap.
    "npc_ch5_palm_lucan": ("npc_ch3_council_envoy", tone(188, "#2E7A80", sat=1.1)),
    "npc_ch5_palm_ormond": ("npc_ch3_solis_innkeeper", tone(214, "#3E5E94")),
    "npc_ch5_palm_emil": ("npc_vaelen_rider", tone(222, "#4A5678", sat=0.7)),
    "npc_ch5_palm_mako": ("npc_misstown_ferryman", tone(8, "#96442E")),
    "npc_ch5_palm_tilda": ("npc_vaelen_armorer", tone(168, "#2E7E68")),
    "npc_ch5_palm_bosco": ("npc_vaelen_grocer", tone(118, "#4E7E3E")),
    "npc_ch5_palm_innkeeper": ("npc_misstown_innkeeper", tone(334, "#A04468")),
    "npc_ch5_palm_item_seller": ("npc_misstown_moneylender", tone(32, "#C8822E", sat=1.1)),
    "npc_ch5_palm_armor_seller": ("npc_ch3_gildencross_innkeeper", tone(204, "#3E7AA0")),
    "npc_ch5_palm_rune_seller": ("npc_misstown_rune_seller", tone(14, "#C0603E", sat=1.1)),
    "npc_ch5_palm_sailmaker": ("npc_ch3_valenport_innkeeper", tone(24, "#B4702E")),
    "npc_ch5_palm_diver": ("npc_ch3_ren", tone(186, "#2F8088")),
    "npc_ch5_palm_spicer": ("npc_ch3_pawnbroker", tone(24, "#B45A28")),
    "npc_ch5_palm_fisherwife": ("npc_frostgate_innkeeper", tone(206, "#3E6E9A")),
    "npc_ch5_palm_shipwright": ("npc_aethelgard_armorer", tone(36, "#9A6A34")),
    "npc_ch5_palm_porter": ("npc_ch3_ironhollow_armorer", tone(198, "#3A6E8A")),
    "npc_ch5_palm_clerk": ("npc_misstown_customs", tone(150, "#3E7E5E")),
    "npc_ch5_palm_child": ("npc_ch4_oakhaven_hollow_child", tone(196, "#3E88A0")),
    # Ravenholt: kota benteng yang diduduki, jadi warnanya redup: biru arang, ungu tua, dan cokelat jelaga.
    "npc_ch5_raven_innkeeper": ("npc_aethelgard_innkeeper", tone(262, "#5A4C74", sat=0.85)),
    "npc_ch5_raven_item_seller": ("npc_vaelen_innkeeper", tone(18, "#8A5238", sat=0.9)),
    "npc_ch5_raven_armor_seller": ("npc_ch3_solis_innkeeper", tone(214, "#46587A", sat=0.85)),
    "npc_ch5_raven_rune_seller": ("npc_ch3_valenport_innkeeper", tone(172, "#3E6E66", sat=0.9)),
    "npc_ch5_raven_smith": ("npc_forge_assistant", tone(12, "#7A3E30")),
    "npc_ch5_raven_wendel": ("npc_vaelen_rune_seller", tone(42, "#A07A34", sat=0.95)),
    "npc_ch5_raven_gisela": ("npc_ishwara_innkeeper", tone(232, "#3E4666", sat=0.8)),
    "npc_ch5_raven_bookbinder": ("npc_ch3_valenport_grocer", tone(20, "#7E4C34")),
    "npc_ch5_raven_tailor": ("npc_frostgate_innkeeper", tone(334, "#8C4464")),
    "npc_ch5_raven_clockmaker": ("npc_vaelen_grocer", tone(196, "#3E6474", sat=0.85)),
    "npc_ch5_raven_chandler": ("npc_misstown_innkeeper", tone(48, "#A08A48", sat=0.85)),
    "npc_ch5_raven_mason": ("npc_fisherman", tone(30, "#70604E", sat=0.75)),
    "npc_ch5_raven_child": ("npc_refugee_child", tone(222, "#4C6290")),
    "npc_ch5_raven_steward": ("npc_ch3_gildencross_innkeeper", tone(280, "#5E4A72", sat=0.8)),
    "npc_ch5_raven_porter": ("npc_wounded_villager", tone(208, "#4A5E70", sat=0.75)),
    "npc_ch5_raven_soldier": ("npc_misstown_dock_guard", tone(352, "#5A2430", sat=0.85, val=0.8)),
    "char_ch5_varek": ("char_ch4_aldric", tone(206, "#2C465E", sat=0.9, val=0.9, strength=0.45)),
    "npc_ch5_palm_marine": ("npc_misstown_dock_guard", tone(228, "#26304E", sat=0.7, val=0.7)),
    "char_ch5_rafe": ("char_ch2_garrick", tone(354, "#96283A", sat=1.1, strength=0.45)),
    "char_ch5_jossa": ("npc_misstown_grocer", tone(20, "#CC662A", sat=1.15)),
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
    "boss_ch5_drusk": ("boss_ch4_ondine_vass", tone(350, "#6E1E30", sat=1.0, val=0.8, strength=0.5)),
    "boss_ch5_drace": ("boss_ch3_northwatch_warden", tone(350, "#8E2438", sat=1.05, val=0.95, strength=0.5)),
    "mon_ch5_war_raven": ("mon_ch2_steppe_hawk", tone(236, "#23263A", sat=0.6, val=0.5, strength=0.7)),
    "mon_ch5_keep_guard": ("mon_ch2_zeph_vanguard", tone(268, "#3E3356", sat=0.8, val=0.85, strength=0.5)),
    "boss_ch5_rotroot": ("mon_ch3_rime_weaver", tone(84, "#5E6E2A", sat=1.2, val=0.72, strength=0.75)),
}


# Warna untuk bagian pucat yang tidak kena `tone()`.
STAINS = {"boss_ch5_rotroot": "#6E5A34", "mon_ch5_war_raven": "#2A2C3C"}


# Bagian kepala yang tidak diwarnai (bawaan 0,4 tinggi badan); lebih kecil bila kerah bajunya ikut tertinggal.
HEAD_SHARES = {"mon_ch5_war_raven": 0.0, "npc_ch5_raven_armor_seller": 0.3, "npc_ch5_raven_clockmaker": 0.36,
               "npc_ch5_raven_soldier": 0.32, "npc_ch5_raven_steward": 0.34, "boss_ch5_drace": 0.3,
               "npc_ch5_amber_field_watch": 0.3, "npc_ch5_amber_field_mother": 0.36, "npc_ch5_amber_field_smith": 0.31,
               "npc_ch5_amber_field_widow": 0.31, "npc_ch5_amber_field_hand": 0.3, "npc_ch5_amber_field_visitor": 0.34,
               "npc_ch5_amber_field_seller": 0.34}
# Rambut digelapkan supaya tidak kembar dengan tokoh sumbernya.
DARK_HAIRED = {"char_ch5_varek"}


def darken_hair(image, columns, rows):
    pixels = np.asarray(image.convert("RGBA")).astype(float)
    frame_w, frame_h = image.width // columns, image.height // rows
    for row in range(rows):
        for column in range(columns):
            frame = pixels[row * frame_h:(row + 1) * frame_h, column * frame_w:(column + 1) * frame_w]
            filled = np.flatnonzero(frame[..., 3].max(axis=1) > 0)
            if filled.size == 0:
                continue
            top, height = filled[0], filled[-1] - filled[0] + 1
            head = frame[top:top + int(height * 0.3)]
            red, blue = head[..., 0], head[..., 2]
            is_hair = (red - blue > 26) & ((red < 206) | (np.arange(head.shape[0])[:, None] < height * 0.09))
            head[..., :3] = np.where(is_hair[..., None], head[..., :3] * np.array([0.36, 0.34, 0.42]), head[..., :3])
    return Image.fromarray(pixels.round().astype("uint8"), "RGBA")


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
    if not source_path.exists():
        print("LEWAT ", source_path, "(belum ada)")
        return
    character = target_path.name.split("_overworld_sheet")[0].split("_battle_sheet")[0].split("_sheet")[0]
    if find_raw(f"{character}_overworld_sheet") or find_raw(f"{character}_battle_sheet"):
        print("LEWAT ", target_path.name, "(gambar aslinya sudah ada)")
        return
    with Image.open(source_path) as source:
        source.load()
        palettes.HEAD_SHARE = HEAD_SHARES.get(character, 0.4)
        result, _softened = recolor(heat(source) if "ember" in target_path.name else source, palette)
        if character in DARK_HAIRED:
            result = darken_hair(result, 4, 3 if "battle" in target_path.name else 15 if "overworld" in target_path.name else 8)
        if tint:
            result = stain(result, tint)
        if grid:
            result = dwarf_body(result, *grid)
        save(result, target_path, source, f"{source_path.name}, sementara Chapter 5")
    print("BUAT  ", target_path.as_posix())


def list_jobs():
    """Argumen `write()` untuk setiap sheet."""
    jobs = []

    def add(*job, grid=None):
        jobs.append((*job, "", grid) if len(job) == 3 else (*job, grid) if len(job) == 4 else job)

    for target, (source_id, palette) in VARIANTS.items():
        for suffix in ("sheet", "overworld_sheet"):
            add(find_source(f"{source_id}_{suffix}.png"), OUTPUT / f"{target}_{suffix}.png", palette)
    for target, (source_id, palette) in DWARVES.items():
        for suffix, grid in (("sheet", (4, 8)), ("overworld_sheet", (4, 15))):
            add(find_source(f"{source_id}_{suffix}.png"), OUTPUT / f"{target}_{suffix}.png", palette, grid=grid)
    for target, (source_id, palette) in BATTLERS.items():
        for suffix, grid in (("sheet", (4, 8)), ("battle_sheet", (4, 3))):
            add(SPRITES / f"{source_id}_{suffix}.png", SPRITES / f"{target}_{suffix}.png", palette, STAINS.get(target, ""),
                  grid if target in DWARF_BATTLERS else None)
    # Rekrutan petarung juga butuh sheet arena.
    for fighter in ("char_ch5_hesta", "char_ch5_odalys", "char_ch5_zahra", "char_ch5_rafe", "char_ch5_varek"):
        source_id, palette = VARIANTS[fighter]
        add(SPRITES / f"{source_id}_battle_sheet.png", OUTPUT / f"{fighter}_battle_sheet.png", palette)
    # Hargrim meminjam palu Pengawas Tungku; badannya memang sudah pendek dan lebar.
    add(SPRITES / "boss_ch3_furnace_overseer_battle_sheet.png", OUTPUT / "char_ch5_hargrim_battle_sheet.png",
          DWARVES["char_ch5_hargrim"][1], grid=(4, 3))
    source_id, palette = DWARVES["char_ch5_sigrun"]
    add(SPRITES / f"{source_id}_battle_sheet.png", OUTPUT / "char_ch5_sigrun_battle_sheet.png", palette, grid=(4, 3))
    return [job for job in jobs if not ONLY or any(word in job[1].name for word in ONLY)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", nargs="*", default=[])
    ONLY.extend(parser.parse_args().only)
    with Pool(min(6, os.cpu_count() or 1)) as pool:
        pool.starmap(write, list_jobs(), chunksize=1)


if __name__ == "__main__":
    main()
