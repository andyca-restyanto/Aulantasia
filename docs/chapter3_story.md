# Chapter 3: Kebangkitan di Jantung Aulantasia

Rancangan cerita dan data Chapter 3. Dialog, karakter, boss, War Battle, dan markas sudah ada di `data/json/`. Scene-nya di `scenes/world/chapter3/` dan `scenes/castle/`, dan alurnya bisa dimainkan dari Frostgate sampai akhir chapter. Sisanya ada di [bagian 8](#8-yang-belum-dibuat).

- [1. Inti cerita](#1-inti-cerita)
- [2. Peta Central](#2-peta-central)
- [3. Alur utama](#3-alur-utama)
- [4. Rekrutan](#4-rekrutan)
- [5. Sub-story](#5-sub-story)
- [6. Kastil Aethel-Crown](#6-kastil-aethel-crown)
- [7. Pertarungan](#7-pertarungan)
- [8. Yang belum dibuat](#8-yang-belum-dibuat)

## 1. Inti cerita

Kanselir Corvus, pemimpin Konsil Bangsawan Central, dibayar Zepharion untuk menutup gerbang selama Barat dibakar. Menurut hitungannya Central tidak bisa menang, jadi ia menyerahkan pinggirannya supaya tengahnya selamat.

| Petunjuk lama | Jawabannya di Chapter 3 |
|---|---|
| Surat Raiden untuk Corvin (Chapter 2) | Salinannya sampai ke Corvus dan dipakai untuk menuduh Raiden mata-mata |
| Emas baru di laci Bosko (Chapter 2) | Dicetak di ruang bawah bank Gildencross |
| Dewan Pedagang Misstown yang disuap (Chapter 2) | Uangnya tercatat di buku hitam Corvus |
| Pengungsi yang hilang (Chapter 1) | Didaftar Konsil, lalu dikirim ke Timur sebagai bahan bakar Soul Cannon |
| Raja Zepharion yang diracun (Chapter 1) | Racunnya dibeli Dewan Bangsawan Zepharion dari Corvus |
| Titik lemah Soul Cannon (Chapter 1 dan 2) | Bramwell menemukan Penjinak: larasnya retak bila didinginkan mendadak |

**Tokoh kunci tiap adegan** adalah Raiden, Lyra, Mira atau Yumi, Bramwell, dan Cassian. Yang lain hanya berbicara bila adegannya memang tentang mereka.

| Tokoh kunci | Perannya di chapter ini |
|---|---|
| Raiden | Dari buronan menjadi orang yang ditanya "kami harus berkumpul di mana" |
| Lyra | Pembaca bukti: tanggal maklumat, nomor lemari besi, peta Aethel-Crown |
| Mira | Menelusuri gerobak pengungsi sampai ke angkanya: 2.104 orang |
| Yumi | Penyambung ke rumah: Ishwara, Tetua, dan Bu Sari |
| Bramwell | Membuktikan Soul Cannon bisa dikalahkan |
| Cassian | Menjelaskan rencana dan alasan tiap langkah kepada pemain |

Nama yang mirip sengaja disinggung di dialog supaya pemain tidak bingung: Vance dan Vane, Kaelen dan Kael, Vespera dan Vesper, serta Garrick Stonehand yang selalu dipanggil Stonehand.

## 2. Peta Central

Central punya petanya sendiri. Frostgate ada di ujung kanannya dan menjadi satu-satunya pintu masuk dari Barat. Gerbang Northwatch ada di ujung atas, dan di baliknya lokasi `north_border` di World Map lama.

| Tempat | Letak | Kekhasan | Suasana |
|---|---|---|---|
| Frostgate | Ujung kanan | Pintu masuk dari Barat | Kota salju, sudah ada |
| Hearthwell | Setelah Frostgate | Desa pembuka | Sudah ada |
| Valenport | Kanan tengah | Arsip, hukum, diplomasi | Gedung putih, jalan lurus, papan pengumuman |
| Solis-Acre | Bawah | Lumbung pangan dan kuda perang | Ladang gandum luas, lumbung besar, kincir |
| Ironhollow | Kiri bawah | Tempa senjata dan metalurgi berat | Kota di lembah berasap, tungku raksasa |
| Caelum-Spire | Kiri atas | Menara Rune dan penelitian sihir | Menara kaca di atas awan |
| Gildencross | Kanan atas | Bank, pegadaian, pasar gelap | Marmer dan kristal di atas, kanal gelap di bawah |
| Aethel-Crown | Tepat di tengah | Dungeon, lalu markas | Benteng runtuh di bukit batu, dikelilingi danau |
| Gerbang Northwatch | Ujung atas | Penghubung ke Utara | Tembok di celah gunung bersalju |

## 3. Alur utama

Tiap dialog menyalakan flag yang menjadi syarat dialog berikutnya. Baris bertanda panah dijalankan otomatis setelah pertarungannya dimenangkan.

| No | Dialog | Tempat | Isi | Selesai |
|---|---|---|---|---|
| 0 | `ev_ch2_to_ch3_bridge`, lalu `ch2_ev18_frostgate_refuge` | Jalan dari Hearthwell, lalu Frostgate | Chapter 3 dimulai di perjalanan, tanpa layar akhir Chapter 2 | `ch3_frostgate_arrived` |
| 1 | `ch3_ev01_frostgate_morning` | Frostgate | Pagi pertama | `ch3_started` |
| 2 | `ch3_ev02_frostgate_ultimatum` | Frostgate, gerbang timur | Maklumat Konsil menyebut Raiden buron; Halden membiarkan mereka pergi | `ch3_decree_seen` |
| 3 | `ch3_ev02b_frostgate_pursuit` → `ch3_ev02c_into_central` | Jalan setelah gerbang barat | Dikejar regu pemburu | `ch3_frostgate_escaped` |
| 4 | `ch3_ev03_valenport_arrival` | Valenport, pintu masuk | Poster buron dan gerobak pengungsi ke Timur | `ch3_valenport_arrived` |
| 5 | `ch3_ev04_council_hearing` | Valenport, balai sidang | Permohonan ditolak; Cassian menyela dengan Pasal 9 | `ch3_valenport_rejected` |
| 6 | `ch3_ev05_cassian_archive` | Valenport, gudang arsip | Maklumatnya ditulis tiga hari sebelum Vaelen diserang. **Cassian bergabung** | `ch3_cassian_joined` |
| 7 | `ch3_ev06_smoke_over_central` | Peta Central, luar Valenport | Tiga kota diserang bersamaan | `ch3_central_attacked` |
| 8 | `ch3_ev07_solis_acre_raid` → `ch3_ev07b_solis_saved` | Solis-Acre, lumbung | Menyelamatkan lumbung. **Dorian bergabung** | `ch3_solis_saved` |
| 9 | `ch3_ev08_ironhollow_furnace` → `ch3_ev08b_ironhollow_silent` | Ironhollow, halaman tungku | Laras Soul Cannon dibuat di Central. **Bramwell bergabung** | `ch3_ironhollow_saved` |
| 10 | `ch3_ev09_caelum_spire_siege` → `ch3_ev09b_caelum_spire_saved` | Caelum-Spire, kaki menara | Malakor kembali; nasib pengungsi terungkap. **Elara bergabung** | `ch3_spire_saved` |
| 11 | `ch3_ev10_gildencross_vault` | Gildencross, lemari besi 14 | Buku hitam Corvus | `ch3_vault_opened` |
| 12 | `ch3_ev10b_council_exposed` → `ch3_ev11_need_a_home` | Gildencross, balai lelang | Buku dibacakan di depan umum, Corvus kabur, lalu Cassian mengusulkan Aethel-Crown | `ch3_council_exposed`, `ch3_crown_expedition` |
| 13 | `ch3_ev12_aethel_crown_gate` | Aethel-Crown, gerbang | Gerbang mengenali segel Raiden. **Stonehand bergabung** | `ch3_stonehand_joined` |
| 14 | `ch3_ev13_crown_sentinel` → `ch3_ev13b_castle_claimed` | Aethel-Crown, aula utama (ujung dungeon) | Ujian Penjaga Mahkota; benteng menjadi markas | `castle_hq_obtained` |
| 15 | `ch3_ev14_first_night` | Aula utama | Orang berdatangan, Tetua Desa tiba. **Sera bergabung** | `ch3_hq_first_night` |
| 16 | `ch3_ev15_war_council` | Meja peta | Rencana merebut Northwatch, dan peringatan untuk menyelesaikan urusan | `ch3_war_council_done` |
| 17 | `ch3_ev15b_northwatch_march` | Berbicara dengan Cassian | Pilihan berangkat atau menunda | `ch3_northwatch_march` |
| 18 | `ch3_ev16_northwatch_assault` → War Battle → `ch3_ev16b_gate_warden` → boss → `ch3_ev17_gate_opens` | Northwatch | Gerbang terbuka ke Utara, Bu Sari kembali, Corvus ditangkap | `ch3_northwatch_opened` |
| 19 | `ch3_ev18_eastern_call` | Aula utama | Ren datang dari Timur: pengungsi masih hidup, Soul Cannon besar sudah dicoba | `ch3_eastern_call_heard` |
| 20 | `ch3_ev19_preparations` | Meja peta, malam | Persiapan membantu Timur | `ch3_completed`, lalu layar akhir chapter |

## 4. Rekrutan

Tiga belas rekrutan: empat dari Chapter 2 dan sembilan baru. Yang bukan petarung bertanda `"combatant": false`: dihitung sebagai Gema, tetapi tidak masuk party maupun bar.

| Karakter | Gema | Jenis | Cara bergabung | Ruangan | Keahlian di markas |
|---|---|---|---|---|---|
| Lord Cassian Vance | Langit 8 | Spesialis | Event utama, Valenport | Strategy Room | Komandan Dewan Perang: mengatur War Battle |
| Garrick Stonehand | Bumi 43 | Spesialis | Event utama, Aethel-Crown | Foundry (Bengkel Tempa Utama) | Empu senjata: batas level senjata, dan memimpin perluasan kastil |
| Sera | Bumi 44 | Spesialis | Auto-join, malam pertama | Courier Post (Pos Kurir) | Kurir dan kurator peta: kabar sub-story, letak calon Gema |
| Toby | Bumi 45 | Spesialis | Side-quest Gildencross | Boatworks (Bengkel Dermaga dan Rekayasa) | Pengrajin perahu dan mekanik jembatan: jalan pintas dan jalur air |
| Lady Evelyn | Langit 10 | Spesialis, **bisa terlewat** | Side-quest Valenport | Treasury (Ruang Perbendaharaan) | Bangsawan pembelot dari Gildencross: kas kastil dan jalur dagang |
| Dorian | Langit 11 | Petarung | Auto-join, Solis-Acre | Supply Depot (Gudang Logistik dan Dapur Umum) | Pengawal berkuda: bekal penguat party |
| Archmage Vespera | Langit 9 | Petarung | Side-quest Caelum-Spire | Rune Sanctuary (Sanctuary Rune) | Meneliti dan memperkuat Rune |
| Kaelen | Bumi 46 | Petarung, **bisa terlewat** | Side-quest Solis-Acre dan Gildencross | Archery Field (Lapangan Panah) | Pemanah bayangan, mantan pengawal Konsil: melatih pemanah |
| Sister Helena | Bumi 47 | Petarung, **bisa terlewat** | Side-quest Caelum-Spire dan Solis-Acre | Chapel (Kapel Pemulihan) | Doa pemulihan sebelum berangkat |
| Bramwell | Bumi 40 | Petarung | Event utama, Ironhollow | Alchemy Lab | Item pertarungan dan Penjinak |
| Elara | Langit 7 | Petarung | Event utama, Caelum-Spire | Mist Observatory | Menyembunyikan kastil |
| Talia | Bumi 41 | Petarung | `ch3_join_talia`, Gildencross | Trading Post | Toko dan taksiran |
| Thalion | Bumi 42 | Petarung | `ch3_join_thalion`, Caelum-Spire | Archery Range | Pasukan pemanah |

Talia dan Thalion hanya datang bila sub-story mereka di Chapter 2 selesai (`ch2_sub_talia_done`, `ch2_sub_thalion_done`). Pasang flag itu sebagai `required_flag` pada NPC-nya.

**Batas waktu yang bisa terlewat** (`missables.json`)

| Karakter | Terbuka sejak | Hilang saat | Alasannya |
|---|---|---|---|
| Lady Evelyn | `ch3_cassian_joined` | `ch3_council_exposed` (pertarungan balai lelang menang) | Corvus membawanya saat kabur |
| Kaelen | `ch3_solis_saved` | `castle_hq_obtained` (Aethel-Crown direbut) | Urusannya di Gildencross selesai dan ia pergi |
| Sister Helena | `ch3_spire_saved` | `ch3_northwatch_march` (berangkat ke Northwatch) | Gerobak Konsil menjemput pasiennya |

Tiap orang itu menyebut batas waktunya sendiri di dialog, dan Cassian mengingatkan sekali lagi di `ch3_ev15_war_council`.

## 5. Sub-story

| Sub-story | Urutan dialog | Item |
|---|---|---|
| Kursi Ketujuh (Evelyn) | `ch3_sub_evelyn_request`, `_signet`, `_done` | `evelyn_signet`, ruang barang sitaan Valenport |
| Panah Tanpa Majikan (Kaelen) | `ch3_sub_kaelen_ambush`, pertarungan, `_spared`, lalu `_coin` di Gildencross | - |
| Tenda Putih (Helena) | `ch3_sub_helena_request`, `_crate`, `_done` | `helena_medicine_crate`, gudang Konsil di Solis-Acre |
| Perahu Bernama Kolonel (Toby) | `ch3_sub_toby_request`, `_satchel`, `_done` | `toby_satchel` (tas perkakas berisi gambar jembatan Konsil), saluran bawah pasar gelap |
| Lensa Langit (Vespera) | `ch3_sub_vespera_request`, `_lens`, `_done` | `vespera_lens`, ruang bawah menara |

Benda-benda itu diletakkan sebagai `Inspectable.tscn` dengan `dialogue_id` dialog penemuannya.

## 6. Kastil Aethel-Crown

Datanya di `castle.json`. Yang dihitung adalah `GameState.recruited_echoes` (termasuk Raiden, tanpa Guest).

| Level | Rekrutan aktif | Yang terbuka | Adegan |
|---|---|---|---|
| 1 | 1-10 | Aula utama, satu tempat istirahat, meja peta taktis | `ch3_ev13b_castle_claimed` |
| 2 | 11-25 | Lantai dua, sayap kiri | `hq_castle_level_2` |
| 3 | 26-50 | Lantai tiga, ruang bawah tanah, sayap kanan | `hq_castle_level_3` |
| 4 | 51-80 | Lantai empat, area tambahan di lantai 1-3 | `hq_castle_level_4` |
| 5 | 81-108 | Area tambahan di lantai 1-4 | `hq_castle_level_5` |

Saat kastil direbut pemain sudah punya 14 sampai 21 Gema, jadi syarat Level 2 sudah terpenuhi. Supaya Level 1 tetap terasa, kastil **selalu mulai di Level 1** dan naik paling banyak satu level tiap pemain bermalam (`CastleProgress.gd`). Level 2 karena itu terbuka setelah malam pertama. Chapter 3 berakhir dengan 15 sampai 22 Gema, masih di Level 2, jadi semua ruangan rekrutan Chapter 3 ada di Level 1 dan 2. Karena itu bengkel Toby ada di sayap kiri; dermaga bawah tanah (`Harbor`) baru terbuka di Level 3.

## 7. Pertarungan

Diuji dengan simulasi: party enam orang setingkat boss, perlengkapan toko Chapter 1, 12 kali tiap mode.

| Encounter | Lawan | Pemain aktif | Auto Battle |
|---|---|---|---|
| `battle_ch3_frostgate_pursuers` | Regu pemburu, Lv 14 | 12/12 | 12/12 |
| `battle_ch3_solis_granary` | Pembakar lumbung, Lv 15 | 12/12 | 12/12 |
| `battle_ch3_kaelen_duel` | Kaelen (busur), Lv 16 | 12/12, 7 ronde | 12/12 |
| `battle_ch3_ironhollow_overseer` | Mandor Tungku, Lv 16 | 12/12, 7 ronde | 5/12 |
| `battle_ch3_spire_malakor` | Malakor, Lv 17 | 12/12, 9 ronde | 4/12 |
| `battle_ch3_gildencross_guards` | Penjaga bayaran Corvus, Lv 17 | 12/12 | 12/12 |
| `battle_ch3_crown_sentinel` | Penjaga Mahkota, Lv 18 | 12/12, 8 ronde | 12/12 |
| `battle_ch3_northwatch_warden` | Panglima Gerbang, Lv 19 | 12/12, 10 ronde | 0/12 |

**War Battle `war_ch3_northwatch`:** bertahan 8 giliran di depan rumah derek (petak `G`), yang hanya bisa dimasuki dari tiga petak di depannya. Giliran 3 pengintai datang dari kiri, giliran 5 Soul Cannon dilumpuhkan Bramwell, giliran 8 serangan terakhir. Pemain simulasi yang tidak selalu menjaga ketiga petak itu menang 18 dari 20, dan 20 dari 20 bila Dorian dan Kaelen ikut.

## 8. Yang belum dibuat

1. Gambar sembilan karakter, NPC `npc_ch3_*`, dan tiga boss baru (`boss_ch3_furnace_overseer`, `boss_ch3_crown_sentinel`, `boss_ch3_northwatch_warden`). Sekarang mereka memakai sheet NPC atau musuh lain (`sprite_sheet`), dan potretnya placeholder.
2. Fungsi ruangan kastil selain toko, pandai besi, tempat istirahat, bar, dan meja peta. Penghuni lainnya baru bisa diajak bicara.
3. Rekrutan untuk Level 3 ke atas. Chapter 3 berakhir dengan paling banyak 22 Gema, jadi lantai tiga, lantai empat, ruang bawah tanah, dan sayap kanan baru dipakai mulai chapter berikutnya.
4. Desa Perbatasan Utara yang sebenarnya. Di World Map lama, `north_border` langsung masuk ke Gerbang Northwatch.
5. Chapter 4, beserta `continue` milik Chapter 3 di `chapters.json`.
