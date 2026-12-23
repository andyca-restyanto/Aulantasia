# Manifest aset Chapter 4

Dibuat oleh `tools/build_ch4_asset_manifest.py`; jangan disunting langsung. Jalankan lagi setelah batch atau pewarnaan ulang.

Dua jenis aset:

- **Generated (baru):** dibuat Nano Banana 3 lewat OpenRouter (`python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json`). Gambar mentah berlatar #00FF00 di `assets/sprites/ch4/` dan `assets/references/ch4/`; sheet siap pakai di `assets/sprites/` hasil `python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_`. Potret di `assets/portraits/ch4/`.
- **Recolor (pakai ulang):** NPC general dari sheet yang sudah ada, diwarnai ulang per kota tanpa AI oleh `python tools/recolor_ch4_npcs.py`, di `assets/sprites/ch4/npc/`.

Filter Nearest: Godot 4 tidak menyimpan filter di `.import`; `CharacterSprite3D` (juga turunannya, `BattleSprite3D`) memasang `TEXTURE_FILTER_NEAREST` pada sprite. Potret adalah lukisan, jadi tampil dengan filter bawaan seperti potret Chapter 3. Berkas `.import` dibuat Godot (`--headless --import`) dengan setelan proyek: lossless, tanpa mipmap.

## 1. Karakter (generated)

| ID | Arah overworld mentah (5) | Battle mentah | Sheet overworld siap | Battle siap | Potret (5 emosi) |
|---|---|---|---|---|---|
| `char_ch4_fenrik` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_amara` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_aldric` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_wren` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_nerys` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_skrit` | 5/5 | ada | ada | ada | 5/5 |
| `char_ch4_edda` | 5/5 | - | ada | - | 5/5 |
| `char_ch4_marlow` | 5/5 | - | ada | - | 5/5 |
| `char_ch4_corvina` | 5/5 | - | ada | - | 5/5 |
| `char_ch4_ulva` | 5/5 | - | ada | - | 5/5 |
| `char_ch4_aurel` | 5/5 | - | ada | - | 5/5 |
| `char_ch4_percival` | 5/5 | - | ada | - | 5/5 |

## 2. Ras baru, musuh ras, bos, dan kuda (generated)

| ID | Kelompok | Berkas | Status |
|---|---|---|---|
| `npc_ch4_kobold_citizen` | race (warga dasar) | `assets/sprites/ch4/npc_ch4_kobold_citizen_overworld_*.jpeg` | 5/5 arah |
| `npc_ch4_lycan_citizen` | race (warga dasar) | `assets/sprites/ch4/npc_ch4_lycan_citizen_overworld_*.jpeg` | 5/5 arah |
| `race_kobold` | race | `assets/references/ch4/race_kobold.jpeg` | ada |
| `race_lycanthrope` | race | `assets/references/ch4/race_lycanthrope.jpeg` | ada |
| `mon_ch4_moonmad_wolf` | race | `assets/sprites/ch4/mon_ch4_moonmad_wolf_battle_sheet.jpeg` | ada |
| `mon_ch4_kobold_tunneler` | race | `assets/sprites/ch4/mon_ch4_kobold_tunneler_battle_sheet.jpeg` | ada |
| `boss_ch4_plague_inspector` | boss | `assets/sprites/ch4/boss_ch4_plague_inspector_battle_sheet.jpeg` | ada |
| `boss_ch4_ondine_vass` | boss | `assets/sprites/ch4/boss_ch4_ondine_vass_battle_sheet.jpeg` | ada |
| `boss_ch4_moonmad_alpha` | boss | `assets/sprites/ch4/boss_ch4_moonmad_alpha_battle_sheet.jpeg` | ada |
| `boss_ch4_soul_excavator` | boss | `assets/sprites/ch4/boss_ch4_soul_excavator_battle_sheet.jpeg` | ada |
| `boss_ch4_regent_thorne` | boss | `assets/sprites/ch4/boss_ch4_regent_thorne_battle_sheet.jpeg` | ada |
| `horse_ch4_dawnspire_destrier` | horse | `assets/references/ch4/horse_ch4_dawnspire_destrier.jpeg` | ada |
| `horse_ch4_brineport_cob` | horse | `assets/references/ch4/horse_ch4_brineport_cob.jpeg` | ada |

## 3. NPC general Chapter 4 (recolor)

Palet per kota ada di `TOWNS` pada `tools/recolor_ch4_npcs.py`. Kepala (40% atas siluet tiap frame) dan kulit tidak diwarnai ulang; alpha disalin persis.

| Kota | ID | Sumber | `_sheet.png` | `_overworld_sheet.png` |
|---|---|---|---|---|
| Eastwatch Ford | `npc_ch4_eastwatch_ford_villager` | `npc_central_villager` | ada | ada |
| Eastwatch Ford | `npc_ch4_eastwatch_ford_raftman` | `npc_fisherman` | ada | - |
| Eastwatch Ford | `npc_ch4_eastwatch_ford_toll_guard` | `npc_gate_guard` | ada | - |
| Oakhaven Hollow | `npc_ch4_oakhaven_hollow_villager` | `npc_farmer` | ada | - |
| Oakhaven Hollow | `npc_ch4_oakhaven_hollow_child` | `npc_village_child` | ada | - |
| Oakhaven Hollow | `npc_ch4_oakhaven_hollow_inspector_guard` | `npc_dock_guard` | ada | - |
| Brineport | `npc_ch4_brineport_dock_worker` | `npc_fisherman` | ada | - |
| Brineport | `npc_ch4_brineport_guild_guard` | `npc_dock_guard` | ada | - |
| Brineport | `npc_ch4_brineport_servant` | `npc_misstown_grocer` | ada | ada |
| Brineport | `npc_ch4_brineport_refugee` | `npc_frostgate_refugee` | ada | ada |
| Howlfen | `npc_ch4_howlfen_villager` | `npc_ch4_lycan_citizen` | ada | ada |
| Howlfen | `npc_ch4_howlfen_elder` | `npc_ch4_lycan_citizen` | ada | ada |
| Howlfen | `npc_ch4_howlfen_siege_soldier` | `npc_gate_guard` | ada | - |
| Howlfen | `npc_ch4_howlfen_innkeeper` | `npc_ch4_howlfen_packmother` | ada | ada |
| Howlfen | `npc_ch4_howlfen_item_seller` | `npc_ch4_lycan_citizen` | ada | ada |
| Howlfen | `npc_ch4_howlfen_moonwatcher` | `npc_ch4_howlfen_packmother` | ada | ada |
| Howlfen | `npc_ch4_howlfen_reedcutter` | `npc_ch4_lycan_citizen` | ada | ada |
| Howlfen | `npc_ch4_howlfen_drummer` | `npc_ch4_lycan_citizen` | ada | ada |
| Howlfen | `npc_ch4_howlfen_frogcatcher` | `npc_ch4_lycan_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_villager` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_merchant` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_miner` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_foreman` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_laborer` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_item_seller` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_rune_seller` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_tallyclerk` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_blaster` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_goggler` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_lampwright` | `npc_ch4_kobold_citizen` | ada | ada |
| Burrowdeep | `npc_ch4_burrowdeep_tunnelcook` | `npc_ch4_kobold_citizen` | ada | ada |
| Sunscar Terrace | `npc_ch4_sunscar_terrace_villager` | `npc_farmer` | ada | - |
| Sunscar Terrace | `npc_ch4_sunscar_terrace_servant` | `npc_ishwara_tailor` | ada | - |
| Sunscar Terrace | `npc_ch4_sunscar_terrace_salt_worker` | `npc_miner` | ada | - |
| Dawnspire Bastion | `npc_ch4_dawnspire_bastion_citizen` | `npc_central_villager` | ada | ada |
| Dawnspire Bastion | `npc_ch4_dawnspire_bastion_guard` | `npc_aethelgard_commander` | ada | ada |
| Dawnspire Bastion | `npc_ch4_dawnspire_bastion_servant` | `npc_aethelgard_grocer` | ada | ada |

## 4. Terpasang di game

Sheet dan potret yang dirujuk `data/json/` (path langsung, atau `portrait_prefix` untuk potret). Gambar mentah dan acuan tidak dimuat game, jadi tidak dihitung.

- Dirujuk data: 173 berkas.
- Belum dirujuk: 0 berkas.

## 5. Ringkasan

- Generated: 147/147 gambar mentah ada.
- Recolor: 37/37 NPC general ada.

## 6. Melanjutkan

1. `python tools/openrouter_nanobanana3.py --check` (gratis), lalu `python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json` membuat yang belum ada saja (`--skip-existing` adalah bawaannya).
2. `python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_`
3. `python tools/recolor_ch4_npcs.py` (warga Kobold dan Lycanthrope menunggu sheet dasarnya)
4. `python tools/build_placeholder_sprites.py`, lalu `python tools/build_sprite_faces.py`
5. Buka Godot (atau `--headless --import`) supaya `.import` dibuat, lalu jalankan lagi skrip ini.

Kuda hanya acuan bentuk untuk `tools/build_horse_sprites.py`. Bos dan musuh ras sudah terdaftar di `monsters.json` dan `encounters.json` (lihat `docs/ch4_design.md` bagian 7).
