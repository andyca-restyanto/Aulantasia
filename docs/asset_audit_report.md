# Laporan audit aset gambar

Audit 17 Desember 2026, branch `chapter-3`. Cakupan: `assets/sprites/`, `assets/portraits/`, dan `assets/references/` beserta subfolder `ch3/` (subfolder `npcs/` tidak ada). Tidak ada gambar yang diubah, dan tidak ada kode atau data yang diubah oleh audit ini.

## Tindak lanjut

Dikerjakan pada hari yang sama, sesudah audit. Isi laporan di bawah ini menggambarkan keadaan sebelum perbaikan.

- **Selesai:** nomor 1, 2, 3, 6, dan 7. Godot 4.7.2 memuat 115 dari 115 potret.
- **Belum:** nomor 4 (gambar belakang Bu Tilda; sheet-nya kini memakai empat arah asli) dan nomor 5 (battle sheet tiga boss).

## Ringkasan

Gambar 13 karakter Chapter 3 sudah lengkap, tetapi sebagian belum terpasang. 692 gambar dipindai: 613 sudah diimpor Godot, 79 belum.

| Prioritas | Temuan | Akibat di game | Tindakan |
|---|---|---|---|
| 1 | 45 potret Chapter 3 ada di `assets/portraits/ch3/`, sedangkan `portrait_prefix` sembilan karakter menunjuk `assets/portraits/` | Kesembilannya tampil sebagai kotak warna | Ubah sembilan `portrait_prefix` di `characters.json` ke `res://assets/portraits/ch3/...` |
| 2 | Gambar mentah delapan NPC toko sudah lengkap lima arah, tetapi PNG-nya masih buatan sementara | Arah yang belum terpasang masih meminjam gambar lain | Jalankan `tools/build_sprite_sheets.py` |
| 3 | Gambar belakang dan kiri belakang Stonehand sudah diganti, PNG-nya masih versi lama | Tampak belakangnya memakai gambar lama | Sama dengan nomor 2 |
| 4 | Gambar belakang `npc_ch3_solis_grocer` (Bu Tilda) belum ada | Tampak belakangnya meminjam arah lain | Buat satu gambar itu, lalu ulangi nomor 2 |
| 5 | Tiga boss Chapter 3 belum punya gambar sama sekali | Memakai sheet musuh lain, tidak crash | Buat battle sheet-nya |
| 6 | 79 gambar belum punya `.import` | Godot belum bisa memuatnya | Buka proyek di editor Godot sekali |
| 7 | 85 sprite mentah berformat `.jpg` (48 MB) lolos dari filter ekspor, yang hanya membuang `*.jpeg` | Ekspor Web membengkak | Tambahkan `assets/sprites/*.jpg` ke `exclude_filter` |

Jangan menambahkan `*.jpg` tanpa folder di nomor 7, karena semua potret juga `.jpg`.

## 13 karakter Chapter 3

Angka potret adalah berkas yang ada. "Dimuat" berarti `portrait_prefix` di `characters.json` menemukan berkasnya.

| Karakter | ID | Gambar mentah | PNG peta | Battle sheet | Potret | Potret dimuat |
|---|---|---|---|---|---|---|
| Talia | `char_ch2_talia` | 5/5 | Sesuai | Ada | 5/5 | Ya |
| Thalion | `char_ch2_thalion` | 5/5 | Sesuai | Ada | 5/5 | Ya |
| Bramwell | `char_ch2_bramwell` | 5/5 | Sesuai | Ada | 5/5 | Ya |
| Elara | `char_ch2_elara` | 5/5 | Sesuai | Ada | 5/5 | Ya |
| Lord Cassian Vance | `char_ch3_cassian` | 5/5 | Sesuai | Tidak perlu (bukan petarung) | 5/5 | **Belum** |
| Garrick Stonehand | `char_ch3_stonehand` | 5/5 | Perlu dibuat ulang | Tidak perlu (bukan petarung) | 5/5 | **Belum** |
| Sera | `char_ch3_sera` | 5/5 | Sesuai | Tidak perlu (bukan petarung) | 5/5 | **Belum** |
| Toby | `char_ch3_toby` | 5/5 | Sesuai | Tidak perlu (bukan petarung) | 5/5 | **Belum** |
| Lady Evelyn | `char_ch3_evelyn` | 5/5 | Sesuai | Tidak perlu (bukan petarung) | 5/5 | **Belum** |
| Dorian | `char_ch3_dorian` | 5/5 | Sesuai | Ada | 5/5 | **Belum** |
| Archmage Vespera | `char_ch3_vespera` | 5/5 | Sesuai | Ada | 5/5 | **Belum** |
| Kaelen | `char_ch3_kaelen` | 5/5 | Sesuai | Ada | 5/5 | **Belum** |
| Sister Helena | `char_ch3_helena` | 5/5 | Sesuai | Ada | 5/5 | **Belum** |

## Potret tokoh cerita utama

| Karakter | ID | Potret | Dimuat |
|---|---|---|---|
| Raiden | `hero_01` | 5/5 | Ya |
| Lyra | `char_ch2_lyra` | 5/5 | Ya |
| Mira | `char_05` | 5/5 | Ya |
| Yumi | `char_02` | 5/5 | Ya |
| Bramwell | `char_ch2_bramwell` | 5/5 | Ya |
| Lord Cassian Vance | `char_ch3_cassian` | 5/5 | **Belum** (folder `ch3/`) |

Kelima emosi yang dipakai di `dialogue.json` tersedia untuk semua karakter. Setelah `portrait_prefix` diperbaiki, tidak ada emosi yang perlu jatuh ke `neutral`.

Dari pemeriksaan mata, kesembilan potret baru cocok dengan sprite-nya dan wajahnya konsisten antar emosi. Sera sudah tampil sebagai wanita muda.

## NPC wilayah Central

Semua NPC ini terdaftar di `npcs.json`.

| NPC | ID | Gambar mentah | PNG peta sekarang |
|---|---|---|---|
| Kanselir Corvus | `npc_ch3_corvus` | 5/5 | Sesuai |
| Utusan Konsil | `npc_ch3_council_envoy` | 5/5 | Sesuai |
| Petugas Konsil | `npc_ch3_council_clerk` | 5/5 | Sesuai |
| Pegawai Bank | `npc_ch3_banker` | 5/5 | Sesuai |
| Juru Gadai | `npc_ch3_pawnbroker` | 5/5 | Sesuai |
| Ren | `npc_ch3_ren` | 5/5 | Sesuai |
| Bu Adela | `npc_ch3_valenport_innkeeper` | 5/5 | Sesuai |
| Pak Jarek | `npc_ch3_solis_innkeeper` | 5/5 | Sementara, perlu dibuat ulang |
| Bu Magda | `npc_ch3_ironhollow_innkeeper` | 5/5 | Sementara, perlu dibuat ulang |
| Orla | `npc_ch3_spire_innkeeper` | 5/5 | Sementara, perlu dibuat ulang |
| Tuan Lucan | `npc_ch3_gildencross_innkeeper` | 5/5 | Sementara, perlu dibuat ulang |
| Pak Emil | `npc_ch3_valenport_grocer` | 5/5 | Sementara, perlu dibuat ulang |
| Bu Tilda | `npc_ch3_solis_grocer` | 4/5 (kurang `back`) | Sementara, perlu dibuat ulang |
| Brann | `npc_ch3_ironhollow_armorer` | 5/5 | Sementara, perlu dibuat ulang |
| Ceren | `npc_ch3_spire_rune_seller` | 5/5 | Sementara, perlu dibuat ulang |
| Si Tanpa Nama | `npc_ch3_gildencross_dealer` | 5/5 | Sementara, perlu dibuat ulang |

## Boss dan musuh Chapter 3

| ID | Battle sheet | Yang tampil sekarang |
|---|---|---|
| `boss_ch3_furnace_overseer` (Mandor Tungku Zepharion) | **Belum ada** | `enemy_zepharion_heavy_guard_sheet.png` |
| `boss_ch3_malakor` (Inkuisitor Malakor) | Tidak didaftarkan | `enemy_inquisitor_malakor_sheet.png` |
| `boss_ch3_crown_sentinel` (Penjaga Mahkota) | **Belum ada** | `boss_aethelgard_construct_sheet.png` |
| `boss_ch3_northwatch_warden` (Panglima Gerbang Northwatch) | **Belum ada** | `enemy_zepharion_captain_sheet.png` |
| `enemy_ch3_kaelen_duel` (Kaelen) | Ada | `char_ch3_kaelen_battle_sheet.png` |

## Kuda dan acuan

- Sheet kuda dan penunggang di `assets/sprites/` (`prop_horse_*`, `prop_rider_*`, `prop_deer_mist`) lengkap dan sudah diimpor.
- Empat gambar di `assets/references/ch3/` (`horse_solis_war`, `horse_solis_war_turnaround`, `horse_council_cart`, `rider_dorian`) hanya acuan. Belum ada sheet yang dibuat dari sana, jadi kuda perang Solis dan Dorian berkuda belum bisa dipakai di peta.

## Nama dan referensi yang belum konsisten

- **Thalia:** nama di data adalah **Talia** (`char_ch2_talia`). Ejaan "Thalia" tidak ada di proyek.
- **Awalan ID:** Talia, Thalion, Bramwell, dan Elara memakai `char_ch2_`, bukan `char_ch3_`. Ini benar, karena mereka berasal dari Chapter 2.
- **Lokasi potret:** `docs/ch3_dialogue_portrait_prompts.md` menyuruh menyimpan ke `assets/portraits/`, tetapi berkasnya ada di `assets/portraits/ch3/`. Kode potret tidak mencari ke subfolder.
- **Ekstensi campuran:** gambar mentah memakai `.jpeg` dan `.jpg`. Skrip pembuat sheet mengenali keduanya; masalahnya hanya di ekspor (nomor 7).
- **`sprite_id` NPC toko:** sepuluh NPC toko Chapter 3 masih menulis ID NPC lama. Kolom itu hanya dibaca dari `ambient_npcs.json` dan `patrols.json`, bukan dari `npcs.json`, jadi tampilannya tidak terpengaruh.
- **Dokumen usang:** tabel "Yang perlu dibuat" di `docs/ch3_manual_asset_prompts.md`, pembuka `docs/ch3_dialogue_portrait_prompts.md`, dan sisa pekerjaan nomor 1 di `docs/chapter3_story.md` masih menyebut gambar yang kini sudah ada.

## Kondisi di luar Chapter 3

- **41 NPC** menulis `overworld_sprite` yang berkasnya belum ada, jadi peta memakai `sprite_sheet` mereka: `npc_brindle_grocer`, `npc_brindle_innkeeper`, `npc_brindle_rune_seller`, `npc_ch2_clerk_orsin`, `npc_ch2_dockhand_rudi`, `npc_ch2_isma`, `npc_ch2_marla`, `npc_ch2_miller`, `npc_ch2_pupil`, `npc_ch2_recruit`, `npc_ch2_scholar`, `npc_dock_guard`, `npc_farmer`, `npc_fisherman`, `npc_forge_assistant`, `npc_frostgate_digger_child`, `npc_frostgate_guard_home`, `npc_frostgate_weaver`, `npc_gate_guard`, `npc_hearthwell_baker`, `npc_hearthwell_carpenter`, `npc_hearthwell_grandpa`, `npc_hearthwell_refugee_elf`, `npc_hearthwell_refugee_hurt`, `npc_hq_bartender`, `npc_ishwara_innkeeper`, `npc_ishwara_rune_seller`, `npc_ishwara_tailor`, `npc_mine_foreman`, `npc_miner`, `npc_oakhaven_armorer`, `npc_oakhaven_grocer`, `npc_oakhaven_rune_seller`, `npc_refugee`, `npc_refugee_child`, `npc_sari`, `npc_sylvanveil_child`, `npc_tavern_keeper`, `npc_village_child`, `npc_village_elder`, `npc_wounded_villager`.
- **17 NPC Chapter 2** belum punya semua arah, sehingga sheet petanya masih sementara: `npc_aethelgard_armorer`, `npc_aethelgard_grocer`, `npc_aethelgard_innkeeper`, `npc_frostgate_grocer`, `npc_frostgate_innkeeper`, `npc_frostgate_refugee`, `npc_misstown_grocer`, `npc_misstown_innkeeper`, `npc_misstown_rune_seller`, `npc_sylvanveil_armorer`, `npc_sylvanveil_grocer`, `npc_sylvanveil_innkeeper`, `npc_sylvanveil_rune_seller`, `npc_vaelen_armorer`, `npc_vaelen_grocer`, `npc_vaelen_innkeeper`, `npc_vaelen_rune_seller`.
- **76 PNG** bertanda buatan sementara (kolom "Catatan" di lampiran). `*_sheet.png` yang sementara hanya cadangan bila sheet petanya ada.
- **Potret 2048x2048** (lainnya 1024x1024): `char_05_angry.jpg`, `char_05_neutral.jpg`, `char_05_sad.jpg`. Tetap tampil normal.

## Langkah integrasi

1. Ubah `portrait_prefix` sembilan karakter `char_ch3_*` ke folder `ch3/`. Dialogue box, menu party, status pertarungan, Pandai Besi, dan Prasasti ikut beres, karena semuanya memakai `TextureFallback.load_portrait()`.
2. Jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py`. Simulasi di memori menunjukkan hanya sheet Stonehand dan sembilan NPC toko yang berubah; sheet lain hasilnya sama persis.
3. Buka proyek di Godot supaya gambar baru diimpor.
4. Tambahkan `assets/sprites/*.jpg` ke `exclude_filter` sebelum ekspor Web.
5. Buat gambar yang masih kurang: belakang Bu Tilda dan battle sheet tiga boss.

Scene Chapter 3 memanggil tokoh lewat `npc_id`, jadi gambar baru terpasang sendiri tanpa mengubah scene.

## Cara memeriksa

- **Latar:** "hijau" bila minimal 98% piksel tepinya hijau; persentase transparan adalah bagian gambar yang tembus pandang.
- **Status impor:** OK bila `.import`, berkas cache, dan checksum sumbernya cocok.
- **Kecocokan PNG:** sheet dibuat ulang di memori dengan fungsi `build_sprite_sheets.py`, lalu dibandingkan dengan PNG yang ada.
- **Fallback:** dibaca dari kode. Potret dan sheet yang hilang diganti placeholder berwarna, dan battle sheet yang hilang diganti `sprite_sheet`. Game tidak dijalankan dalam audit ini.

## Lampiran: semua gambar

Semua ekstensi cocok dengan format isinya, dan tidak ada gambar kembar atau `.import` yatim.

### `assets/sprites/` (443)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `boss_aethelgard_construct_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `boss_aethelgard_construct_battle_sheet.png` | 512x384 | PNG | transparan (60%) | OK |  |
| `boss_aethelgard_construct_sheet.png` | 512x1024 | PNG | transparan (56%) | OK | sementara |
| `boss_ch2_misstown_commander_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `boss_ch2_misstown_commander_battle_sheet.png` | 512x384 | PNG | transparan (70%) | OK |  |
| `boss_ch2_misstown_commander_sheet.png` | 512x1024 | PNG | transparan (68%) | OK | sementara |
| `boss_ch2_sylvanveil_pyromancer_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `boss_ch2_sylvanveil_pyromancer_battle_sheet.png` | 512x384 | PNG | transparan (73%) | OK |  |
| `boss_ch2_sylvanveil_pyromancer_sheet.png` | 512x1024 | PNG | transparan (73%) | OK | sementara |
| `char_02_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_02_battle_sheet.png` | 512x384 | PNG | transparan (76%) | OK |  |
| `char_02_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_02_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_02_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_02_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_02_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_02_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK |  |
| `char_02_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_02_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `char_03_battle_enemy_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_battle_enemy_sheet.png` | 512x384 | PNG | transparan (69%) | OK |  |
| `char_03_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_battle_sheet.png` | 512x384 | PNG | transparan (73%) | OK |  |
| `char_03_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_03_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_03_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_03_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_03_sheet.png` | 512x1024 | PNG | transparan (79%) | OK |  |
| `char_04_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_04_battle_sheet.png` | 512x384 | PNG | transparan (74%) | OK |  |
| `char_04_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_04_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_04_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_04_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_04_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_04_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `char_04_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_04_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `char_05_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_05_battle_sheet.png` | 512x384 | PNG | transparan (79%) | OK |  |
| `char_05_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_05_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_05_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_05_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_05_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_05_overworld_sheet.png` | 512x1920 | PNG | transparan (81%) | OK |  |
| `char_05_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_05_sheet.png` | 512x1024 | PNG | transparan (80%) | OK |  |
| `char_06_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_06_battle_sheet.png` | 512x384 | PNG | transparan (73%) | OK |  |
| `char_06_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_06_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_06_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_06_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_06_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_06_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_06_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_06_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `char_07_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_07_battle_sheet.png` | 512x384 | PNG | transparan (72%) | OK |  |
| `char_07_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_07_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_07_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_07_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_07_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_07_overworld_sheet.png` | 512x1920 | PNG | transparan (72%) | OK |  |
| `char_07_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_07_sheet.png` | 512x1024 | PNG | transparan (69%) | OK |  |
| `char_08_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `char_08_sheet.png` | 512x1024 | PNG | transparan (76%) | OK |  |
| `char_ch2_bramwell_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_battle_sheet.png` | 512x384 | PNG | transparan (72%) | OK |  |
| `char_ch2_bramwell_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_bramwell_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_ch2_bramwell_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `char_ch2_elara_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_battle_sheet.png` | 512x384 | PNG | transparan (72%) | OK |  |
| `char_ch2_elara_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_elara_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `char_ch2_elara_sheet.png` | 512x1024 | PNG | transparan (77%) | OK | sementara |
| `char_ch2_garrick_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_battle_sheet.png` | 512x384 | PNG | transparan (72%) | OK |  |
| `char_ch2_garrick_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_garrick_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_ch2_garrick_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `char_ch2_lyra_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_battle_sheet.png` | 512x384 | PNG | transparan (79%) | OK |  |
| `char_ch2_lyra_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_lyra_overworld_sheet.png` | 512x1920 | PNG | transparan (81%) | OK |  |
| `char_ch2_lyra_sheet.png` | 512x1024 | PNG | transparan (81%) | OK | sementara |
| `char_ch2_talia_battle_sheet.png` | 512x384 | PNG | transparan (75%) | OK |  |
| `char_ch2_talia_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_talia_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_talia_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_talia_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_talia_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_talia_overworld_sheet.png` | 512x1920 | PNG | transparan (80%) | OK |  |
| `char_ch2_talia_sheet.png` | 512x1024 | PNG | transparan (80%) | OK | sementara |
| `char_ch2_thalion_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_battle_sheet.png` | 512x384 | PNG | transparan (70%) | OK |  |
| `char_ch2_thalion_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch2_thalion_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_ch2_thalion_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `char_ch3_cassian_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `char_ch3_dorian_battle_sheet.png` | 512x384 | PNG | transparan (73%) | OK |  |
| `char_ch3_dorian_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK |  |
| `char_ch3_evelyn_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK |  |
| `char_ch3_helena_battle_sheet.png` | 512x384 | PNG | transparan (70%) | OK |  |
| `char_ch3_helena_overworld_sheet.png` | 512x1920 | PNG | transparan (73%) | OK |  |
| `char_ch3_kaelen_battle_sheet.png` | 512x384 | PNG | transparan (73%) | OK |  |
| `char_ch3_kaelen_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK |  |
| `char_ch3_sera_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `char_ch3_stonehand_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `char_ch3_toby_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK |  |
| `char_ch3_vespera_battle_sheet.png` | 512x384 | PNG | transparan (68%) | OK |  |
| `char_ch3_vespera_overworld_sheet.png` | 512x1920 | PNG | transparan (73%) | OK |  |
| `enemy_bandit_scout_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_bandit_scout_sheet.png` | 512x1024 | PNG | transparan (73%) | OK |  |
| `enemy_cave_bat_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_cave_bat_sheet.png` | 512x1024 | PNG | transparan (80%) | OK |  |
| `enemy_forest_wolf_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_forest_wolf_sheet.png` | 512x1024 | PNG | transparan (76%) | OK |  |
| `enemy_harbor_crab_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_harbor_crab_sheet.png` | 512x1024 | PNG | transparan (72%) | OK |  |
| `enemy_imperial_archer_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_imperial_archer_sheet.png` | 512x1024 | PNG | transparan (79%) | OK |  |
| `enemy_imperial_soldier_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_imperial_soldier_sheet.png` | 512x1024 | PNG | transparan (81%) | OK |  |
| `enemy_inquisitor_malakor_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_inquisitor_malakor_sheet.png` | 512x1024 | PNG | transparan (74%) | OK |  |
| `enemy_mine_kobold_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_mine_kobold_sheet.png` | 512x1024 | PNG | transparan (73%) | OK |  |
| `enemy_rock_golem_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_rock_golem_sheet.png` | 512x1024 | PNG | transparan (60%) | OK |  |
| `enemy_wild_boar_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_wild_boar_sheet.png` | 512x1024 | PNG | transparan (66%) | OK |  |
| `enemy_zepharion_captain_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_zepharion_captain_sheet.png` | 512x1024 | PNG | transparan (70%) | OK |  |
| `enemy_zepharion_heavy_guard_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_zepharion_heavy_guard_sheet.png` | 512x1024 | PNG | transparan (62%) | OK |  |
| `enemy_zepharion_marine_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_zepharion_marine_sheet.png` | 512x1024 | PNG | transparan (80%) | OK |  |
| `enemy_zepharion_war_hound_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `enemy_zepharion_war_hound_sheet.png` | 512x1024 | PNG | transparan (74%) | OK |  |
| `hero_01_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_battle_sheet.png` | 512x384 | PNG | transparan (76%) | OK |  |
| `hero_01_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK |  |
| `hero_01_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `hero_01_sheet.png` | 512x1024 | PNG | transparan (77%) | OK |  |
| `mon_ch2_harbor_bandit_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_harbor_bandit_battle_sheet.png` | 512x384 | PNG | transparan (77%) | OK |  |
| `mon_ch2_harbor_bandit_sheet.png` | 512x1024 | PNG | transparan (77%) | OK | sementara |
| `mon_ch2_mist_stalker_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_mist_stalker_battle_sheet.png` | 512x384 | PNG | transparan (76%) | OK |  |
| `mon_ch2_mist_stalker_sheet.png` | 512x1024 | PNG | transparan (76%) | OK | sementara |
| `mon_ch2_plains_boar_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_plains_boar_battle_sheet.png` | 512x384 | PNG | transparan (64%) | OK |  |
| `mon_ch2_plains_boar_sheet.png` | 512x1024 | PNG | transparan (64%) | OK | sementara |
| `mon_ch2_rune_hound_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_rune_hound_battle_sheet.png` | 512x384 | PNG | transparan (75%) | OK |  |
| `mon_ch2_rune_hound_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `mon_ch2_steppe_hawk_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_steppe_hawk_battle_sheet.png` | 512x384 | PNG | transparan (71%) | OK |  |
| `mon_ch2_steppe_hawk_sheet.png` | 512x1024 | PNG | transparan (73%) | OK | sementara |
| `mon_ch2_zeph_vanguard_battle_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `mon_ch2_zeph_vanguard_battle_sheet.png` | 512x384 | PNG | transparan (81%) | OK |  |
| `mon_ch2_zeph_vanguard_sheet.png` | 512x1024 | PNG | transparan (81%) | OK | sementara |
| `npc_aethelgard_armorer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_armorer_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK | sementara |
| `npc_aethelgard_armorer_sheet.png` | 512x1024 | PNG | transparan (78%) | OK | sementara |
| `npc_aethelgard_commander_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_commander_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_commander_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_commander_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_commander_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_commander_overworld_sheet.png` | 512x1920 | PNG | transparan (80%) | OK |  |
| `npc_aethelgard_commander_sheet.png` | 512x1024 | PNG | transparan (80%) | OK | sementara |
| `npc_aethelgard_grocer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (82%) | OK | sementara |
| `npc_aethelgard_grocer_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_aethelgard_innkeeper_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK | sementara |
| `npc_aethelgard_innkeeper_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `npc_aethelgard_rune_seller_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_rune_seller_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_rune_seller_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_rune_seller_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_rune_seller_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_aethelgard_rune_seller_overworld_sheet.png` | 512x1920 | PNG | transparan (80%) | OK |  |
| `npc_aethelgard_rune_seller_sheet.png` | 512x1024 | PNG | transparan (80%) | OK | sementara |
| `npc_brindle_grocer_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_brindle_grocer_sheet.png` | 512x1024 | PNG | transparan (72%) | OK |  |
| `npc_brindle_innkeeper_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_brindle_innkeeper_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `npc_brindle_rune_seller_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_brindle_rune_seller_sheet.png` | 512x1024 | PNG | transparan (81%) | OK |  |
| `npc_central_villager_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_central_villager_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_central_villager_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_central_villager_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_central_villager_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_central_villager_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK |  |
| `npc_central_villager_sheet.png` | 512x1024 | PNG | transparan (76%) | OK | sementara |
| `npc_ch3_banker_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK |  |
| `npc_ch3_corvus_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK |  |
| `npc_ch3_council_clerk_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK |  |
| `npc_ch3_council_envoy_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `npc_ch3_gildencross_dealer_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK | sementara |
| `npc_ch3_gildencross_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_ch3_ironhollow_armorer_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_ch3_ironhollow_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK | sementara |
| `npc_ch3_pawnbroker_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `npc_ch3_ren_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK |  |
| `npc_ch3_solis_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK | sementara |
| `npc_ch3_solis_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_ch3_spire_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK | sementara |
| `npc_ch3_spire_rune_seller_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK | sementara |
| `npc_ch3_valenport_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK | sementara |
| `npc_ch3_valenport_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `npc_dock_guard_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_dock_guard_sheet.png` | 512x1024 | PNG | transparan (76%) | OK |  |
| `npc_farmer_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_farmer_sheet.png` | 512x1024 | PNG | transparan (75%) | OK |  |
| `npc_fisherman_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_fisherman_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `npc_forge_assistant_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_forge_assistant_sheet.png` | 512x1024 | PNG | transparan (72%) | OK |  |
| `npc_frostgate_captain_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_captain_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_captain_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_captain_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_captain_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_captain_overworld_sheet.png` | 512x1920 | PNG | transparan (71%) | OK |  |
| `npc_frostgate_captain_sheet.png` | 512x1024 | PNG | transparan (71%) | OK | sementara |
| `npc_frostgate_grocer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (69%) | OK | sementara |
| `npc_frostgate_grocer_sheet.png` | 512x1024 | PNG | transparan (68%) | OK | sementara |
| `npc_frostgate_innkeeper_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK | sementara |
| `npc_frostgate_innkeeper_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_frostgate_refugee_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_frostgate_refugee_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK | sementara |
| `npc_frostgate_refugee_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_gate_guard_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_gate_guard_sheet.png` | 512x1024 | PNG | transparan (77%) | OK |  |
| `npc_general_vane_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_general_vane_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_general_vane_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_general_vane_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_general_vane_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_general_vane_overworld_sheet.png` | 512x1920 | PNG | transparan (82%) | OK |  |
| `npc_general_vane_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_ishwara_innkeeper_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_ishwara_innkeeper_sheet.png` | 512x1024 | PNG | transparan (77%) | OK |  |
| `npc_ishwara_rune_seller_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_ishwara_rune_seller_sheet.png` | 512x1024 | PNG | transparan (78%) | OK |  |
| `npc_ishwara_tailor_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_ishwara_tailor_sheet.png` | 512x1024 | PNG | transparan (81%) | OK |  |
| `npc_mine_foreman_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_mine_foreman_sheet.png` | 512x1024 | PNG | transparan (73%) | OK |  |
| `npc_miner_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_miner_sheet.png` | 512x1024 | PNG | transparan (75%) | OK |  |
| `npc_misstown_armorer_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_armorer_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_armorer_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_armorer_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_armorer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_armorer_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK |  |
| `npc_misstown_armorer_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_misstown_customs_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_customs_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_customs_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_customs_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_customs_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_customs_overworld_sheet.png` | 512x1920 | PNG | transparan (82%) | OK |  |
| `npc_misstown_customs_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_misstown_dock_guard_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_dock_guard_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_dock_guard_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_dock_guard_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_dock_guard_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_dock_guard_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `npc_misstown_dock_guard_sheet.png` | 512x1024 | PNG | transparan (76%) | OK | sementara |
| `npc_misstown_ferryman_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_ferryman_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_ferryman_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_ferryman_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_ferryman_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_ferryman_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK |  |
| `npc_misstown_ferryman_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_misstown_grocer_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_grocer_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_grocer_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK | sementara |
| `npc_misstown_grocer_sheet.png` | 512x1024 | PNG | transparan (74%) | OK | sementara |
| `npc_misstown_innkeeper_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK | sementara |
| `npc_misstown_innkeeper_sheet.png` | 512x1024 | PNG | transparan (76%) | OK | sementara |
| `npc_misstown_mayor_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_mayor_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_mayor_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_mayor_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_mayor_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_mayor_overworld_sheet.png` | 512x1920 | PNG | transparan (75%) | OK |  |
| `npc_misstown_mayor_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `npc_misstown_moneylender_overworld_back.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_moneylender_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_moneylender_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_moneylender_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_moneylender_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_moneylender_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK |  |
| `npc_misstown_moneylender_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_misstown_rune_seller_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_misstown_rune_seller_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_misstown_rune_seller_sheet.png` | 512x1024 | PNG | transparan (77%) | OK | sementara |
| `npc_oakhaven_armorer_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_oakhaven_armorer_sheet.png` | 512x1024 | PNG | transparan (75%) | OK |  |
| `npc_oakhaven_grocer_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_oakhaven_grocer_sheet.png` | 512x1024 | PNG | transparan (75%) | OK |  |
| `npc_oakhaven_rune_seller_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_oakhaven_rune_seller_sheet.png` | 512x1024 | PNG | transparan (79%) | OK |  |
| `npc_refugee_child_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_refugee_child_sheet.png` | 512x1024 | PNG | transparan (80%) | OK |  |
| `npc_refugee_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_refugee_sheet.png` | 512x1024 | PNG | transparan (77%) | OK |  |
| `npc_sari_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_sari_sheet.png` | 512x1024 | PNG | transparan (73%) | OK |  |
| `npc_sylvanveil_armorer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_armorer_overworld_sheet.png` | 512x1920 | PNG | transparan (80%) | OK | sementara |
| `npc_sylvanveil_armorer_sheet.png` | 512x1024 | PNG | transparan (80%) | OK | sementara |
| `npc_sylvanveil_elder_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_overworld_sheet.png` | 512x1920 | PNG | transparan (79%) | OK |  |
| `npc_sylvanveil_elder_second_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_second_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_second_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_second_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_second_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_elder_second_overworld_sheet.png` | 512x1920 | PNG | transparan (76%) | OK |  |
| `npc_sylvanveil_elder_second_sheet.png` | 512x1024 | PNG | transparan (76%) | OK | sementara |
| `npc_sylvanveil_elder_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `npc_sylvanveil_grocer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (82%) | OK | sementara |
| `npc_sylvanveil_grocer_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_sylvanveil_guard_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_guard_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_guard_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_guard_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_guard_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_guard_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK |  |
| `npc_sylvanveil_guard_sheet.png` | 512x1024 | PNG | transparan (78%) | OK | sementara |
| `npc_sylvanveil_innkeeper_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK | sementara |
| `npc_sylvanveil_innkeeper_sheet.png` | 512x1024 | PNG | transparan (78%) | OK | sementara |
| `npc_sylvanveil_rune_seller_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_sylvanveil_rune_seller_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK | sementara |
| `npc_sylvanveil_rune_seller_sheet.png` | 512x1024 | PNG | transparan (74%) | OK | sementara |
| `npc_tavern_keeper_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_tavern_keeper_sheet.png` | 512x1024 | PNG | transparan (72%) | OK |  |
| `npc_vaelen_armorer_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_armorer_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_vaelen_armorer_sheet.png` | 512x1024 | PNG | transparan (78%) | OK | sementara |
| `npc_vaelen_duke_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_duke_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_duke_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_duke_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_duke_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_duke_overworld_sheet.png` | 512x1920 | PNG | transparan (74%) | OK |  |
| `npc_vaelen_duke_sheet.png` | 512x1024 | PNG | transparan (75%) | OK | sementara |
| `npc_vaelen_grocer_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_grocer_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_vaelen_grocer_sheet.png` | 512x1024 | PNG | transparan (77%) | OK | sementara |
| `npc_vaelen_innkeeper_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_innkeeper_overworld_sheet.png` | 512x1920 | PNG | transparan (73%) | OK | sementara |
| `npc_vaelen_innkeeper_sheet.png` | 512x1024 | PNG | transparan (73%) | OK | sementara |
| `npc_vaelen_rider_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rider_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rider_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rider_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rider_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rider_overworld_sheet.png` | 512x1920 | PNG | transparan (82%) | OK |  |
| `npc_vaelen_rider_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_vaelen_rune_seller_overworld_sheet.jpg` | 1248x832 | JPEG | hijau #00FF00 | OK |  |
| `npc_vaelen_rune_seller_overworld_sheet.png` | 512x1920 | PNG | transparan (77%) | OK | sementara |
| `npc_vaelen_rune_seller_sheet.png` | 512x1024 | PNG | transparan (77%) | OK | sementara |
| `npc_village_child_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_village_child_sheet.png` | 512x1024 | PNG | transparan (79%) | OK |  |
| `npc_village_elder_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_village_elder_sheet.png` | 512x1024 | PNG | transparan (74%) | OK |  |
| `npc_wounded_villager_sheet.jpeg` | 1408x2816 | JPEG | hijau #00FF00 | OK |  |
| `npc_wounded_villager_sheet.png` | 512x1024 | PNG | transparan (80%) | OK |  |
| `npc_zepharion_officer_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_officer_overworld_backleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_officer_overworld_frontleft.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_officer_overworld_left.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_officer_overworld_sheet.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_officer_overworld_sheet.png` | 512x1920 | PNG | transparan (81%) | OK |  |
| `npc_zepharion_officer_sheet.png` | 512x1024 | PNG | transparan (82%) | OK | sementara |
| `npc_zepharion_scout_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_scout_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_scout_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_scout_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_scout_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_zepharion_scout_overworld_sheet.png` | 512x1920 | PNG | transparan (78%) | OK |  |
| `npc_zepharion_scout_sheet.png` | 512x1024 | PNG | transparan (79%) | OK | sementara |
| `prop_deer_mist.png` | 1600x800 | PNG | transparan (86%) | OK |  |
| `prop_horse_brown.png` | 2880x1440 | PNG | transparan (83%) | OK |  |
| `prop_horse_graze.png` | 2880x1440 | PNG | transparan (83%) | OK |  |
| `prop_horse_saddled.png` | 2880x1440 | PNG | transparan (83%) | OK |  |
| `prop_horse_white.png` | 2880x1440 | PNG | transparan (83%) | OK |  |
| `prop_rider_vaelen.png` | 3200x1600 | PNG | transparan (85%) | OK |  |
| `prop_rider_zepharion.png` | 3200x1600 | PNG | transparan (85%) | OK |  |

### `assets/sprites/ch3/` (129)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `char_ch2_talia_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_cassian_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_cassian_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_cassian_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_cassian_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_cassian_overworld_sheet.jpeg` | 1024x768 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_dorian_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_evelyn_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_evelyn_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_evelyn_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_evelyn_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_evelyn_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_helena_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_kaelen_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_sera_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_sera_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_sera_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_sera_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_sera_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_stonehand_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `char_ch3_stonehand_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `char_ch3_stonehand_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_stonehand_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_stonehand_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_toby_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_toby_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_toby_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_toby_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_toby_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_battle_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `char_ch3_vespera_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_banker_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_banker_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_banker_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_banker_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_banker_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_corvus_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_corvus_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_corvus_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_corvus_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_corvus_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_clerk_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_clerk_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_clerk_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_clerk_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_clerk_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_envoy_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_envoy_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_envoy_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_envoy_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_council_envoy_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_gildencross_dealer_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_dealer_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_dealer_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_dealer_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_dealer_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_gildencross_innkeeper_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_innkeeper_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_innkeeper_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_innkeeper_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_gildencross_innkeeper_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ironhollow_armorer_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_armorer_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_armorer_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_armorer_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_armorer_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ironhollow_innkeeper_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_innkeeper_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_innkeeper_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_innkeeper_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_ironhollow_innkeeper_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_pawnbroker_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_pawnbroker_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_pawnbroker_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_pawnbroker_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_pawnbroker_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ren_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ren_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ren_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ren_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_ren_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_solis_grocer_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_solis_grocer_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_solis_grocer_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_solis_grocer_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_solis_innkeeper_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_solis_innkeeper_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_solis_innkeeper_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_solis_innkeeper_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_solis_innkeeper_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_spire_innkeeper_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_innkeeper_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_innkeeper_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_innkeeper_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_innkeeper_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_spire_rune_seller_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_rune_seller_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_rune_seller_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_rune_seller_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_spire_rune_seller_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_grocer_overworld_back.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_valenport_grocer_overworld_backleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_valenport_grocer_overworld_frontleft.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_valenport_grocer_overworld_left.jpg` | 1248x832 | JPEG | hijau #00FF00 | BELUM |  |
| `npc_ch3_valenport_grocer_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_innkeeper_overworld_back.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_innkeeper_overworld_backleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_innkeeper_overworld_frontleft.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_innkeeper_overworld_left.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `npc_ch3_valenport_innkeeper_overworld_sheet.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |

### `assets/portraits/ch3/` (45)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `char_ch3_cassian_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_cassian_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_cassian_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DCDFE4) | BELUM |  |
| `char_ch3_cassian_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_cassian_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_dorian_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0E2E7) | BELUM |  |
| `char_ch3_dorian_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE2E6) | BELUM |  |
| `char_ch3_dorian_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_dorian_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0E2E7) | BELUM |  |
| `char_ch3_dorian_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0E2E7) | BELUM |  |
| `char_ch3_evelyn_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_evelyn_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_evelyn_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDE0E4) | BELUM |  |
| `char_ch3_evelyn_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_evelyn_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_helena_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_helena_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_helena_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDE0E4) | BELUM |  |
| `char_ch3_helena_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_helena_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_kaelen_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_kaelen_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_kaelen_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDDFE4) | BELUM |  |
| `char_ch3_kaelen_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_kaelen_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_sera_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_sera_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_sera_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDE0E4) | BELUM |  |
| `char_ch3_sera_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_sera_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE1E6) | BELUM |  |
| `char_ch3_stonehand_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | BELUM |  |
| `char_ch3_stonehand_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_stonehand_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DCE0E4) | BELUM |  |
| `char_ch3_stonehand_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_stonehand_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_toby_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_toby_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |
| `char_ch3_toby_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDE0E4) | BELUM |  |
| `char_ch3_toby_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_toby_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_vespera_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_vespera_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_vespera_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDDFE4) | BELUM |  |
| `char_ch3_vespera_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE0E5) | BELUM |  |
| `char_ch3_vespera_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E6) | BELUM |  |

### `assets/portraits/` (70)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `char_02_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D5D7DD) | OK |  |
| `char_02_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D5D7DC) | OK |  |
| `char_02_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D4D7DC) | OK |  |
| `char_02_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D5D7DC) | OK |  |
| `char_02_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D6D8DD) | OK |  |
| `char_03_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_03_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_03_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#EBEBEA) | OK |  |
| `char_03_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_03_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_04_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFDFDD) | OK |  |
| `char_04_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFDFDD) | OK |  |
| `char_04_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DDDDDC) | OK |  |
| `char_04_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFDFDE) | OK |  |
| `char_04_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFDFDD) | OK |  |
| `char_05_angry.jpg` | 2048x2048 | JPEG | polos, tanpa alpha (#E4E3E2) | OK |  |
| `char_05_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E3E3E2) | OK |  |
| `char_05_neutral.jpg` | 2048x2048 | JPEG | polos, tanpa alpha (#E2E2E1) | OK |  |
| `char_05_sad.jpg` | 2048x2048 | JPEG | polos, tanpa alpha (#E4E3E2) | OK |  |
| `char_05_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E4E3E2) | OK |  |
| `char_06_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E1E1E0) | OK |  |
| `char_06_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_06_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0E0DF) | OK |  |
| `char_06_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_06_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E1E1DF) | OK |  |
| `char_07_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DBDBDA) | OK |  |
| `char_07_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DBDBDA) | OK |  |
| `char_07_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DADAD9) | OK |  |
| `char_07_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DBDBDA) | OK |  |
| `char_07_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DBDBD9) | OK |  |
| `char_08_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_08_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEA) | OK |  |
| `char_08_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#EAEAEA) | OK |  |
| `char_08_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#EBECEA) | OK |  |
| `char_08_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#ECECEB) | OK |  |
| `char_ch2_bramwell_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE2E7) | OK |  |
| `char_ch2_bramwell_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE2E7) | OK |  |
| `char_ch2_bramwell_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DEE1E5) | OK |  |
| `char_ch2_bramwell_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE2E7) | OK |  |
| `char_ch2_bramwell_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFE2E7) | OK |  |
| `char_ch2_elara_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E5E9EF) | OK |  |
| `char_ch2_elara_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E5E9EF) | OK |  |
| `char_ch2_elara_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E4E8EE) | OK |  |
| `char_ch2_elara_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E5E9EF) | OK |  |
| `char_ch2_elara_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E5E9EF) | OK |  |
| `char_ch2_garrick_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DADFE1) | OK |  |
| `char_ch2_garrick_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DADFE0) | OK |  |
| `char_ch2_garrick_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D9DDDF) | OK |  |
| `char_ch2_garrick_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DADFE1) | OK |  |
| `char_ch2_garrick_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DADFE1) | OK |  |
| `char_ch2_lyra_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D7DADF) | OK |  |
| `char_ch2_lyra_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D8DBDF) | OK |  |
| `char_ch2_lyra_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D6DADD) | OK |  |
| `char_ch2_lyra_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D7DADF) | OK |  |
| `char_ch2_lyra_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#D7DADF) | OK |  |
| `char_ch2_talia_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_ch2_talia_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_ch2_talia_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0E0E0) | OK |  |
| `char_ch2_talia_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_ch2_talia_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E2E2E0) | OK |  |
| `char_ch2_thalion_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E7E7E5) | OK |  |
| `char_ch2_thalion_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E7E7E5) | OK |  |
| `char_ch2_thalion_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E5E6E5) | OK |  |
| `char_ch2_thalion_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E7E7E5) | OK |  |
| `char_ch2_thalion_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E7E7E5) | OK |  |
| `hero_01_angry.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E1DFE5) | OK |  |
| `hero_01_happy.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E1DFE5) | OK |  |
| `hero_01_neutral.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#DFDFE3) | OK |  |
| `hero_01_sad.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E0DFE5) | OK |  |
| `hero_01_surprised.jpg` | 1024x1024 | JPEG | polos, tanpa alpha (#E1E0E5) | OK |  |

### `assets/references/ch3/` (4)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `horse_council_cart.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `horse_solis_war.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `horse_solis_war_turnaround.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |
| `rider_dorian.jpeg` | 1152x864 | JPEG | hijau #00FF00 | OK |  |

### `assets/references/` (1)

| Berkas | Ukuran | Format | Latar | Impor | Catatan |
|---|---|---|---|---|---|
| `horse_reference.jpeg` | 2304x1728 | JPEG | hijau #00FF00 | OK |  |
