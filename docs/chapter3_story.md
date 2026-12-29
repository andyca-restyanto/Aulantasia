# Chapter 3: Kebangkitan di Jantung Aulantasia

Rancangan cerita dan data Chapter 3. Dialog, karakter, boss, War Battle, dan markas sudah ada di `data/json/`. Scene-nya di `scenes/world/chapter3/` dan `scenes/castle/`, dan alurnya bisa dimainkan dari Frostgate sampai akhir chapter. Sisanya ada di [bagian 10](#10-yang-belum-dibuat).

- [1. Inti cerita](#1-inti-cerita)
- [2. Peta Central](#2-peta-central)
- [3. Alur utama](#3-alur-utama)
- [4. Rekrutan](#4-rekrutan)
- [5. Sub-story](#5-sub-story)
- [6. Kastil Aethel-Crown](#6-kastil-aethel-crown)
- [7. Pertarungan](#7-pertarungan)
- [8. Katalog toko Chapter 3](#8-katalog-toko-chapter-3)
- [9. Pemicu dan urutan kemunculan](#9-pemicu-dan-urutan-kemunculan)
- [10. Yang belum dibuat](#10-yang-belum-dibuat)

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
| Yumi | Penyambung ke rumah: Ishwara, Tetua, dan Pak Sardi |
| Bramwell | Membuktikan Soul Cannon bisa dikalahkan |
| Cassian | Menjelaskan rencana dan alasan tiap langkah kepada pemain |

Nama yang mirip sengaja disinggung di dialog supaya pemain tidak bingung: Vance dan Vane, Kaelen dan Kael, Vespera dan Vesper, serta Garrick Stonehand yang selalu dipanggil Stonehand.

## 2. Peta Central

Central punya petanya sendiri. Frostgate ada di ujung kanannya dan menjadi satu-satunya pintu masuk dari Barat. Gerbang Northwatch ada di ujung atas, dan di baliknya sepuluh layar Pegunungan Northwatch (`NorthwatchPass1` sampai `10`). Jalannya bercabang di Area 6: ke timur menuju Pos Perbatasan Utara lalu lokasi `north_border` di World Map lama, ke utara menuju Gerbang Salju Utara yang tertutup sampai Chapter 6 (`ch6_north_border_open`).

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

**Rumah yang bisa dimasuki.** Ucapan penghuninya berganti menurut flag kotanya, dan satu benda di tiap rumah bisa diperiksa.

| Kota | Rumah | Penghuni | Yang diceritakan |
|---|---|---|---|
| Valenport | Hakim pensiun | Hakim Rosalind | Curiga pada putusan yang terlalu rapi |
| Valenport | Juru salin | Pak Edric | Sengaja menggambar hidung Raiden salah di poster |
| Valenport | Rumah sewa | Bu Nira dan Tomi | Pengungsi yang menolak naik gerobak ke Timur |
| Solis-Acre | Penjaga lumbung | Kakek Alder dan Nilo | Hitungan karung sebelum dan sesudah kebakaran |
| Solis-Acre | Ladang selatan | Pak Gorren | Konsil meminta separuh panen |
| Solis-Acre | Peternak lebah | Bu Hanna | Asap serangan |
| Ironhollow | Pelebur | Pak Dorrin | Tungku yang menyala siang malam |
| Ironhollow | Tukang sepatu | Bu Pella | Sol sepatu pekerja yang gosong |
| Ironhollow | Juru gambar | Pak Corben | Tahu bahwa "pipa air" itu senjata |
| Caelum-Spire | Peniup kaca | Pak Renz | Kaca yang retak selama pengepungan |
| Caelum-Spire | Pengamat bintang | Nenek Oriel | Sembilan puluh sembilan bintang |
| Caelum-Spire | Kamar kos | Ivo dan Petra | Murid yang terkurung di kamar |
| Gildencross | Juru hitung | Bu Odette | Catatan uang "untuk K" |
| Gildencross | Pelayan hotel | Lise dan Pim | Pintu kecil di seberang kanal |
| Gildencross | Tukang perahu | Pak Sorin | Perahu tanpa lampu di malam hari |
| Valenport | Penabuh lonceng | Pak Osric | Lonceng sidang yang dipukul lebih awal |
| Valenport | Tukang roti | Bu Marlen | Pesanan roti gerobak Konsil yang terus berkurang |
| Solis-Acre | Pembuat orang-orangan sawah | Pak Wendel | Orang-orangan yang hilang dari ladang |
| Solis-Acre | Dokter hewan | Pak Sava | Ternak saat penyerbuan |
| Ironhollow | Juru masak asrama | Pak Humbert | Jam makan pekerja |
| Ironhollow | Pekerja tungku | Rook dan Adela | Kecelakaan laras |
| Caelum-Spire | Penjilid buku | Pak Lucan | Pintu yang diganjal ensiklopedia |
| Caelum-Spire | Pembuat lilin | Nero | Lampu sihir yang mati saat dikepung |
| Gildencross | Penjudi | Tuan Varro | Taruhan soal Corvus |
| Gildencross | Tukang kebun hotel | Kakek Fulke | Bunga emas tamu kamar atas |

**Bengkel tempa.** Satu di tiap kota, dengan aturan tempa yang sama seperti bengkel markas (hanya Potch, tanpa bahan: 150, 300, 500, lalu 800 untuk Lv 2 sampai 5): Pak Harrold (Valenport), Tilda (Solis-Acre), Pak Bront (Ironhollow, guru Stonehand), Kestra (Caelum-Spire), dan Elowen (Gildencross).

**Slot Guest.** Cassian mengisi slot Guest sejak bergabung sampai kastil didapat, lalu lagi selama penyerbuan Northwatch. Stonehand ikut sebagai Guest dari gerbang Aethel-Crown sampai kastil didapat. Daftarnya `guests` di `story_party.json`.

## 3. Alur utama

Tiap dialog menyalakan flag yang menjadi syarat dialog berikutnya. Baris bertanda panah dijalankan otomatis setelah pertarungannya dimenangkan.

| No | Dialog | Tempat | Isi | Selesai |
|---|---|---|---|---|
| 0 | `ev_ch2_to_ch3_bridge`, lalu `ch2_ev18_frostgate_refuge` | Jalan dari Hearthwell, lalu Frostgate | Chapter 3 dimulai di perjalanan, tanpa layar akhir Chapter 2 | `ch3_frostgate_arrived` |
| 1 | `ch3_ev01_frostgate_morning` | Frostgate | Pagi pertama | `ch3_started` |
| 2 | `ch3_ev02_frostgate_ultimatum` | Frostgate, gerbang timur | Maklumat Konsil menyebut Raiden buron; Halden membiarkan mereka pergi | `ch3_decree_seen` |
| 3 | `ch3_ev02b_frostgate_pursuit` → `ch3_ev02c_into_central` | Jalan setelah gerbang barat | Dikejar regu pemburu | `ch3_frostgate_escaped` |
| 4 | `ch3_ev03_valenport_arrival` | Valenport, pintu masuk | Poster buron dan gerobak pengungsi ke Timur | `ch3_valenport_arrived` |
| 5 | `ch3_ev04_council_hearing` | Valenport, balai sidang | Dua belas kursi terisi. Permohonan ditolak sebelas tangan, kursi ketujuh diam; Cassian menyela dengan Pasal 9 | `ch3_valenport_rejected` |
| 6 | `ch3_ev05_cassian_archive` | Valenport, gudang arsip | Maklumatnya ditulis tiga hari sebelum Vaelen diserang. **Cassian bergabung** | `ch3_cassian_joined` |
| 6b | `ch3_ev05b_secret_shelf` | Gudang arsip | Pintu keluar dijaga; mencari rak huruf W lewat goresan lantai, lalu raknya bergeser | `ch3_archive_shelf_open` |
| 6c | `ch3_ev05c_behind_shelf`, `ch3_ev05d_under_the_hall` | `ValenportPassage.tscn` | Harus keluar sebelum lonceng kedua. Dari bawah balai terdengar Corvus mengancam kursi ketujuh dan memberangkatkan enam gerobak | `ch3_passage_entered`, `ch3_passage_overheard` |
| 6d | `ch3_ev05e_waterway` → `ch3_ev05f_waterway_clear`, `ch3_ev05g_sluice_gate` | `ValenportWaterway.tscn` | Pertarungan di saluran air, lonceng kedua berbunyi, pintu air dibuka | `ch3_waterway_cleared`, `ch3_waterway_open` |
| 6e | `ch3_extra_01a`-`01d` | Saluran air, lalu `ValenportLanternCanal.tscn` | Disisipkan di antara `ch3_ev05f` dan `ch3_ev05g`; lihat **Cerita tambahan** | `ch3_extra_01_done` |
| 6f | `ch3_ev05g2_below_the_wall`, lalu `ch3_ev05h_out_of_valenport` | `ValenportCanal1.tscn` sampai `ValenportCanal9.tscn` | Menyusuri kanal di bawah kota, mengikuti lentera yang menyala, sampai keluar di luar tembok | `ch3_canal_entered`, `ch3_valenport_escaped` |
| 7 | `ch3_ev06_smoke_over_central` | Peta Central, luar Valenport | Tiga kota diserang bersamaan | `ch3_central_attacked` |
| 8 | `ch3_ev07_solis_acre_raid` → `ch3_ev07b_solis_saved` | Solis-Acre, lumbung | Menyelamatkan lumbung. **Dorian bergabung** | `ch3_solis_saved` |
| 9 | `ch3_ev08_ironhollow_furnace` → `ch3_ev08b_ironhollow_silent` | Ironhollow, halaman tungku | Satu-satunya krisis Ironhollow: laras Soul Cannon dibuat di Central, dan klem Tungku Inti disabot memakai cap baja palsu. Setelah Mandor kalah pemain memilih cara mendinginkannya, lalu cap palsu bernomor 14 (`false_steel_stamp`) mengarah ke lemari besi Gildencross. **Bramwell bergabung** | `ch3_ironhollow_saved` |
| 10 | `ch3_ev09_caelum_spire_siege` → `ch3_ev09b_caelum_spire_saved` | Caelum-Spire, kaki menara | Malakor kembali; nasib pengungsi terungkap. **Elara bergabung** | `ch3_spire_saved` |
| 11 | `ch3_ev10_gildencross_vault` | Gildencross, lemari besi 14 | Buku hitam Corvus | `ch3_vault_opened` |
| 12 | `ch3_ev10b_council_exposed` → `ch3_ev11_need_a_home` | Gildencross, balai lelang | Buku dibacakan di depan umum, Corvus kabur, lalu Cassian mengusulkan Aethel-Crown | `ch3_council_exposed`, `ch3_crown_expedition` |
| 13 | `ch3_ev12_aethel_crown_gate` | Aethel-Crown, gerbang | Gerbang mengenali segel Raiden. **Stonehand bergabung** | `ch3_stonehand_joined` |
| 13b | `ch3_extra_02a`-`02e` | Galeri Mahkota, lalu `AethelCrownTower.tscn` | Membuka jeruji menuju dungeon | `ch3_extra_02_done` |
| 13c | `field_ch3_crown_bolt` | `AethelCrownDungeon1.tscn` sampai `AethelCrownDungeon7.tscn` | Tujuh layar dari menara ke singgasana; palang di layar 7 membuka jalan pintas galeri | `ch3_crown_seal_open` |
| 14 | `ch3_ev13_crown_sentinel` → `ch3_ev13b_castle_claimed` | Aethel-Crown, aula utama (ujung dungeon) | Ujian Penjaga Mahkota; benteng menjadi markas | `castle_hq_obtained` |
| 15 | `ch3_ev14_first_night` | Balairung (`CastleEventHall.tscn`), lantai dua | Orang berdatangan, Tetua Desa tiba. **Sera bergabung** | `ch3_hq_first_night` |
| 16 | `ch3_ev15_war_council` | Meja peta di Balairung | Rencana merebut Northwatch, dan peringatan untuk menyelesaikan urusan | `ch3_war_council_done` |
| 16b | `ch3_extra_03a`-`03e` | Meja peta, lalu `ValenportCouncilChamber.tscn` | Syarat `ch3_ev15b_northwatch_march` | `ch3_extra_03_done` |
| 17 | `ch3_ev15b_northwatch_march` | Ruang Cassian atau meja peta | Pilihan berangkat atau menunda | `ch3_northwatch_march` |
| 18 | `ch3_ev16_northwatch_assault` → War Battle → `ch3_ev16b_gate_warden` → boss → `ch3_ev17_gate_opens` | Northwatch | Gerbang terbuka ke Utara, Pak Sardi kembali, Corvus ditangkap | `ch3_northwatch_opened` |
| 19 | `ch3_ev18_eastern_call` | Balairung, lantai dua | Ren datang dari Timur: pengungsi masih hidup, Soul Cannon besar sudah dicoba | `ch3_eastern_call_heard` |
| 20 | `ch3_ev19_preparations` | Meja peta, malam | Persiapan membantu Timur | `ch3_completed`, lalu langsung ke pelayaran konvoi Chapter 4 (tanpa layar akhir chapter) |

**Pelarian Valenport.** `ch3_valenport_lockdown` menyala saat Cassian bergabung dan mati saat rombongan keluar; selama itu pintu arsip tertutup penjaga. Simpanan lama yang Cassian-nya sudah bergabung tidak pernah mendapat flag ini, jadi tidak terjebak. Setelah lolos, lorong dan saluran airnya bisa dilewati bolak-balik. Nota dan lilin di lorong hanya memberi petunjuk; nasib pengungsinya baru dijelaskan di `ch3_ev09b`.

### Cerita tambahan

Ketiganya wajib dilewati dan masing-masing ditutup satu mini-boss. Semua ID-nya berawalan `ch3_extra_0{n}`. Tidak ada tokoh rekrutan baru: Pak Linus dan Utusan Severin hanya NPC.

**1. Sinyal Lentera Kanal Valenport** (percabangan saluran air, selama pelarian)

| Dialog | Isi | Selesai |
|---|---|---|
| `01a_wheel_stuck` | Roda pintu air macet karena rantainya ditahan orang dari sisi lain; pintu kecil di kanan jeruji terbuka | `_started` |
| `01b_canal_keeper` | Pak Linus, penjaga lentera, menyembunyikan tujuh orang yang namanya sudah masuk daftar gerobak. HP dan MP dipulihkan, karena pelarian ini tidak punya titik simpan | `_lamps_open` |
| `01c_lamp_*` | Teka-teki tiga lentera: tengah, kanan, lalu yang dekat pintu masuk. Salah urutan memadamkan semuanya | `_lamp_1` sampai `_lamp_3` |
| `01d_chain_open` | Setelah Induk Lamprey kalah, rantainya dilepas | `_done` |

**2. Pesan Terakhir Sang Arsitek** (lorong menara Aethel-Crown)

| Dialog | Isi | Selesai |
|---|---|---|
| `02a_sealed_throne` | Pintu singgasana: "Yang belum membaca, belum boleh duduk." | `_started` (tidak wajib; pemain boleh langsung ke menara) |
| `02b_first_stone`, `02c_second_stone` | Merrin, arsiteknya, menutup benteng sendiri karena raja minta jendelanya dijadikan tempat meriam. Stonehand mengenali rasanya | `_read_1`, `_read_2` |
| `02d_locksmith` | Zirah Juru Kunci masih menjalankan perintah tiga ratus tahun lalu | `_locksmith_beaten` |
| `02e_last_message` | "Kalau kalian banyak, pakailah semuanya." Pintu singgasana terbuka. Ini menyiapkan pertanyaan Penjaga Mahkota di `ch3_ev13` | `_done`, Key Item `architect_plumb` |

**3. Jamuan Sunyi di Ruang Dewan** (setelah rapat perang, sebelum berangkat ke Northwatch)

| Dialog | Isi | Selesai |
|---|---|---|
| `03a_invitation` | Undangan Konsil yang isinya cuma jam. Cassian ikut sebagai Guest (fase `ch3_silent_banquet` di `story_party.json`) | `_invited` |
| `03b_silent_table` | Sebelas bangsawan diam; Utusan Severin dari Zepharion memegang aturan meja | `_seen` |
| `03c_soup`, `03c_chair`, `03c_bottle` | Tiga petunjuk berurutan: arah sendok, serbet di kursi ketujuh, lalu botol racun yang sama dengan "obat" Raja Zepharion | `_clue_1` sampai `_clue_3` |
| `03d_break_silence` | Bramwell menjatuhkan botolnya, dua penjaga masuk, lalu pertarungan | `_envoy_beaten` |
| `03e_voices` | Para bangsawan menyebut namanya satu per satu dan mencabut maklumat buron | `_done`, Key Item `council_revocation` |

Simpanan lama aman: yang sudah lolos dari Valenport, sudah merebut kastil, atau sudah berangkat ke Northwatch tidak mengulang cerita yang terlewat.

## 4. Rekrutan

Tiga belas rekrutan: empat dari Chapter 2 dan sembilan baru. Yang bukan petarung bertanda `"combatant": false`: dihitung sebagai Gema, tetapi tidak masuk party maupun bar.

| Karakter | Gema | Jenis | Cara bergabung | Ruangan | Keahlian di markas |
|---|---|---|---|---|---|
| Lord Cassian Vance | Langit 8 | Spesialis | Event utama, Valenport | Strategy Room | Komandan Dewan Perang: mengatur War Battle |
| Garrick Stonehand | Bumi 43 | Spesialis | Event utama, Aethel-Crown | Foundry (Bengkel Tempa, di halaman) | Empu senjata: menempa senjata, dan memimpin perluasan kastil |
| Sera | Bumi 44 | Spesialis | Auto-join, malam pertama | Courier Post (Pos Kurir) | Wanita muda 23 tahun, kurir dan kurator peta: kabar sub-story, letak calon Gema |
| Toby | Bumi 45 | Spesialis | Side-quest Gildencross | Boatworks (Bengkel Dermaga dan Rekayasa) | Pengrajin perahu dan mekanik jembatan: jalan pintas dan jalur air |
| Lady Evelyn | Langit 10 | Spesialis, **bisa terlewat** | Side-quest Gildencross dan Valenport | Treasury (Ruang Perbendaharaan) | Bangsawan pembelot dari Gildencross: kas kastil dan jalur dagang |
| Dorian | Langit 11 | Petarung | Auto-join, Solis-Acre | Supply Depot (Gudang Logistik dan Dapur Umum) | Pengawal berkuda: bekal penguat party |
| Archmage Vespera | Langit 9 | Petarung | Side-quest Caelum-Spire | Rune Sanctuary (Sanctuary Rune) | Meneliti dan memperkuat Rune |
| Kaelen | Bumi 46 | Petarung, **bisa terlewat** | Side-quest Solis-Acre dan Ironhollow | Archery Field (Lapangan Panah) | Pemanah bayangan, mantan pengawal Konsil: melatih pemanah |
| Sister Helena | Bumi 47 | Petarung, **bisa terlewat** | Side-quest Gildencross dan Solis-Acre | Chapel (Kapel Pemulihan) | Doa pemulihan sebelum berangkat |
| Bramwell | Bumi 40 | Petarung | Event utama, Ironhollow | Alchemy Lab | Item pertarungan dan Penjinak |
| Elara | Langit 7 | Petarung | Event utama, Caelum-Spire | Mist Observatory | Menyembunyikan kastil |
| Talia | Bumi 41 | Petarung | `ch3_join_talia`, Gildencross | Trading Post | Toko dan taksiran |
| Thalion | Bumi 42 | Petarung | `ch3_join_thalion`, Caelum-Spire | Archery Range | Pasukan pemanah |

Talia dan Thalion hanya datang bila sub-story mereka di Chapter 2 selesai (`ch2_sub_talia_done`, `ch2_sub_thalion_done`). Pasang flag itu sebagai `required_flag` pada NPC-nya.

**Batas waktu yang bisa terlewat** (`missables.json`)

| Karakter | Terbuka sejak | Hilang saat | Alasannya |
|---|---|---|---|
| Lady Evelyn | `ch3_spire_saved` (Gildencross terbuka) | `castle_hq_obtained` (Aethel-Crown direbut) | Orang Corvus memindahkannya dengan kereta |
| Kaelen | `ch3_solis_saved` | `ch3_furnace_boss_won` (Tungku Inti padam, di tengah `ch3_ev08b`) | Keributan di tungku membuatnya pergi |
| Sister Helena | `ch3_spire_saved` | `ch3_council_exposed` (Corvus dikalahkan di balai lelang) | Gerobak terakhir Corvus mengosongkan kapelnya |

Tiap orang itu menyebut batas waktunya sendiri di dialog. Cassian mengingatkan sekali lagi bila mereka belum direkrut: Helena di akhir `ch3_ev10_gildencross_vault`, Evelyn di akhir `ch3_ev12_aethel_crown_gate`.

Setelah terlewat, tempatnya menyimpan jejak yang bisa diperiksa: `inspect_ch3_evelyn_missed` (rumah Evelyn), `inspect_ch3_helena_missed` (kapel), dan `inspect_ch3_kaelen_missed` (jalan masuk Ironhollow).

## 5. Sub-story

| Sub-story | Urutan dialog | Item |
|---|---|---|
| Kursi Ketujuh (Evelyn) | `ch3_sub_evelyn_request`, `_signet`, `_done` | `evelyn_signet`, gudang arsip Valenport. Evelyn ada di rumahnya, `GildencrossEvelynHome.tscn`, dijaga `npc_ch3_evelyn_guard` sampai `ch3_council_exposed` |
| Panah Tanpa Majikan (Kaelen) | Kaelen berjalan masuk dari gerbang Solis-Acre (`kaelen_arrived_from_gate`), `ch3_sub_kaelen_ambush`, pertarungan (`ch3_sub_kaelen_beaten`), `_spared` (`kaelen_talked`), lalu `_coin` di jalan masuk Ironhollow (`kaelen_recruited`), sebelum adegan tungku. Bila sudah direkrut ia mengenali cap palsu di `ch3_ev08`. Thalion tidak menjadi syarat; reaksinya satu baris bersyarat di `ch3_join_thalion`. Simpanan lama yang sudah melewati tungku masih menemukannya di pasar Gildencross | - |
| Kapel Pinggiran (Helena, `GildencrossChapel.tscn`) | `ch3_sub_helena_request`, `_crate`, `_done` | `helena_medicine_crate`, gudang Konsil di Solis-Acre |
| Perahu Bernama Kolonel (Toby) | `ch3_sub_toby_request`, `_satchel`, `_done` | `toby_satchel` (tas perkakas berisi gambar jembatan Konsil), saluran bawah pasar gelap |
| Lensa Langit (Vespera) | `ch3_sub_vespera_request`, `_lens`, `_done` | `vespera_lens`, ruang bawah menara |

### Cerita sampingan Central: surat Harlan

Lima cerita berantai tentang Harlan, kurir yang ikut gerobak pengungsi lalu menghilang. Tidak wajib dan tidak bisa terlewat; tiap cerita menunggu flag `_done` cerita sebelumnya. Semua dialog dan flagnya berawalan `ch3_side_`.

| No | Tempat | Mulai | Langkah | Selesai |
|---|---|---|---|---|
| 1 | Valenport | Bu Nira, sejak `ch3_valenport_escaped` | Rak kurir di gudang arsip (pilih tali biru), `battle_ch3_courier_thugs`, kembali ke Nira | `courier_done` |
| 2 | Solis-Acre | Pak Sava, sejak `ch3_solis_saved` | Gerobak pakan, mendekati kuda Perangko (dari samping), `battle_ch3_horse_reclaim`, kembali ke Sava | `horse_done` |
| 3 | Caelum-Spire | Nenek Oriel, sejak `ch3_spire_saved` | Tiga batu Rune: gerbang, kiri menara, kanan (salah urutan mengulang), `battle_ch3_rune_echo`, kembali ke Oriel | `rune_done` |
| 4 | Gildencross | Bu Odette | Separuh buku dari Varro (jawabannya dua belas, petunjuknya dadu di mejanya) dan separuh dari Lise (`battle_ch3_debt_collectors`), kembali ke Odette | `ledger_done` |
| 5 | `AethelCrownDock.tscn` | Toby, sejak `dock_open` | Batu sumpah, gubuk, lentera, `battle_ch3_dock_wraiths`, perahu Harlan datang | `dock_done` |
| - | Valenport | Bu Nira | Keluarga berkumpul | `reunion_done` |

- Buku utang di cerita 4 memperkenalkan Helena dan Evelyn kalau mereka belum direkrut dan belum terkunci, tetapi permintaan keduanya tetap bisa dimulai tanpa cerita ini, supaya pemain tidak kehilangan mereka.
- `dock_open` dinyalakan akhir cerita 4 bila Toby sudah direkrut, atau akhir `ch3_sub_toby_done` bila belum. Jalan ke dermaga di sisi kiri `AethelCrownGate.tscn` tertutup kayu sampai `castle_hq_obtained`.
- Selama cerita 5 Toby tidak berdiri di kastil (`away` pada fasilitasnya di `castle.json`).
- Setelah Toby direkrut dan kastil direbut, dermaga ini juga tempat naik perahu ke Valenport dan Misstown (dialog `hq_river_*`, flag `hq_river_open`). Selama cerita 5 berjalan perahunya belum bisa dipakai.
- Harlan sengaja tidak tahu nasib pengungsi di Timur; itu baru dibuka Ren di `ch3_ev18`.
- Auto Battle dengan lima anggota Lv 14-17 menang 8 dari 8 di kelima pertarungannya.

Benda-benda itu diletakkan sebagai `Inspectable.tscn` dengan `dialogue_id` dialog penemuannya.

### Jalur kanal Valenport dan dungeon Aethel-Crown

**Kanal (9 area).** Jalan utama ditandai lentera menyala; pintu buntu redup.

| Area | Nama | Terhubung ke | Catatan |
|---|---|---|---|
| 1 | Percabangan Hulu | Saluran air, 2, 3 | `ch3_ev05g2_below_the_wall` |
| 2 | Gudang Garam Tua | 1 | Buntu, peti |
| 3 | Kanal Bertiang | 1, 4, 6 | - |
| 4 | Lorong Jeruji Karat | 3, 5 | Menuju jalan buntu |
| 5 | Kamar Penjaga Lama | 4 | Buntu, peti |
| 6 | Ruang Roda Air | 3, 7 | Satu kali istirahat gratis (`ch3_canal_rested`) |
| 7 | Kanal Bawah Pasar | 6, 8, 9 | - |
| 8 | Kolam Endapan | 7 | Buntu, peti |
| 9 | Muara Kanal | 7, Central | `ch3_ev05h_out_of_valenport` |

**Dungeon (7 layar).** Menara, Tangga Merrin, Lantai Lonceng, Perpustakaan Mahkota, Jembatan Dalam, Barak Zirah, Taman Kaca, Serambi Singgasana, lalu singgasana. Peti ada di layar 2, 3, dan 5. Dungeon hanya bisa dimasuki sebelum `castle_hq_obtained`.

## 6. Kastil Aethel-Crown

Datanya di `castle.json`. Yang dihitung adalah `GameState.recruited_echoes` (termasuk Raiden, tanpa Guest).

| Level | Rekrutan aktif | Yang terbuka | Adegan |
|---|---|---|---|
| 1 | 1-10 | Aula Utama di lantai dua dengan meja peta taktis, penginapan dan toko barang di halaman, dermaga | `ch3_ev13b_castle_claimed` |
| 2 | 11-25 | Ruangan lantai dua, ruang Cassian, sayap kiri, toko Rune, toko perlengkapan, bengkel, dan tiga gedung latihan di halaman | `hq_castle_level_2` |
| 3 | 26-50 | Lantai tiga, ruang bawah tanah, sayap kanan | `hq_castle_level_3` |
| 4 | 51-80 | Lantai empat, area tambahan di lantai 1-3 | `hq_castle_level_4` |
| 5 | 81-99 | Area tambahan di lantai 1-4 | `hq_castle_level_5` |

Saat kastil direbut pemain sudah punya 14 sampai 21 Gema, jadi syarat Level 2 sudah terpenuhi. Supaya Level 1 tetap terasa, kastil **selalu mulai di Level 1** dan naik paling banyak satu level tiap pemain bermalam (`CastleProgress.gd`). Level 2 karena itu terbuka setelah malam pertama. Chapter 3 berakhir dengan 15 sampai 22 Gema, masih di Level 2, jadi semua ruangan rekrutan Chapter 3 ada di Level 1 dan 2. Toby dan Vesper ada di dermaga luar sejak Level 1; dermaga bawah tanah baru terbuka di Level 3 dan tidak punya penghuni.

**Aula dan Balairung.** Aula Utama (aula tengah `CastleFloor2.tscn`, di ujung tangga Lantai 1) hanya jalan lewat dan tempat warga markas berdiri; tidak ada pemicu cerita di sana. Semua adegan markas (`ch3_ev14`, `ch3_ev15`, `ch3_extra_03a`, `ch3_ev15b`, `ch3_ev18`, `ch3_ev19`, dan kenaikan level) diputar di Balairung (`CastleEventHall.tscn`), lewat pintu besar di tengah dinding belakang Aula. Bila salah satunya menunggu, Aula memberi tahu pemain (`CastleEventHint.gd`, `event_hall` di `castle.json`). Aula di Lantai 1 kosong dan tidak dipakai untuk apa pun.

### Ruangan dan roster

Aturannya di `CastleRules.gd`, datanya di `castle.json`.

**Istilah.** "Petarung" adalah rekrutan yang bisa masuk party (`GameState.is_combatant()`). "Spesialis markas" adalah rekrutan dengan `"combatant": false`. "Petugas" adalah NPC biasa tanpa nomor Gema.

**Aturan roster**

1. Petarung tidak boleh menjadi penjual, penjaga penginapan, atau pandai besi. Posisi itu hanya untuk spesialis markas atau petugas, supaya toko tidak pernah tutup karena penjaganya sedang di party.
2. Yang terlihat di markas hanya rekrutan yang tidak ikut rombongan. Party aktif, anggota cadangan, dan Guest tidak terlihat. Yang menunggu di bar dan spesialis markas terlihat.
3. Tokoh kunci di slot Guest (mis. Cassian selama jamuan dan penyerangan Northwatch) juga tidak terlihat, lalu kembali ke posnya setelah fasenya selesai.
4. Satu karakter hanya tampil di satu tempat. Bila cerita menaruhnya di peta lain (`away`) atau ia sedang menjadi pemeran dialog, posnya kosong.
5. Petarung dengan ruang khusus berdiri di ruangannya. Yang tidak punya ruang khusus muncul acak di koridor atau taman.

**Ruangan interior**

| Ruangan | Letak, level | Penghuni | Kegunaan |
|---|---|---|---|
| Aula Utama | Lantai dua, 1 | Tetua Desa, Pak Sardi, Sersan Brann, Maren | Jalan lewat dan tempat berdiri |
| Balairung dan meja peta | Lantai dua, 1 | Ren | Rapat dan semua adegan cerita markas |
| Ruang Kerja Cassian | Lantai dua, 2 | Cassian | Undangan Konsil, berangkat ke Northwatch, dan bertanya soal rencana |
| Gedung Latihan Ramuan | Halaman, 2 | Bramwell | Latihan memakai ramuan; tidak menjual |
| Kantor Dagang | Sayap kiri, 2 | Talia | Menaksir barang dan mengatur pasokan; tidak menjual |
| Gudang dan Dapur | Sayap kiri, 2 | Dorian | Bekal pasukan; tidak menjual |
| Kandang Kuda | Sayap kiri, 2 | Garrick dari Vaelen | Kuda dan pasukan berkuda |
| Bengkel Perahu | Dermaga, 1 | Toby | Perahu dan jembatan |
| Gedung Latihan Tanding | Halaman, 2 | Kael | Latihan tanding |
| Balai Pengobatan | Sayap kiri, 2 | Mira | Merawat yang terluka; tidak menjual obat |
| Ruang Rune | Lantai dua, 2 | Yumi | Saran memakai Rune; tidak menjual |
| Sanctuary Rune | Lantai dua, 2 | Vespera | Penelitian Rune |
| Kamar Peta | Lantai dua, 2 | Lyra | Peta wilayah |
| Ruang Perbendaharaan | Lantai dua, 2 | Evelyn | Kas kastil |
| Kapel Pemulihan | Lantai dua, 2 | Helena | Doa pemulihan |
| Pos Kurir | Lantai dua, 2 | Sera | Kabar dan surat |
| Gedung Latihan Panah | Halaman, 2 | Kaelen, Thalion | Melatih pemanah |
| Pos Pengintai | Lantai dua, 2 | Soren | Pengintaian |
| Balkon Kabut | Lantai dua, 2 | Elara | Kabut pelindung |
| Dermaga Tua | Dermaga, 1 | Vesper | Perjalanan lewat air |

Bramwell selalu ikut party sebagai tokoh kunci dari `castle_hq_obtained` sampai `ch3_completed` (`story_party.json`), jadi ia baru terlihat di Gedung Latihan Ramuan setelah itu, bila dititipkan ke bar.

**Tanpa ruang khusus:** Darian dan Garrick pengawal Brindle (`char_08`), karena bengkel tertutup untuk petarung, serta rekrutan baru yang `castle_facility`-nya kosong dan rekrutan yang ruangannya belum terbuka (mis. Kael sebelum Level 2).

**Penempatan acak**

| Tempat | Titik | Terbuka |
|---|---|---|
| Aula Utama (lantai dua) | 4 | Level 1 |
| Taman halaman | 8 | Level 1 |
| Koridor sayap kiri | 3 | Level 2 |
| Koridor lantai dua | 3 | Level 2 |

- Diundi sekali tiap pemain bermalam dan disimpan di save, jadi tidak berubah saat keluar masuk ruangan.
- Satu titik untuk satu orang. Spesialis didahulukan; bila titiknya habis, petarung sisanya tidak ditampilkan tetapi tetap ada di bar.
- Lantai tiga ke atas belum punya titik karena baru terbuka setelah Chapter 3.
- Titik berjarak minimal 1,5 unit dari pintu, tangga, dan NPC lain, dan tidak berada di jalur adegan cerita.

**Bangunan halaman**

Halamannya di depan gerbang kastil (`AethelCrownGate.tscn`). Penginapan dan toko barang berdiri sejak Level 1, sisanya sejak Level 2; sebelum itu yang tampak pondasinya.

| Bangunan | Penjaga | Jenis | Isi |
|---|---|---|---|
| Toko Rune | Ovelle (`npc_ch3_hq_rune_seller`) | Petugas baru | `rune_shop` `aethel_crown` |
| Toko Item | Pak Wessel (`npc_ch3_hq_item_seller`) | Petugas baru | `item_shop` `aethel_crown` |
| Toko Equipment | Marta (`npc_ch3_hq_gear_seller`) | Petugas baru | `armor_shop` `aethel_crown` |
| Penginapan dan bar | Penjaga Bar (`npc_hq_bartender`) | Petugas lama | Tidur gratis, simpan, ganti anggota party (sejak Marlow direkrut hanya ganti anggota party) |
| Gedung Latihan Ramuan | - | - | Bramwell |
| Gedung Latihan Tanding | - | - | Kael |
| Gedung Latihan Panah | - | - | Kaelen, Thalion |
| Bengkel tempa | Stonehand | Spesialis markas | Tempa senjata, biaya Potch saja |

Bengkel Darian di Brindle (Chapter 1) tidak berubah.

## 7. Pertarungan

**HP dan DEF bos.** HP dan DEF tidak ikut naik menurut level pemain; angkanya tetap dan disusun bertingkat menurut urutan cerita. DEF naik 2 tiap tingkat, sedangkan HP memperhitungkan teman yang mendampinginya.

| Tingkat | Bos | ID | Lv | HP | DEF | Pendamping | Senjata party yang diandaikan |
|---|---|---|---|---|---|---|---|
| 1 | Induk Lamprey (mini) | `boss_ch3_lantern_brood` | 15 | 1900 | 28 | Satu Sluice Lamprey | Lv 3 |
| 2 | Kaelen (duel, mini) | `enemy_ch3_kaelen_duel` | 16 | 2300 | 32 | - | Lv 4 |
| 3 | Zirah Juru Kunci (mini) | `boss_ch3_crown_locksmith` | 17 | 2600 | 34 | - | Lv 5 |
| 4 | Mandor Tungku | `boss_ch3_furnace_overseer` | 16 | 2600 | 36 | Dua penjaga berat | Lv 4 |
| 4 | Utusan Severin (mini) | `boss_ch3_silent_envoy` | 18 | 2700 | 36 | Dua prajurit garda depan | Lv 5 |
| 5 | Malakor | `boss_ch3_malakor` | 17 | 2800 | 38 | Prajurit dan pemanah | Lv 5 |
| 6 | Penjaga Mahkota | `boss_ch3_crown_sentinel` | 18 | 3200 | 40 | - | Lv 5 |
| 7 | Panglima Gerbang Northwatch | `boss_ch3_northwatch_warden` | 19 | 3400 | 42 | Dua prajurit garda depan | Lv 5 |

Mini-boss sengaja lebih ringan daripada bos utama di level yang sama. Tempa senjata memberi +4 ATK tiap level; DEF 2 poin hanya memotong sekitar 1,7 damage, jadi menempa selalu terasa. Menempa enam senjata sampai Lv 5 butuh 10.500 Potch.

Diuji dengan simulasi: party enam orang setingkat bos, senjata menurut tabel di atas, perlengkapan toko Chapter 1, tiga Mega Medicine, delapan kali tiap mode. "Pemain aktif" memakai sihir serangan dan menyembuhkan di bawah separuh HP.

| Encounter | Pemain aktif | Auto Battle |
|---|---|---|
| `battle_ch3_lantern_brood` | 8/8, 4-5 ronde | 8/8, 21-23 ronde |
| `battle_ch3_kaelen_duel` | 8/8, 5-6 ronde | 8/8, 22-25 ronde |
| `battle_ch3_ironhollow_overseer` | 8/8, 7 ronde | 1/8 |
| `battle_ch3_spire_malakor` | 8/8, 8-9 ronde | 4/8 |
| `battle_ch3_crown_locksmith` | 8/8, 6 ronde | 8/8, 21-22 ronde |
| `battle_ch3_crown_sentinel` | 8/8, 8 ronde | 8/8, 32-33 ronde |
| `battle_ch3_silent_banquet` | 8/8, 6-8 ronde | 4/8 |
| `battle_ch3_northwatch_warden` | 8/8, 9-11 ronde | 1/8 |

Dengan senjata dua level lebih rendah dari tabel, pemain aktif tetap menang 5 dari 5 di setiap bos (Induk Lamprey diuji dengan HP 1700). Setelah mengubah angka ini, ulangi simulasinya; HP dan `spell_power_factor` diubah bersama.

Pertarungan cerita tanpa bos tidak berubah: `battle_ch3_frostgate_pursuers` (Lv 14), `battle_ch3_solis_granary` (15), dan `battle_ch3_gildencross_guards` (17) menang 12/12 di kedua mode pada pengujian sebelumnya.

Lima pertarungan cerita sampingan (`battle_ch3_courier_thugs` Lv 15, `_horse_reclaim` 15, `_rune_echo` 16, `_debt_collectors` 16, `_dock_wraiths` 18) diuji dengan Auto Battle, lima anggota Lv 14-17 dan senjata Lv 3: 8/8 di semuanya, 7-12 ronde.

Pertarungan acak Pegunungan Northwatch diuji dengan Auto Battle, lima anggota, senjata Lv 5, perlengkapan toko Chapter 1: `random_ch3_northwatch_pass` (Lv 18) dan `random_ch3_northwatch_summit` (Lv 19) menang 6/6. Tiga Crownless Armor sekaligus yang paling berat.

**Monster liar** (`mon_ch3_*`, hanya di Central). Pertarungan acak Chapter 3 tidak lagi memakai monster Chapter 1 dan 2.

| Monster | Lv | Tempat | Kekhasan |
|---|---|---|---|
| Vellum Moth | 15 | Saluran air, dataran, reruntuhan | Menghabiskan MP Rune |
| Sluice Lamprey | 15 | Saluran air Valenport | Menyedot HP |
| Hollow Scarecrow | 15 | Dataran, dataran tinggi | Membalas serangan jarak dekat |
| Gilded Locust | 15 | Dataran, jalan utara | Mencuri Potch, kabur di giliran kelima |
| Slag Snail | 16 | Dataran tinggi | Masuk cangkang; lawan dengan sihir |
| Prism Jelly | 16 | Dataran tinggi | Menyerap sihir; lawan dengan senjata |
| Rime Weaver | 17 | Jalan utara | Menjerat satu giliran |
| Lantern Wraith | 17 | Jalan utara, reruntuhan | Menyembuhkan teman |
| Crownless Armor | 17 | Reruntuhan Aethel-Crown | Bangkit sekali |

Diuji dengan Auto Battle, lima anggota setingkat, perlengkapan toko Chapter 1, dan senjata Lv 3 atau 5, sepuluh kali tiap susunan: selalu menang dalam 5-15 ronde dengan sisa HP 65-88%. Senjata Lv 1 belum diuji lagi setelah angkanya diturunkan. `battle_ch3_waterway` memberi Mega Medicine tambahan bila selesai dalam 7 ronde.

**War Battle `war_ch3_northwatch`:** bertahan 8 giliran di depan rumah derek (petak `G`), yang hanya bisa dimasuki dari tiga petak di depannya. Giliran 3 pengintai datang dari kiri, giliran 5 Soul Cannon dilumpuhkan Bramwell, giliran 8 serangan terakhir. Pemain simulasi yang tidak selalu menjaga ketiga petak itu menang 18 dari 20, dan 20 dari 20 bila Dorian dan Kaelen ikut.

## 8. Katalog toko Chapter 3

Toko item hanya menjual item, toko perlengkapan hanya perlengkapan, dan toko Rune hanya Rune. Di Valenport (Rak Seragam Balai Kota, Pak Otmar), Solis-Acre (Gantungan Baju Ladang, Jory), dan Gildencross (Lemari Barang Lelang, Tuan Perrin) perlengkapannya dijual di dalam bengkel tempa, bersama beberapa perlengkapan lama.

Semua barang lama tetap dijual di tempatnya, dan markas menjual seluruh perlengkapan dan Rune lama. Barang baru hanya ada di Central dan markas, jadi tidak pernah muncul di toko Chapter 1 dan 2.

| Tempat | Keahlian | Barang baru | Efek | Harga |
|---|---|---|---|---|
| Valenport (Apotek Balai Kota) | Obat resmi dan arsip | Salep Balai Sidang (`court_salve`) | 300 HP satu anggota | 850 |
|  |  | Teh Juru Arsip (`archivist_tea`) | 1 charge tiap level sihir, seluruh party, hanya di luar pertarungan | 1500 |
| Valenport (bengkel tempa) | Perlengkapan | Jubah Panitera (`scribe_robe`) | Badan: DEF +11, MDF +6, MGC +3 | 2600 |
| Solis-Acre (Toko Lumbung) | Makanan dan perlengkapan ladang yang ringan | Madu Ladang Solis (`farm_honey`) | 120 HP satu anggota | 300 |
|  |  | Roti Panen (`harvest_bread`) | 100 HP seluruh party | 700 |
| Solis-Acre (bengkel tempa) | Perlengkapan | Caping Penjaga Ladang (`straw_field_hat`) | Kepala: DEF +12, SPD +1 | 1300 |
|  |  | Sepatu Ladang (`field_boots`) | Kaki: DEF +8, SPD +4 | 1400 |
| Ironhollow (Gudang Baja) | Baja: DEF tertinggi di luar markas | Helm Baja Ironhollow (`ironhollow_helm`) | Kepala: DEF +13, MDF +3 | 2000 |
|  |  | Rompi Sisik Baja (`steel_scale_vest`) | Badan: DEF +14 | 2400 |
|  |  | Zirah Tungku (`furnace_plate`) | Badan: DEF +21, MDF +4 (zirah berat) | 3800 |
|  |  | Pelindung Kaki Baja (`steel_greaves`) | Kaki: DEF +11, SPD +2 | 2200 |
|  |  | Perisai Pintu Tungku (`furnace_door_shield`) | Perisai: DEF +11, MDF +2, tangkis 13% | 2600 |
| Caelum-Spire (Etalase Rune Menara) | Rune | Lumen Prism Rune (`rune_lumen_prism`) | Elemen Cahaya: Prism Ray, Halo Ward, Refraction, Spire Dawn | 6500 |
|  |  | Rime Mirror Rune (`rune_rime_mirror`) | Elemen Air: Ice Shard, Frost Veil, Mirror Thaw, Glacier Fall | 6000 |
| Gildencross (Kios Tanpa Papan Nama) | Barang mewah: MGC, SPD, LCK | Tonik Tanpa Label (`unlabeled_tonic`) | 3 charge tiap level sihir, satu anggota, hanya di luar pertarungan | 1100 |
| Gildencross (bengkel tempa) | Perlengkapan | Mahkota Tipis Lelang (`auction_circlet`) | Kepala: DEF +9, MGC +4, LCK +4 | 3600 |
|  |  | Mantel Tanpa Nama (`nameless_coat`) | Badan: DEF +13, SPD +3, LCK +5 | 4200 |
|  |  | Sepatu Sutra Kanal (`canal_slippers`) | Kaki: DEF +7, SPD +6 | 3200 |
| Markas, Talia | Dapur umum | Sup Dapur Markas (`crown_soup`) | 200 HP seluruh party | 1500 |
|  |  | Aethelgard Elixir (`aethelgard_elixir`) | 250 HP seluruh party | 2400 |
| Markas, Dorian (Rak Perlengkapan) | Peninggalan Aethel-Crown | Zirah Penjaga Mahkota (`crown_guard_plate`) | Badan: DEF +23, MDF +8 (zirah berat) | 5600 |
|  |  | Jubah Gema (`echo_mantle`) | Badan: DEF +13, MDF +9, MGC +4 | 4800 |
|  |  | Perisai Lambang Mahkota (`crown_crest_shield`) | Perisai: DEF +12, MDF +4, tangkis 15% | 3800 |
| Markas, Yumi (Ruang Rune) | Rune perapian | Hearth Vow Rune (`rune_hearth_vow`) | Elemen Api: Ember Comfort, Warm Hall, Cinder Guard, Crown Bonfire | 5800 |

**Batas kekuatannya.** Set Ironhollow memberi sekitar +9 DEF di atas set terbaik Chapter 2, dan set markas sekitar +13. Jangan jauh di atas itu: pukulan monster Lv 15-18 ke ksatria berperlengkapan lama hanya sekitar 17, jadi tambahan DEF besar membuatnya kebal. HP maksimum party di Lv 17 sekitar 170-275, jadi item pemulih di atas 300 HP tidak ada gunanya.

Rak Perlengkapan Dorian dan toko Talia tutup selama pemiliknya ikut party aktif, sama seperti fasilitas lain.

## 9. Pemicu dan urutan kemunculan

**Aturan pemicu**

1. Tepi area pemicu minimal 1,5 unit dari semua titik di `spawns` dan `player_spawn` peta itu. Pengecualiannya adegan yang memang langsung bersambung saat peta dimuat: `ch2_ev18`, `ch3_ev01`, `ch3_ev14`, dan `ch3_ev18`.
2. Tiap dialog punya `blocked_by_flag` yang dinyalakan dialog itu sendiri, atau dinyalakan kemenangan pertarungannya. Tokoh yang kalah harus hilang lewat `victory_flag` encounter, bukan lewat aksi dialog sesudahnya, supaya ia tidak terlihat lagi saat peta dimuat.
3. Tokoh yang menurut ceritanya sudah berada di tempat dipasang sebagai `NPC.tscn` sejak peta dimuat. `DialogueActor` hanya untuk yang datang di tengah adegan, dan wajib punya `enter_offset` dari pintu, gerbang, atau luar layar.
4. Pemeran yang sesudah adegan menjadi NPC harus berdiri di titik yang sama dengan NPC-nya. Yang tidak tinggal pergi lewat `leaves_after_dialogue`.

**Urutan kemunculan di adegan utama**

| Dialog | Pemicu | Sudah di tempat | Masuk kemudian (dari mana) | Penutup |
|---|---|---|---|---|
| `ch3_ev02_frostgate_ultimatum` | Melewati sumur Frostgate ke arah timur | Warga | Utusan Konsil dan perwira (gerbang timur), lalu Halden (gerbang barat) | `ch3_decree_seen` |
| `ch3_ev02b_frostgate_pursuit` | Jalan setelah gerbang barat | - | Perwira pemburu (turun dari tebing) | `ch3_frostgate_escaped` |
| `ch3_ev03_valenport_arrival` | Jalan utama setelah gerbang | Petugas Konsil, warga | - | `ch3_valenport_arrived` |
| `ch3_ev04_council_hearing` | Tengah balai | Corvus, dua belas bangsawan | Cassian (pintu kanan), lalu ia keluar lewat pintu yang sama | `ch3_valenport_rejected` |
| `ch3_ev05_cassian_archive` | Depan meja arsip | Cassian | - | `ch3_cassian_joined` |
| `ch3_ev05c_behind_shelf` | Beberapa langkah dari rak | - | - | `ch3_passage_entered` |
| `ch3_extra_01b_canal_keeper` | Tengah kanal | Pak Linus, di ujung kanal | - | `ch3_extra_01_lamps_open` |
| `ch3_ev06_smoke_over_central` | Menjauh dari Valenport ke arah mana pun | - | - | `ch3_central_attacked` |
| `ch3_ev07_solis_acre_raid` | Masuk dari gerbang utara, Raiden berlari ke lumbung | Dorian, Sera, perwira, tentara | - | `ch3_solis_battle_won` |
| `ch3_sub_kaelen_ambush` | Sekeliling gerbang utara Solis-Acre, dari arah mana pun | - | Kaelen (gerbang utara), sebelum dialognya mulai | `ch3_sub_kaelen_beaten` |
| `ch3_ev08_ironhollow_furnace` | Halaman tungku | Stonehand | Bramwell (jalan timur), lalu mandor (balik tungku) | `ch3_furnace_boss_won` |
| `ch3_ev08b_ironhollow_silent` | Setelah menang | Stonehand, Bramwell | - | `ch3_furnace_boss_won` (Tungku Inti padam), lalu `ch3_ironhollow_saved` |
| `ch3_ev09_caelum_spire_siege` | Jalan kaki menara | Elara, di dalam kabutnya | Malakor (jalan timur) | `ch3_spire_boss_won` |
| `ch3_ev09b_caelum_spire_saved` | Setelah menang | Elara | Vespera (pintu menara), lalu ia tinggal sebagai NPC | `ch3_spire_saved` |
| `ch3_ev10_gildencross_vault` | Depan lemari 14 | Pegawai Bank | - | `ch3_vault_opened` |
| `ch3_ev10b_council_exposed` | Tengah balai lelang; Raiden melangkah ke tengah karpet | Enam penawar, Corvus di dekat panggung | Cassian maju dari rombongan ke ujung karpet sebelum membaca, lalu enam penjaga (pintu selatan) mengepung setelah dipanggil Corvus | `ch3_auction_won` |
| `ch3_ev12_aethel_crown_gate` | Jalan depan gerbang | Stonehand | - | `ch3_stonehand_joined` |
| `ch3_extra_02d_locksmith` | Ujung lorong menara, setelah dua batu dibaca | Zirah Juru Kunci, terlihat sejak masuk | - | `ch3_extra_02_locksmith_beaten` |
| `ch3_ev13_crown_sentinel`, `ch3_ev13b` | Depan singgasana | Penjaga Mahkota | - | `ch3_crown_sentinel_won`, `castle_hq_obtained` |
| `ch3_ev14_first_night` | Langsung (Balairung) | Cassian | Tetua Desa, lalu Sera (pintu Balairung). Tetua lalu berdiri di Aula Utama, Sera keluar lagi | `ch3_hq_first_night` |
| `ch3_ev15_war_council` | Depan meja peta | Cassian | - | `ch3_war_council_done` |
| `ch3_extra_03b_silent_table` | Tengah ruang dewan | Severin, sebelas bangsawan | - | `ch3_extra_03_seen` |
| `ch3_extra_03d_break_silence` | Berbicara dengan Severin setelah tiga petunjuk | Severin, sebelas bangsawan | Dua penjaga (pintu selatan) | `ch3_extra_03_envoy_beaten` |
| `ch3_ev16_northwatch_assault` | Jalan masuk halaman | Corvus di ujung halaman | Halden (belakang rombongan) | `ch3_northwatch_war_won` |
| `ch3_ev16b_gate_warden` | Setelah War Battle, di tengah halaman | Panglima Gerbang, Corvus di dekat tuas | - | `ch3_northwatch_boss_won` |
| `ch3_ev17_gate_opens` | Setelah menang | Corvus | Pak Sardi (gerbang utara) | `ch3_northwatch_opened` |
| `ch3_ev18_eastern_call` | Langsung saat masuk Balairung | Tetua Desa, Pak Sardi | Ren (pintu aula), lalu ia tinggal | `ch3_eastern_call_heard` |
| `ch3_side_horse_calm` | Memeriksa kuda di tepi ladang Solis-Acre | Perangko | Perwira Zepharion (dari kanan) | `ch3_side_horse_saved` |
| `ch3_side_dock_oath` | Setelah menang di ujung dermaga | Toby | Perahu Harlan (dari tengah danau), lalu Harlan naik ke dermaga | `ch3_side_dock_done` |

## 10. Yang belum dibuat

1. Gambar belakang `npc_ch3_solis_grocer`.
2. Gambar khusus para bangsawan sidang, yang sekarang meminjam sheet NPC lain.
3. Fungsi ruangan kastil selain toko, pandai besi, tempat istirahat, bar, dan meja peta. Penghuni lainnya baru bisa diajak bicara.
4. Rekrutan untuk Level 3 ke atas. Chapter 3 berakhir dengan paling banyak 22 Gema, jadi lantai tiga, lantai empat, ruang bawah tanah, dan sayap kanan baru dipakai mulai chapter berikutnya.
5. Desa Perbatasan Utara yang sebenarnya. Di World Map lama, `north_border` masuk ke Pos Perbatasan Utara (`NorthwatchPass8`).
6. Wilayah di balik Gerbang Salju Utara (`NorthwatchPass10`), untuk Chapter 6.
7. Chapter 4. Penghubungnya sudah ada (lihat **Awal Chapter 4** di CLAUDE.md), jadi `continue` milik Chapter 3 di `chapters.json` tidak dibutuhkan lagi.
8. Gambar khusus ketiga petugas toko markas, yang sekarang meminjam sheet penjual kota lain.
9. Gambar khusus cerita tambahan. Pak Linus, Severin, Induk Lamprey, dan Zirah Juru Kunci sekarang meminjam sheet yang sudah ada, dan Pak Linus serta Severin belum punya potret.

## Kesulitan bos dan War Battle (berlaku sekarang)

Tabel ini menggantikan angka HP, serangan, dan hasil simulasi yang ditulis lebih awal di dokumen ini.

- Semua bos bertindak dua kali tiap ronde (`boss.turns_per_round`). Beberapa di antaranya lebih sering memakai serangan area atau punya `critical_bonus`.
- Uji bos: enam orang setingkat, perlengkapan setara toko satu kota sebelumnya, tiga Mega Medicine, tanpa Resonansi. "Pemain aktif" memakai sihir serangan dan menyembuhkan di bawah separuh HP. "Tidak selesai" berarti belum ada pertarungan yang tuntas dalam batas waktu uji.
- Uji War Battle: "bermain hati-hati" menghitung ancaman tiap petak, bertahan, dan mengepung; "asal maju" menyerang musuh terdekat.

| Pertarungan | Bos | HP | Serangan senjata | Lv / senjata | Pemain aktif | Auto Battle |
|---|---|---|---|---|---|---|
| `boss_malakor_cavern` | Inkuisitor Malakor | 1100 | 47 | 7 / 2 | 10/10, 17-19 ronde | 3/9 |
| `boss_brindle_captain` | Kapten Garrison Zepharion | 1550 | 100 | 10 / 3 | 7/10, 11-19 ronde | 0/10 |
| `enc_ch2_aethelgard_boss` | Aether-Core Construct | 2700 | 60 | 12 / 3 | 7/10, 11-21 ronde | 0/10 |
| `battle_ch2_misstown_gate` | Komandan Penyergap Zepharion | 2400 | 91 | 13 / 3 | 8/10, 8-11 ronde | 0/10 |
| `battle_ch2_sylvanveil_rearguard` | Pyre-Warden Zepharion | 1900 | 55 | 14 / 3 | 6/10, 6-10 ronde | 0/10 |
| `battle_ch3_lantern_brood` | Induk Lamprey | 2400 | 124 | 15 / 3 | 8/10, 7-13 ronde | 0/10 |
| `battle_ch3_kaelen_duel` | Kaelen | 2900 | 74 | 16 / 4 | 9/10, 7-16 ronde | 0/10 |
| `battle_ch3_ironhollow_overseer` | Mandor Tungku Zepharion | 2850 | 112 | 16 / 4 | 9/10, 8-12 ronde | 0/10 |
| `battle_ch3_spire_malakor` | Inkuisitor Malakor | 2800 | 72 | 17 / 5 | 8/10, 8-19 ronde | 0/10 |
| `battle_ch3_crown_locksmith` | Zirah Juru Kunci | 3250 | 133 | 17 / 5 | 8/10, 7-14 ronde | 0/10 |
| `battle_ch3_silent_banquet` | Utusan Severin | 3250 | 121 | 18 / 5 | 9/10, 9-14 ronde | 0/10 |
| `battle_ch3_crown_sentinel` | Penjaga Mahkota | 3200 | 110 | 18 / 5 | 8/10, 7-10 ronde | 0/10 |
| `battle_ch3_northwatch_warden` | Panglima Gerbang Northwatch | 3900 | 132 | 19 / 5 | 9/10, 11-19 ronde | 0/10 |

| Pertempuran | Tambahan kekuatan musuh | Bermain hati-hati | Asal maju |
|---|---|---|---|
| `war_ch2_sylvanveil` | Serang +0, pasukan x0.95 | 2/2 | 4/6 |
| `war_ch3_northwatch` | Serang +2, pasukan x1.2 | 3/3 | 0/8 |
