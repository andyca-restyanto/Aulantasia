# Chapter 4: Fajar di Timur Aulantasia

Dokumen desain naskah dan struktur. Status: **rancangan**. Yang sudah masuk data hanya karakter, Resonansi, sub-story yang bisa terlewat, dan dialog rekrutmen (lihat bagian 9). Scene, flag cerita utama, monster, bos, dan War Battle di sini masih rencana.

Chapter 1-3 tidak diubah. Chapter 4 dimulai sesudah `ch3_completed` (akhir `ch3_ev19_preparations`) dan memakai flag berawalan `ch4_`. Scene-nya nanti di `scenes/world/chapter4/`, dan `map_id`-nya berawalan `eastern_` supaya `ExplorationDirector` otomatis memberi preset `eastern_city`.

## 1. Inti cerita

Ren lari sebelas hari dari Timur dan membawa kabar: pengungsi yang didaftar Konsil Central ditampung di bekas tambang, dan Vane sudah mencoba Soul Cannon yang besar di sana. Raiden berangkat untuk "menjemput mereka satu-satu, pakai nama".

Timur tidak dikuasai Zepharion secara terang-terangan. Enam kotanya diperintah **Dewan Enam Kota** dari Dawnspire Bastion, dipimpin Margravine Isadora. Sejak tiga bulan lalu sang Margravine "sakit", dan **Regent Malvern Thorne** memerintah atas namanya. Thorne menjual Timur kepada Vane sedikit demi sedikit lewat perjanjian dagang.

Intrik politiknya berjalan dalam lima tahap. Tiap tahap membuka satu lapisan kebohongan Regent:

| Tahap | Kota | Kebohongan yang dibuka |
|---|---|---|
| 1 | Eastwatch Ford, Oakhaven Hollow | Tarif arungan dan "pemeriksaan wabah" adalah cara menyaring pengungsi ke tambang |
| 2 | Brineport | Serikat Garam memalsukan manifest; kapal Zepharion membawa ramuan Bulan Darah |
| 3 | Howlfen | Serangan "manusia serigala" ke kapal Brineport dibuat-buat; ramuan Bulan Darah membuat Lycanthrope mengamuk |
| 4 | Burrowdeep, Tambang Kelabu | Kobold dipaksa menggali; penampungan adalah gudang bahan bakar Soul Cannon |
| 5 | Sunscar Terrace, Dawnspire Bastion | Lensa Sunscar dipakai untuk meriam; Margravine diracun dan Regent memalsukan capnya |

**Sikap terhadap Zepharion.** Vane tidak muncul langsung sampai tahap 4. Orang-orangnya di Timur adalah pedagang, "petugas kesehatan", dan pengawal kapal. Kemenangan Chapter 4 adalah membebaskan pengungsi dan membalik Dewan Enam Kota, bukan mengalahkan Vane. Soul Cannon besar dirusak, tetapi Vane lolos ke Selatan dan menjadi umpan Chapter 5.

**Gaya dialog.** Tetap santai ("aku/kamu", "nggak"). Pejabat Regent dan Serikat Garam memakai "kau/tidak". Kobold bicara cepat, kalimat pendek, suka menghitung. Lycanthrope pendek dan lugas, jarang bercanda. Dalam dialog, "Oakhaven Hollow" disebut "Hollow" oleh warganya. Tokoh dari Utara membedakannya dari Oakhaven (Chapter 1), sehingga pemain tidak bingung (lihat `ch4_sub_wren_done`).

## 2. Geografi Timur

Wilayah Timur hanya bisa dicapai lewat Sungai Timur, yang berujung di Eastwatch Ford. Rantai Zepharion dipasang di arungan itu: kapal dagang (termasuk perahu konvoi Odo) boleh sampai Eastwatch dengan membayar tarif, tetapi tidak bisa lebih jauh. Rantainya dibuka di akhir tahap 1 (`ch4_river_east_open`), dan sejak itu perahu bebas dari markas bisa melewati Eastwatch.

Peta wilayahnya `EasternMap.tscn`, World Map ketiga dengan `WorldMapController.gd`. Datanya di `eastern_map` pada `maps.json`, dan posisinya di gambar World Map lewat `regions.eastern_map.offset`.

**Letak Eastwatch Ford.** Benua Timur ada di kiri wilayah Central, dan Sungai Timur mengalir ke kiri sampai masuk ke benua itu. Eastwatch Ford ada di **ujung kanan peta benua Timur**, tepat di muara Sungai Timur, jadi kota itu pintu masuk satu-satunya. Kota lain ada di kirinya; di `EastwatchFord.tscn` pun sungainya di sisi kiri (barat), dan rakit menyeberang ke dalam benua. Di layar World Map, benua Timur digambar dari `eastern_height.png` di `regions.eastern_map.offset` (`[-368, -6]`), tepat di kiri gambar Central, dan penanda pemain mengikuti posisinya di `EasternMap.tscn`.

| Lokasi | `map_id` | Ciri | Fasilitas | Terbuka sejak |
|---|---|---|---|---|
| Eastwatch Ford | `eastern_ford` | Kota arungan di muara Sungai Timur; rakit tali, pos tarif Regent, menara pengawas kayu | Penginapan, toko barang | `ch4_started` |
| Oakhaven Hollow | `eastern_hollow` | Desa di dalam hutan ek raksasa; rumah di akar dan dahan, jembatan tali | Penginapan, toko barang, toko Rune | Jalan hutan sejak `ch4_edda_joined`, desanya sejak `ch4_hollow_arrived` (`ch4_s1_03`) |
| Brineport | `eastern_brineport` | Pelabuhan garam berkabut; gudang Serikat Garam, dermaga kayu hitam | Semua toko, penginapan Jangkar Asin, bengkel tempa | `ch4_hollow_cleared` |
| Howlfen | `eastern_howlfen` | Rawa bertiang, lingkar batu klan Lycanthrope, kolam bulan | Penginapan, toko barang | `ch4_brineport_sealed` |
| Burrowdeep | `eastern_burrowdeep` | Kota Kobold di bawah tanah; pasar kerikil, lorong bernomor, cerobong cahaya | Semua toko, bengkel tempa | `ch4_howlfen_siege_won` |
| Sunscar Terrace | `eastern_sunscar` | Teras kolam garam di lereng, tungku kaca, kuil matahari | Penginapan, toko barang, toko Rune, bengkel tempa | `ch4_mine_sealed` |
| Dawnspire Bastion | `eastern_dawnspire` | Ibu kota benteng di tebing timur; tujuh menara, balai Dewan Enam Kota | Semua toko, penginapan | `ch4_sunscar_arrived` |

Ukuran kota mengikuti Chapter 3: sekitar 55-62 x 37-39 unit, tiga jalan sejajar, dan adegan cerita di jalan utama. Tiap kota punya lima rumah yang bisa dimasuki (`{Kota}{Penghuni}Home.tscn` di `chapter4/interiors/`) dan satu bengkel tempa bila tercantum di tabel. Tepi kota memakai `TownBoundary.gd`.

**Peta luar dan dungeon** (satu dungeon per tahap; lihat bagian 5):

| Dungeon | Tahap | Layar | Catatan |
|---|---|---|---|
| Rantai Sungai Timur | 1 | 4 | Pos rantai Zepharion di tebing sungai; membuka `ch4_river_east_open` |
| Gudang Garam Bawah | 2 | 5 | Gudang bawah Brineport; rak garam, kanal pasang surut |
| Kolam Bulan Tenggelam | 3 | 5 | Rawa malam; jalan naik turun mengikuti air |
| Tambang Kelabu | 4 | 7 | Penampungan pengungsi dan dudukan Soul Cannon; jalan masuk dari lorong Burrowdeep |
| Tujuh Menara Dawnspire | 5 | 6 | Menara dalam Bastion menuju kamar Margravine |

**Cuaca dan cahaya.** Timur tempat matahari terbit, jadi peta luarnya memakai cahaya pagi: matahari rendah di kanan belakang, warna jingga. Arah bayangan tetap menyamping (aturan **Arah matahari**). Howlfen satu-satunya peta malam tetap; bulannya dibuat dengan `LightTransition.gd`, dan purnamanya mengikuti flag `ch4_howlfen_full_moon`.

## 3. Ras baru

### Kobold (Burrowdeep)

- Tinggi sekitar 0,7 kali manusia, bersisik cokelat atau tembaga, ekor pendek, mata kuning yang tahan gelap.
- Pengrajin lorong, peledak, dan pedagang baja. Mereka menghitung semuanya, termasuk utang budi.
- Kobold tidak bisa melihat jauh di bawah matahari, jadi di permukaan mereka memakai kacamata kaca gelap buatan Sunscar. Inilah alasan dagang lama Burrowdeep dan Sunscar.
- **Hubungan cerita:** Regent memberi Burrowdeep "hak tambang" di Tambang Kelabu, padahal lorongnya dipakai untuk memasang Soul Cannon. Kobold yang menolak menggali ditahan.
- **Sprite:** `field_sprite.proportion` sekitar `[0.9, 0.78]` supaya tubuhnya pendek tanpa mengubah scale di scene. Battle sheet tetap 4x3.
- **NPC warga:** `ambient_npcs.json` `towns.eastern_burrowdeep`, paling sedikit enam warga Kobold. Jangan meminjam sprite rekrutan (Skrit, Corvina) untuk mereka.

### Lycanthrope (Howlfen)

- Manusia serigala berbulu kelabu sampai hitam. Bentuk manusia pada siang hari dan wujud separuh serigala yang tetap sadar saat purnama.
- Klan Rawa Purnama hidup dari rawa dan menghormati lingkar batu. Mereka memakai "kami" untuk klan, jarang "aku".
- **Ramuan Bulan Darah:** ramuan dari kapal Zepharion yang dijual sebagai obat demam. Yang meminumnya berubah penuh tanpa sadar. Ini sumber "serangan manusia serigala" ke Brineport.
- **Hubungan cerita:** Brineport dan Dawnspire memakai serangan itu sebagai alasan mengepung Howlfen (War Battle tahap 3).
- **Wujud di peta:** Fenrik dan Ulva tampil dalam wujud manusia separuh serigala (telinga, cakar, bulu di leher). Transformasi penuh hanya di adegan, memakai `CharacterSprite3D.use_plain_material()` dan memudarkan sprite ke versi `_wolf`. Di arena, Fenrik selalu dalam wujud separuh.
- **Monster:** Lycanthrope yang mengamuk muncul sebagai musuh cerita (`mon_ch4_moonmad_*`), bukan monster acak, supaya pemain tidak membantai warga klan.

### Integrasi dengan sistem yang ada

- `race` di `characters.json`: `"Kobold"` dan `"Lycanthrope"`.
- Resonansi `unite_fenrik_skrit` ("Taring dan Cakar") lahir dari persaingan Kobold dan Lycanthrope yang berubah jadi kerja sama (lihat bagian 4).
- Warga Kobold dan Lycanthrope di markas tampil lewat `castle_facility` biasa; tidak ada aturan khusus ras.

## 4. Roster: 12 rekrutan baru

Nomor Gema melanjutkan yang terakhir dipakai (Celestial 12, Terrestrial 48). Semuanya `"available_chapters": [4]`.

### Petarung (6)

Keenamnya ikut party, cadangan, dan bar, lalu tinggal di markas bila tidak sedang dibawa.

| ID | Nama | Ras | Gema | Senjata | Peran | Rekrut | Fasilitas markas |
|---|---|---|---|---|---|---|---|
| `char_ch4_fenrik` | Fenrik | Lycanthrope | 12, Celestial: Taring di Bawah Purnama | `S` cakar, 22 | Fighter, HP dan SPD tinggi | Tahap 3, wajib, setelah duel di lingkar batu (`ch4_fenrik_beaten`) | Training Ground |
| `char_ch4_amara` | Amara | Manusia | 13, Celestial: Matahari Teras Garam | `L` bola kaca api, 9 | Healer (`rune_hearth_vow`), MGC 28 | Tahap 5, wajib, di kuil Sunscar | Chapel |
| `char_ch4_aldric` | Aldric Venn | Manusia | 14, Celestial: Perisai Gerbang Fajar | `S` pedang, 21 | Knight berat, DEF 20 | Tahap 5, wajib, setelah melihat cap palsu Regent | Training Ground |
| `char_ch4_wren` | Wren | Manusia | 48, Terrestrial: Busur Kayu Ek | `L` busur, 15 | Archer | Tahap 1, **missable** | Archery Range |
| `char_ch4_nerys` | Nerys | Manusia | 49, Terrestrial: Tombak Pasang Asin | `M` tombak, 18 | Fighter seimbang | Tahap 2, **missable** | Harbor (dermaga) |
| `char_ch4_skrit` | Skrit | Kobold | 50, Terrestrial: Cakar Lorong Gelap | `M` ketapel, 14 | Fighter cepat, LCK 20 | Tahap 4, **missable** | Supply Depot |

### Spesialis markas (6, `"combatant": false`)

| ID | Nama | Ras | Gema | Tugas | Rekrut | Fasilitas markas |
|---|---|---|---|---|---|---|
| `char_ch4_edda` | Edda | Manusia | 15, Celestial: Penjaga Arungan | Juru rakit dan penunjuk arungan | Tahap 1, wajib | Boatworks (dermaga) |
| `char_ch4_marlow` | Marlow | Manusia | 51, Terrestrial: Lentera Penginapan Asin | **Penjaga penginapan** markas | Tahap 2, wajib | Rest Corner (penginapan halaman) |
| `char_ch4_corvina` | Corvina | Kobold | 52, Terrestrial: Timbangan Lorong Dalam | **Penjual perlengkapan** markas | Tahap 4, wajib (penunjuk jalan Tambang Kelabu) | Equipment Shop |
| `char_ch4_ulva` | Ulva | Lycanthrope | 53, Terrestrial: Penghitung Bulan | Peramu, penawar Bulan Darah | Tahap 3, **missable** | Infirmary |
| `char_ch4_aurel` | Aurel | Manusia | 54, Terrestrial: Kaca Matahari | Peniup kaca, pengrajin lensa | Tahap 5, **missable** | Alchemy Lab |
| `char_ch4_percival` | Percival Hale | Manusia | 55, Terrestrial: Suara Dewan Enam | Juru bicara Dewan, saksi perjanjian | Tahap 5, wajib | Courier Post |

Edda dan Percival memang tidak bertarung, tetapi tetap tokoh kunci. Edda mendapat nomor Celestial karena ia yang membuka Timur bagi markas.

**Statistik.** Petarung berada di kisaran Chapter 3 (HP 90-160, PWR 8-22, MGC healer 28 dengan `mgc_growth` 3.1). Mereka direkrut di level rata-rata party, jadi base stat tidak perlu dinaikkan. Spesialis memakai statistik standar spesialis markas (HP 80, semua slot Rune 99 kecuali tangan kanan) karena simpanan tetap membacanya.

**Visibilitas markas** (mengikuti **Roster markas** di CLAUDE.md):

- Marlow dan Corvina bukan petarung, jadi `CastleRules.can_run_service()` mengizinkan mereka menjaga penginapan dan toko. Petarung Chapter 4 tidak pernah ditaruh di fasilitas ber-`shop` atau `service`, dan `get_post()` menolaknya bila itu terjadi.
- Rest Corner dan Equipment Shop belum punya `position`, jadi untuk sementara Marlow dan Corvina diundi ke `roaming.spots`. Saat Chapter 4 dibuat, tambahkan:
  - `position` Rest Corner di `CastleBar.tscn`, di sebelah `npc_hq_bartender`. Dialog fasilitasnya memakai tiga pilihan wajib penjaga penginapan ("Menginap", "Save Game", "Nanti Saja").
  - `position` Equipment Shop di `CastleArmorShop.tscn`, di sebelah `npc_ch3_hq_gear_seller`. Corvina membuka toko yang sama lewat `shop`.
- Petarung yang ada di party aktif, cadangan, atau menjadi Guest tidak tampil di markas (`CastleRules.is_resident()`). Fenrik dan Aldric berbagi Training Ground dengan Bowen (`char_04`) dan digeser `SPACING`. Uji posisinya bebas tabrakan setelah fasilitasnya penuh.
- Party penuh: Fenrik, Amara, dan Aldric direkrut di tengah tahap yang ramai. Bila enam slot terisi, `PartyRosterUI` terbuka sendiri. Naskah tidak boleh mengandaikan mereka langsung ikut bertarung, kecuali lewat `story_party.json`.

### Tokoh kunci per fase (`story_party.json`, rencana)

| Fase (`condition`) | `members` | `guests` |
|---|---|---|
| `ch4_started` sampai `ch4_river_east_open` | Raiden, Yumi | Cassian |
| `ch4_howlfen_entered` sampai `ch4_howlfen_siege_won` | Raiden, Fenrik (sejak `ch4_fenrik_joined`) | - |
| `ch4_mine_entered` sampai `ch4_mine_sealed` | Raiden, Bramwell | Corvina (penunjuk jalan) |
| `ch4_dawnspire_march` sampai `ch4_completed` | Raiden, Aldric | Percival |

Corvina dan Percival bukan petarung, jadi mereka memakai slot Guest seperti Cassian dan Stonehand: terkunci, tetap dihitung sebagai Gema, dan kembali ke daftar "Bertugas di markas" di luar fasenya.

### Resonansi baru

| ID | Nama | Anggota | Target | Pengali | Alasan |
|---|---|---|---|---|---|
| `unite_fenrik_skrit` | Taring dan Cakar | Fenrik, Skrit | `row_enemies` | 1.3 | Lycanthrope di atas, Kobold di bawah. Dua ras yang tidak pernah satu lorong |
| `unite_amara_aldric` | Perisai Matahari Terbit | Amara, Aldric | `all_enemies` | 0.9 | Pendeta matahari dan kapten gerbang Dawnspire yang sama-sama memilih melawan Regent |

`unite_partners` semua anggotanya sudah diisi. Karena Skrit bisa terlewat, "Taring dan Cakar" juga bisa hilang; itu disengaja sebagai hadiah bagi pemain yang menyelesaikan sub-story-nya.

## 5. Lima tahap intrik politik

Tiap tahap punya enam story utama (total 30), satu dungeon dengan bos, dan satu War Battle. Flag tahap terakhir menjadi syarat tahap berikutnya. ID dialog memakai pola `ch4_s{tahap}_{nomor}_{nama}`.

### Tahap 1: Arungan dan Hutan (Eastwatch Ford, Oakhaven Hollow)

Pengungsi Central yang menyeberang di Eastwatch Ford ditarik tarif Regent. Yang tidak bisa bayar "diperiksa wabah" di Hollow, lalu tidak pernah kembali.

| # | ID dialog | Tempat | Isi | Flag selesai |
|---|---|---|---|---|
| 1 | `ch4_s1_01_eastern_landing` | Perahu konvoi di Sungai Timur (`EasternConvoy.tscn`) | Cassian membacakan Pakta Besi Timur di geladak; perahu dagang boleh sampai rantai di Eastwatch Ford dengan membayar tarif. **Sudah dibuat**, langsung menyambung `ch3_ev19` | `ch4_started` |
| 2 | `ch4_s1_02_ford_toll` | Eastwatch Ford, pos tarif | Ibu dengan bayi ditolak naik rakit; Edda menolak menarik tarif dan membuka palang. Rekrut Edda di dermaga rakit (`ch4_join_edda`), lalu rakitnya menyeberang ke `HollowRoad.tscn`. **Sudah dibuat**, dipicu begitu Eastwatch dimuat | `ch4_ford_arrived`, `ch4_stage1_intro_done` |
| 3 | `ch4_s1_03_plague_tents` | Pinggir Hollow (`HollowRoad.tscn`, `TentsTrigger` di depan tenda) | Tenda "pemeriksa wabah" berbendera Dewan; Wren mengintai dari dahan dan memutus tali palang. **Sudah dibuat** | `ch4_hollow_arrived`, `ch4_sub_wren_open` |
| 4 | `ch4_s1_04_hollow_council` | Balai akar Hollow | Tetua Hollow mengaku dibayar untuk "tidak bertanya" | `ch4_hollow_council_done` |
| 5 | `ch4_s1_05_chain_post` | Dungeon Rantai Sungai Timur | Bos tahap 1; buku catatan pemeriksa ditemukan | `ch4_ledger_found` |
| 6 | `ch4_s1_06_river_unchained` | Eastwatch Ford | War Battle: pasukan Dewan merebut kembali arungan. Menang menyalakan `ch4_river_east_open` dan perahu bebas sampai Eastwatch | `ch4_ford_cleared`, `ch4_hollow_cleared` |

- **Dungeon:** Rantai Sungai Timur, empat layar, pos rantai di tebing. Seperti keempat dungeon Chapter 4 lain, ada delapan layar cabang opsional, jalan pintas bertuas, dan pintu keluar kota (`tools/ch4_branch_layout.py`, tabelnya di `CLAUDE.md`).
- **Bos:** Kepala Pemeriksa Wabah.
- **War Battle:** `war_ch4_eastwatch_ford`. Bertahan di dua tepi arungan; musuh menyeberang lewat petak air dangkal yang memperlambat (`terrain` baru `ford`). Pasukan Edda menjadi `fallback_units` rakit.

### Tahap 2: Garam dan Kabut (Brineport)

Manifest Serikat Garam dipalsukan. Kapal "dagang" Zepharion membongkar peti obat demam yang dikirim ke Howlfen.

| # | ID dialog | Tempat | Isi | Flag selesai |
|---|---|---|---|---|
| 7 | `ch4_s2_01_brineport_fog` | Gerbang Brineport | Kota dijaga Serikat; poster "awas manusia serigala" | `ch4_brineport_arrived`, `ch4_sub_nerys_open` |
| 8 | `ch4_s2_02_rusty_lantern` | Penginapan Jangkar Asin | Marlow menyembunyikan sembilan pelarian tambang. Rekrut Marlow (`ch4_join_marlow`) | `ch4_marlow_joined` |
| 9 | `ch4_s2_03_guild_hearing` | Balai Serikat Garam | Ketua Serikat Ondine Vass menuduh Howlfen; Percival membacakan maklumat Regent | `ch4_guild_heard` |
| 10 | `ch4_s2_04_false_manifest` | Kantor bea | Lyra membandingkan manifest; peti "obat demam" tidak tercatat | `ch4_manifest_compared` |
| 11 | `ch4_s2_05_salt_vault` | Dungeon Gudang Garam Bawah | Bos tahap 2; botol Bulan Darah disita | `ch4_blood_moon_found` |
| 12 | `ch4_s2_06_harbor_blockade` | Dermaga Brineport | War Battle: kapal Serikat menutup pelabuhan; rombongan lari ke rawa | `ch4_brineport_sealed` |

- **Dungeon:** Gudang Garam Bawah, lima layar. Kanal pasang surut yang naik turun mengikuti flag ruangan.
- **Bos:** Ondine Vass dan dua pengawal kapal.
- **War Battle:** `war_ch4_brineport_harbor`. Menahan jalur dermaga sampai perahu Nerys dan Vesper siap; `hold_turns` 7. Pasukan pelarian di petak `is_goal`.

### Tahap 3: Purnama di Rawa (Howlfen)

Brineport dan Dawnspire bersiap mengepung Howlfen. Klan Rawa Purnama tidak percaya manusia mana pun.

| # | ID dialog | Tempat | Isi | Flag selesai |
|---|---|---|---|---|
| 13 | `ch4_s3_01_swamp_edge` | Jalan masuk Howlfen | Rombongan dihadang penjaga klan | `ch4_howlfen_entered`, `ch4_sub_ulva_open` |
| 14 | `ch4_s3_02_stone_ring` | Lingkar batu | Fenrik menantang Raiden bertarung satu lawan satu (`battle_ch4_fenrik_duel`, `"game_over": false`) | `ch4_fenrik_beaten` |
| 15 | `ch4_s3_03_fenrik_bottle` | Lingkar batu | Rekrut Fenrik (`ch4_join_fenrik`); Bramwell mengenali ramuan dari Brineport | `ch4_fenrik_joined` |
| 16 | `ch4_s3_04_moonmad_night` | Kolam bulan | Purnama: tiga anak klan berubah tanpa sadar | `ch4_howlfen_full_moon` |
| 17 | `ch4_s3_05_sunken_pool` | Dungeon Kolam Bulan Tenggelam | Bos tahap 3; penawar Ulva dipakai (lebih mudah bila Ulva sudah direkrut) | `ch4_moonmad_cured` |
| 18 | `ch4_s3_06_howlfen_siege` | Tepi rawa | War Battle: Klan dan Raiden menahan pasukan gabungan Brineport-Dawnspire | `ch4_howlfen_siege_won` |

- **Dungeon:** Kolam Bulan Tenggelam, lima layar malam.
- **Bos:** Alpha yang Mengamuk, wujud penuh ayah Fenrik yang diberi Bulan Darah dosis besar. Kalah berarti pingsan, bukan mati.
- **War Battle:** `war_ch4_howlfen_siege`. Rawa memakai `terrain` `marsh` (Kavaleri lambat). Unit `fenrik_clan` (Infanteri, Lycanthrope) dan `ulva_herbalists` (penyembuh, hanya bila Ulva direkrut) masuk `units` di `war_rules.json`.

### Tahap 4: Di Bawah Tanah (Burrowdeep, Tambang Kelabu)

Penampungan pengungsi ada di Tambang Kelabu. Kobold Burrowdeep dipaksa menggali dudukan Soul Cannon besar.

| # | ID dialog | Tempat | Isi | Flag selesai |
|---|---|---|---|---|
| 19 | `ch4_s4_01_burrowdeep_gate` | Gerbang lorong Burrowdeep | Kacamata gelap, lorong bernomor; Kobold curiga pada "orang tinggi" | `ch4_burrowdeep_arrived`, `ch4_sub_skrit_open` |
| 20 | `ch4_s4_02_gravel_market` | Pasar kerikil | Corvina menukar peta lorong dengan toko di markas. Rekrut Corvina (`ch4_join_corvina`) | `ch4_corvina_joined` |
| 21 | `ch4_s4_03_burrow_moot` | Balai musyawarah Kobold | Kobold yang menolak menggali ditahan; kepala lorong memilih membantu | `ch4_burrow_moot_done` |
| 22 | `ch4_s4_04_grey_mine` | Tambang Kelabu, penampungan | Dua ribu nama di buku daftar; Ren menemukan keluarganya | `ch4_mine_entered` |
| 23 | `ch4_s4_05_cannon_seat` | Dungeon Tambang Kelabu, dudukan meriam | Bos tahap 4; Vane muncul, menembakkan meriam setengah jadi ke langit, lalu pergi | `ch4_cannon_damaged` |
| 24 | `ch4_s4_06_exodus_tunnels` | Lorong keluar | War Battle: mengawal pengungsi keluar lorong; Kobold menutup lorong di belakang mereka | `ch4_mine_sealed` |

- **Dungeon:** Tambang Kelabu, tujuh layar. Paling panjang, dengan satu mata air api unggun di layar 4 untuk istirahat; itu bukan titik simpan.
- **Bos:** Mesin Penggali Soul, konstruksi besar. Masuknya memakai `HeavyEntranceCutscene.gd`.
- **War Battle:** `war_ch4_grey_mine_exodus`, arena turunan `WarBattleGreyMine.tscn` dengan lorong sempit. Menang dengan `evacuated_by_turn`: pengungsi harus sampai petak keluar dalam sembilan giliran.

### Tahap 5: Fajar di Dawnspire (Sunscar Terrace, Dawnspire Bastion)

Lensa Sunscar dipakai untuk memfokuskan Soul Cannon. Regent menahan para tetua kuil, meracuni Margravine, dan memalsukan capnya.

| # | ID dialog | Tempat | Isi | Flag selesai |
|---|---|---|---|---|
| 25 | `ch4_s5_01_salt_terraces` | Sunscar Terrace | Kolam garam memanaskan lensa; Amara menolak terus "terpaksa". Rekrut Amara (`ch4_join_amara`) | `ch4_sunscar_arrived`, `ch4_amara_joined`, `ch4_sub_aurel_open` |
| 26 | `ch4_s5_02_bastion_gate` | Gerbang Dawnspire | Aldric menjaga gerbang dan menunjukkan cap Regent | `ch4_regent_order_seen` |
| 27 | `ch4_s5_03_aldric_choice` | Pos gerbang dalam | Rekrut Aldric (`ch4_join_aldric`), lalu Percival (`ch4_join_percival`) membawa perjanjian asli | `ch4_aldric_joined`, `ch4_percival_joined` |
| 28 | `ch4_s5_04_six_cities` | Balai Dewan Enam Kota | Wakil kota yang sudah ditolong (Edda, Marlow, Fenrik, Corvina, Amara) berbicara; Regent menyatakan darurat | `ch4_dawnspire_march` |
| 29 | `ch4_s5_05_seven_towers` | Dungeon Tujuh Menara | Bos tahap 5, Regent Malvern Thorne; Margravine ditemukan hidup | `ch4_regent_fallen` |
| 30 | `ch4_s5_06_dawn_over_east` | Dawnspire, pagi | War Battle: sisa pasukan Zepharion menyerang Bastion; Margravine memimpin Dewan lagi. Penutup chapter | `ch4_completed` |

- **Dungeon:** Tujuh Menara Dawnspire, enam layar, dengan teka-teki cahaya lensa (pakai `Inspectable` dengan flag bergantian, seperti Sinyal Lentera Chapter 3).
- **Bos:** Regent Malvern Thorne, memakai Rune khusus musuh `rune_ch4_false_dawn` (tidak dijual), dengan `spell_power_factor` di kisaran Malakor (0.27-0.35).
- **War Battle:** `war_ch4_dawnspire_dawn`. Pertempuran terbesar: `party_limit` 8, dan unit dari keenam kota yang direkrut ikut sebagai `fallback_units`. Kota yang rekrutan missable-nya terlewat mengirim unit lebih lemah. Ini hukuman ringan, bukan penghalang.

**Penutup.** `ch4_completed` menampilkan `ChapterTransition.tscn` karena Chapter 4 menjadi chapter terakhir yang ada. `ch5_river_south_open` tetap mati, dan teks penutupnya mengarahkan ke Selatan, tempat Vane lari.

## 6. Lima missable dan titik tanpa jalan kembali

Semuanya diatur `missables.json` (sudah dimasukkan), bukan aksi dialog. Saat `locked_by_flag` menyala dan sub-story belum selesai, `close_flags` dimatikan dan `locked_flag` dinyalakan. Tempat yang ditinggalkan diberi `Inspectable` ber-`required_flag` `locked_flag`-nya.

| Rekrutan | Sub-story (flag selesai) | Dibuka | Terkunci saat (`locked_by_flag`) | Titik tanpa jalan kembali | Tempat yang ditinggalkan |
|---|---|---|---|---|---|
| Wren | `ch4_sub_wren_done` | `ch4_sub_wren_open` (story 3) | `ch4_ledger_found` | Mengalahkan bos Rantai Sungai Timur (story 5) | Rumah pohon kosong, tali busur putus |
| Nerys | `ch4_sub_nerys_done` | `ch4_sub_nerys_open` (story 7) | `ch4_brineport_sealed` | Menang War Battle pelabuhan (story 12) | Tambatan kosong si Camar |
| Ulva | `ch4_sub_ulva_done` | `ch4_sub_ulva_open` (story 13) | `ch4_howlfen_siege_won` | Menang pengepungan Howlfen (story 18); klan pindah ke utara | Pondok jamu terkunci |
| Skrit | `ch4_sub_skrit_done` | `ch4_sub_skrit_open` (story 19) | `ch4_mine_sealed` | Menang War Battle lorong keluar (story 24); lorong ditutup | Lentera padam di lorong sembilan |
| Aurel | `ch4_sub_aurel_done` | `ch4_sub_aurel_open` (story 25) | `ch4_dawnspire_march` | Rapat Dewan Enam Kota (story 28) | Tungku kaca dingin |

Isi tiap sub-story (singkat, tiga sampai empat langkah, satu pertarungan kecil atau tanpa pertarungan):

- **Wren:** curi tali busur ayahnya dari tenda pemeriksa (menyelinap melewati patroli) → `ch4_sub_wren_active` → kembali ke rumah pohon.
- **Nerys:** rebut si Camar dari gudang Serikat siang hari (`battle_ch4_guild_dockhands`) → `ch4_sub_nerys_active`.
- **Ulva:** kumpulkan daun bulan yang tenggelam di tiga kolam (tiga `Inspectable`; daun yang mengapung tidak dihitung) → `ch4_sub_ulva_active`.
- **Skrit:** turun ke lorong sembilan mengambil lentera ibunya (`battle_ch4_tunnel_crawlers`) → `ch4_sub_skrit_active`.
- **Aurel:** ambil cetakan lensa induk dari gudang garam Sunscar → `ch4_sub_aurel_active`.

**Peringatan untuk pemain.** Sebelum tiap titik tanpa jalan kembali, ada satu baris bersyarat (`condition` `required_flag` = flag `_open`, `blocked_by_flag` = flag `_done`) yang diucapkan rekan party. Contoh: "Wren masih nunggu tali busurnya, lho. Habis ini kita nggak lewat sini lagi." Pemicu dungeon juga meminta konfirmasi lewat pilihan dialog. Ini mengikuti aturan bahwa sub-story Chapter 3 juga diberi tahu sebelum terkunci.

## 7. Pertarungan

### Bos (HP dan DEF bertingkat)

Melanjutkan tabel Chapter 3 (tingkat terakhir: Panglima Northwatch, Lv 19, HP 3400, DEF 42). DEF naik 2 tiap tingkat, dan HP memperhitungkan pendamping.

| Tingkat | Bos | ID | Tahap | Lv | HP | DEF | Pendamping | Senjata party yang diandaikan |
|---|---|---|---|---|---|---|---|---|
| 8 | Kepala Pemeriksa Wabah | `boss_ch4_plague_inspector` | 1 | 20 | 3500 | 44 | Dua Recon Trooper Lv 18 ("petugas kesehatan") | Lv 5 |
| 9 | Ondine Vass | `boss_ch4_ondine_vass` | 2 | 21 | 3700 | 46 | Dua Recon Trooper Lv 19 (pengawal kapal) | Lv 6 |
| 9 | Fenrik (duel, mini) | `enemy_ch4_fenrik_duel` | 3 | 21 | 3000 | 46 | - | Lv 6 |
| 10 | Alpha yang Mengamuk | `boss_ch4_moonmad_alpha` | 3 | 22 | 4000 | 48 | - | Lv 6 |
| 11 | Mesin Penggali Soul | `boss_ch4_soul_excavator` | 4 | 23 | 4400 | 50 | - (tabung inti belum punya gambar) | Lv 7 |
| 12 | Regent Malvern Thorne | `boss_ch4_regent_thorne` | 5 | 24 | 4800 | 52 | Dua Recon Trooper Lv 24 (penjaga menara) | Lv 8 |

- Mini-boss (duel Fenrik, `"game_over": false`) lebih ringan dari bos utama di level yang sama.
- Pola `ai` memakai `special_interval` dan `special_actions` seperti bos Aethelgard; petunjuknya diucapkan rekan party di dialog sebelum pertarungan.
- Thorne ber-MGC tinggi, jadi `spell_power_factor` wajib (mulai 0.3). HP dan faktornya diubah bersama.
- **Syarat uji:** seperti Chapter 3, simulasi party enam orang setingkat bos, senjata menurut tabel, delapan kali per mode. Pemain aktif harus menang hampir selalu; Auto Battle boleh kalah dari bos utama (aturan CLAUDE.md), tetapi pertarungan cerita tanpa bos harus dimenangkan kedua mode.

**Pola tiap bos** (`skills` dan `ai` di `monsters.json`):

| Bos | Serangan khusus |
|---|---|
| Kepala Pemeriksa Wabah | Kabut Karantina: satu baris, 35% tertahan satu giliran (tiap giliran ke-3) |
| Ondine Vass | Tusukan Jangkar (satu lawan) dan Ombak Garam (semua), bergantian tiap 2 giliran |
| Fenrik (duel) | Cakar Purnama, satu lawan (tiap giliran ke-3); `"game_over": false` |
| Alpha yang Mengamuk | Terkaman Liar (satu lawan, menyedot 30% damage) dan Lolongan Purnama (semua), bergantian |
| Mesin Penggali Soul | `rune_aether_core` Lv 1 dan 2 bergantian dengan serangan biasa, `spell_power_factor` 0.45 |
| Regent Malvern Thorne | `rune_ch4_false_dawn` (Rune musuh baru, tidak dijual) Lv 1 dan 2 bergantian, `spell_power_factor` 0.3 |

**Hasil simulasi** (party Raiden, Yumi, Mira, Lyra, Soren, Kael setingkat musuh; perlengkapan toko Chapter 1; tiga Mega Medicine; delapan kali tiap mode). "Pemain aktif" memakai sihir serangan dan menyembuhkan di bawah separuh HP.

| Encounter | Lv / senjata | Pemain aktif | Auto Battle |
|---|---|---|---|
| `battle_ch4_chain_post` | 20 / 5 | 8/8, 9-11 ronde, sisa HP 80-100% | 0/8 |
| `battle_ch4_salt_vault` | 21 / 6 | 8/8, 9-17 ronde, sisa HP 63-85% | 1/8 |
| `battle_ch4_fenrik_duel` | 21 / 6 | 8/8, 7 ronde | 8/8, 31-40 ronde |
| `battle_ch4_sunken_pool` | 22 / 6 | 8/8, 14-21 ronde, sisa HP 36-83% | 2/8 |
| `battle_ch4_cannon_seat` | 23 / 7 | 8/8, 10 ronde, sisa HP 71-91% | 8/8, 40-41 ronde |
| `battle_ch4_seven_towers` | 24 / 8 | 8/8, 14-15 ronde, sisa HP 67-76% | 1/8 |
| `battle_ch4_moonmad_pack` (cerita) | 21 / 6 | 8/8, 1-2 ronde | 8/8, 16-17 ronde |
| `battle_ch4_guild_dockhands` (sub-story Nerys) | 20 / 5 | 8/8, 1-2 ronde | 8/8, 14-18 ronde |
| `battle_ch4_tunnel_crawlers` (sub-story Skrit) | 22 / 7 | 8/8, 1 ronde | 8/8, 7-8 ronde |

- Auto Battle kalah dari bos utama yang ditemani Recon Trooper (tahap 1, 2, 5) dan dari Alpha, seperti Panglima Northwatch di Chapter 3 (1/8), karena Auto Battle tidak memakai sihir serangan. Pendamping tahap 1 dan 2 sudah diturunkan ke Lv 18 dan 19; uji di Lv 20/21 juga 0/8.
- Sedotan Terkaman Liar diturunkan dari 50% ke 30%. Laga Alpha tetap yang terpanjang karena party sering menyembuhkan.
- `battle_ch4_guild_dockhands` semula tiga Recon Trooper Lv 20 dan kalah 1 dari 2 di Auto Battle; sekarang dua Recon Trooper Lv 19.
- Simulasi memakai skrip sementara (arena sungguhan, `Engine.time_scale` 30); saat kalah, layar Game Over menjeda game, jadi skrip uji harus `PROCESS_MODE_ALWAYS`.

### War Battle

| ID | Tahap | Arena | Menang | Catatan |
|---|---|---|---|---|
| `war_ch4_eastwatch_ford` | 1 | `WarBattleArena.tscn` | Bertahan 6 giliran | `terrain` baru `ford` |
| `war_ch4_brineport_harbor` | 2 | `WarBattleArena.tscn` | Bertahan 7 giliran | Petak dermaga `is_goal` |
| `war_ch4_howlfen_siege` | 3 | `WarBattleHowlfen.tscn` | Bertahan 8 giliran | `terrain` `marsh`, unit klan |
| `war_ch4_grey_mine_exodus` | 4 | `WarBattleGreyMine.tscn` | `evacuated_by_turn` 9 | Lorong sempit |
| `war_ch4_dawnspire_dawn` | 5 | `WarBattleDawnspire.tscn` | Bertahan 9 giliran | `party_limit` 8, unit enam kota |

- Rekrutan petarung baru wajib punya entri di `units` (`war_rules.json`): `fenrik` Infanteri, `amara` Penyihir, `aldric` Pasukan Berat, `wren` Pemanah, `nerys` Infanteri, `skrit` Pemanah. Keunggulan tipe tidak berubah.
- Setelah menyusun peta, uji bahwa pemain yang menjaga mulut jalan hampir selalu menang (aturan War Battle CLAUDE.md).

### Monster liar Chapter 4

Delapan monster `mon_ch4_*` (Lv 20-24), hanya di Timur, masing-masing dengan satu kekhasan dari daftar yang sudah ada (`traits` / `skills`). Tidak ada kekhasan baru supaya `TurnManager` tidak berubah. Contoh: Salt Crab (`harden`), Fog Eel (`drain_charge`), Marsh Wisp (`magic_absorb`), Tunnel Grub (`revive`), Glass Moth (`bind`), Dawn Hawk (`counter`). Wilayahnya `random_ch4_*` per kota, dengan `random_ch4_east` paling akhir.

## 8. Tempa, toko, dan markas

### Tempa (hanya Potch)

Chapter 4 menaikkan batas tempa tanpa bahan atau bijih. Sudah dimasukkan ke `upgrades` di `blacksmith.json` (`min_chapter` 4, jadi tidak terbuka di Chapter 1-3):

| Level | `min_chapter` | Potch |
|---|---|---|
| 6 | 4 | 1200 |
| 7 | 4 | 1700 |
| 8 | 4 | 2400 |

- Tetap lebih mahal dari level sebelumnya (800 → 1200 → 1700 → 2400), dan `attack_per_level` tetap 4.
- `BlacksmithUI` tidak berubah: level sekarang, level tujuan, biaya, dan tombol konfirmasi.
- Bengkel Timur ada di Brineport, Burrowdeep, dan Sunscar. Di markas tetap hanya Stonehand (`CastleSmithy.tscn`). Corvina penjual perlengkapan, bukan pandai besi.
- Menempa enam senjata dari Lv 5 sampai Lv 8 butuh 31.800 Potch. Hadiah pertarungan Chapter 4 dan peti diatur supaya Lv 7 bisa dicapai sebelum tahap 4 tanpa farming berlebihan.
- `raw_rune_ore` tetap Key Item Chapter 1 dan tidak dipakai menempa.

### Toko

- Tiap kota menjual barang lama ditambah barang khasnya: Eastwatch (obat dan tali), Hollow (busur dan Rune Bumi), Brineport (makanan laut dan zirah ringan), Burrowdeep (baja dan kacamata gelap), Sunscar (Rune Api dan kaca), Dawnspire (barang mewah dan perlengkapan berat).
- `item_shop` hanya `consumable`, `armor_shop` hanya `equipment`, dan `rune_shop` hanya Rune. Barang Chapter 4 tidak masuk toko Chapter 1-3.
- Begitu Corvina direkrut, Equipment Shop markas menambah barang Burrowdeep (tidak ada stok terpisah; ia membuka toko yang sama).

### Markas

- **Pos rekrutan Chapter 4** ada di `positions` fasilitasnya di `castle.json` (titik per karakter, diuji bebas tabrakan, minimal 1 unit dari NPC lain, 1,5 unit dari pintu dan pemicu, dan masih bisa diajak bicara). `CastleResidentSpawner.gd` memakai titik itu lebih dulu, lalu menjajarkan sisanya dari `position` seperti biasa.

  | Rekrutan | Fasilitas | Scene |
  |---|---|---|
  | Fenrik, Aldric | Training Ground | `CastleTraining.tscn` |
  | Aurel | Alchemy Lab | `CastleAlchemy.tscn` |
  | Wren | Archery Range | `CastleArchery.tscn` |
  | Amara | Chapel | `CastleFloor2.tscn` |
  | Percival | Courier Post | `CastleFloor2.tscn` |
  | Skrit | Supply Depot | `CastleFloor1.tscn` (sayap kiri) |
  | Ulva | Infirmary | `CastleFloor1.tscn` (sayap kiri) |
  | Edda | Boatworks | `AethelCrownDock.tscn` |
  | Nerys | Harbor | `AethelCrownDock.tscn` |
  | Marlow | Rest Corner (`"service": "inn"`) | `CastleBar.tscn`, di belakang meja kedua |
  | Corvina | Equipment Shop | `CastleArmorShop.tscn`, di belakang meja |

- **Marlow** mengambil alih penginapan markas lewat `field_ch4_marlow_inn` (Menginap, Save Game, Nanti Saja), dan **Corvina** toko perlengkapannya, begitu direkrut (`successor` di `shops.json`). Penjaga Bar tinggal mengganti anggota party, dan Marta hanya mengobrol. Rest Corner sekarang ber-`service`, jadi petarung tidak bisa ditempatkan di sana (`CastleRules.get_post()`).
- `CastleBar.tscn` dan `CastleArmorShop.tscn` mendapat node `Residents` (`CastleResidentSpawner`, `area_id` `courtyard_inn` dan `courtyard_armor_shop`). Tidak ada benda lain yang dipindah.
- Tidak ada level kastil baru. Kenaikan tetap lewat `CastleProgress` di Balairung setelah bermalam. Dua belas rekrutan baru (total Rekrutan Aktif bisa sampai 34) mendorong markas ke Level 3 (26-50).
- Adegan markas Chapter 4 (kedatangan pengungsi tambang, rapat sebelum Dawnspire) dipasang di `CastleEventHall.tscn` dan didaftarkan di `event_hall.dialogues` pada `castle.json`, sehingga `CastleEventHint.gd` di Aula Utama memberi tahu pemain. Aula Utama tetap tanpa pemicu.
- Pengungsi Tambang Kelabu yang diselamatkan tinggal di halaman dan Aula Utama sebagai warga acak (`ambient_npcs.json`), dengan ucapan yang menyebut nama mereka, sesuai janji "satu-satu, pakai nama".

## 9. Yang sudah dimasukkan ke data

| File | Isi |
|---|---|
| `characters.json` | 12 karakter `char_ch4_*` (nomor 12-15 dan 48-55), dengan sheet overworld, sheet jalan sendiri, battle sheet (petarung), dan potret lima emosi |
| `unites.json` | `unite_fenrik_skrit`, `unite_amara_aldric` |
| `missables.json` | `ch4_sub_wren_done`, `ch4_sub_nerys_done`, `ch4_sub_ulva_done`, `ch4_sub_skrit_done`, `ch4_sub_aurel_done` |
| `dialogue.json` | Tujuh dialog rekrut wajib `ch4_join_{edda, marlow, fenrik, corvina, amara, aldric, percival}`, lima penutup sub-story `ch4_sub_{wren, nerys, ulva, skrit, aurel}_done`, dan `field_ch4_marlow_inn` |
| `monsters.json` | Lima bos `boss_ch4_*`, `enemy_ch4_fenrik_duel`, `mon_ch4_moonmad_wolf`, `mon_ch4_kobold_tunneler` (Mandor Lorong Bayaran, Kobold bayaran Regent) |
| `encounters.json` | `battle_ch4_chain_post`, `_salt_vault`, `_guild_dockhands`, `_fenrik_duel`, `_moonmad_pack`, `_sunken_pool`, `_tunnel_crawlers`, `_cannon_seat`, `_seven_towers` |
| `runes.json`, `battle_effects.json` | `rune_ch4_false_dawn` dan empat `spell_anims`-nya |
| `blacksmith.json` | Tempa Lv 6-8 (`min_chapter` 4) |
| `war_rules.json` | Unit enam petarung baru, `fenrik_clan`, `ulva_herbalists`, `kobold_tunnelers`, `dawnspire_guard`, `brineport_guild` |
| `npcs.json` | 24 NPC general Timur `npc_ch4_{kota}_{peran}` (sheet recolor di `assets/sprites/ch4/npc/`) dan dua warga dasar ras |
| `dialogue.json`, `encounters.json`, `items_equip.json`, `npcs.json` | Tujuh cerita kota opsional `ch4_town_*` (tabelnya di `docs/ch4_panduan_cerita.md`), dengan Tetua Fenris, Lulu, Bram, Skitter, dan Tusk-Ear Pip |
| `castle.json` | `positions`, `specialists`, dan ucapan rekrutan Chapter 4; Rest Corner ber-`"service": "inn"` |

Semua flag pemicunya hanya dinyalakan oleh konten Chapter 4 yang belum dibuat, jadi data ini tidak muncul di Chapter 1-3. Flag kemenangan pertarungan baru: `ch4_s{1-5}_boss_won`, `ch4_fenrik_beaten`, `ch4_moonmad_pack_calmed`, `ch4_sub_nerys_dockhands_beaten`, dan `ch4_sub_skrit_tunnel_cleared`.

## 10. Yang belum dibuat

1. Scene: lima dungeon dan arena War Battle turunan. `EasternMap.tscn`, Eastwatch Ford, `HollowRoad.tscn`, enam kota Timur, dan interiornya **sudah dibuat** (`tools/build_eastern_map.py`, `tools/build_ch4_towns.py`), lengkap dengan toko, penginapan, bengkel, penghuni, dan warga acak. Adegan cerita di kota-kota itu belum.
2. Data: `maps.json` (`eastern_map`, lokasi, `random_ch4_*`), `world_view.json`, `story_party.json` fase Chapter 4, `chapters.json` (Chapter 4), `shops.json`, `loot.json`, `war_battles.json`, `terrain` `ford`/`marsh` di `war_rules.json`, `rivers.json` (dermaga Eastwatch), dan delapan monster liar `mon_ch4_*`.
3. Dialog: story utama `ch4_s*` selain story 1-3, langkah sub-story (`_open` → `_active`), dan baris peringatan missable.
4. Gambar: tabung inti Mesin Penggali dan sheet `_wolf` untuk transformasi Fenrik dan Ulva. Sheet kuda Chapter 4 sudah ada (`prop_horse_dawnspire.png`, `prop_horse_brineport.png`), tinggal dipasang lewat `RoamingHorse` atau `StageHorse` saat kotanya dibuat.
5. Setelah kota dibuat, pindahkan aturan yang berlaku ke CLAUDE.md (seperti Chapter 3) dan buat `docs/chapter4_story.md` sebagai catatan pelaksanaan.

## 11. Audit pemicu (21 Desember 2026)

`python tools/audit_ch4_story.py` memeriksa semua flag `ch4_*` (yang dibaca dan yang dinyalakan), `dialogue_id` dan tujuan pintu di scene Chapter 4, spawn tujuan, lokasi Peta Benua Timur, dan missable. Jalankan lagi setiap kali story Chapter 4 ditambah.

**Terverifikasi** (tes headless, tanpa menulis slot simpanan):

| Story | Pemicu | Penjaga anti-ulang | Hasil |
|---|---|---|---|
| `ch3_ev18_eastern_call`, `ch3_ev19_preparations` | Balairung markas | `ch3_eastern_call_heard`, `ch3_completed` | Pindah ke `EasternConvoy.tscn` |
| 1 `ch4_s1_01_eastern_landing` | `VoyageCutscene` | `ch4_started` | Ke Eastwatch `river_dock_eastwatch` |
| 2 `ch4_s1_02_ford_toll` | `OpeningTrigger` saat peta dimuat | `ch4_stage1_intro_done` | Palang tarif terbuka |
| Rekrut Edda (`ch4_join_edda`) | `RecruitableNPC` | `not_recruited` | Rakit ke Peta Benua Timur |
| 3 `ch4_s1_03_plague_tents` | `TentsTrigger` di `HollowRoad.tscn` | `ch4_hollow_arrived` | Palang tenda terbuka, `ch4_sub_wren_open` |

Kunci transisi `SceneFlow._is_changing_map` dilepas di `_on_scene_changed`, dan kini juga bila `change_scene_to_file` gagal (sebelumnya pertarungan dan posisi pemain bisa tertahan selamanya). Kunci dialog (`_is_in_dialogue`) dan perpindahan tertunda (`_pending`) dilepas di `dialogue_finished`.

**Dead-end yang diperbaiki:**

- Oakhaven Hollow tidak pernah bisa dimasuki: palang `HollowRoad` menunggu `ch4_hollow_arrived`, yang hanya dinyalakan story 3, sedangkan story 3 belum ada. Story 3 sekarang dibuat.
- Masuk Hollow dari Peta Benua Timur selalu lewat jalan hutan (sekitar 27 unit dari palang, satu layar terpisah). Sejak `ch4_hollow_arrived`, lokasi `eastern_hollow` langsung menuju gerbang timur kota (spawn `from_world`, 4,2 unit dari `WorldExit`), dan gerbang itu kembali ke peta (spawn `eastern_hollow`, 1,8 unit dari portal). Penanda di layar World Map memakai titik kembali yang sama.

**Belum bisa dicapai (kontennya belum dibuat, bukan bug):** story 4-30, lima dungeon, War Battle Chapter 4, dan langkah sub-story missable. Flag berikut dibaca tetapi belum dinyalakan apa pun: `ch4_hollow_cleared` (membuka Brineport), `ch4_brineport_arrived`, `ch4_brineport_sealed`, `ch4_howlfen_siege_won`, `ch4_burrowdeep_arrived`, `ch4_mine_sealed`, `ch4_sunscar_arrived`, `ch4_regent_order_seen`, `ch4_dawnspire_march`, `ch4_ledger_found`, `ch4_river_east_open`, `ch4_completed`, serta `ch4_sub_{nerys,ulva,skrit,aurel}_open` dan `ch4_sub_*_active`. Akhir konten yang bisa dimainkan sekarang adalah Oakhaven Hollow setelah story 3.

**Missable.** Lima missable Chapter 4 adalah Wren, Nerys, Ulva, Skrit, dan Aurel (`missables.json`). Penguncinya (`locked_by_flag`) belum bisa menyala sebelum story 5, 12, 18, 24, dan 28 dibuat, jadi tidak ada yang bisa terkunci lebih awal. Sub-story Wren sudah dibuka story 3, tetapi Wren dan langkah `_active`-nya belum dipasang di Hollow.

## Kesulitan bos dan War Battle (berlaku sekarang)

Tabel ini menggantikan angka HP, serangan, dan hasil simulasi yang ditulis lebih awal di dokumen ini.

- Semua bos bertindak dua kali tiap ronde (`boss.turns_per_round`). Beberapa di antaranya lebih sering memakai serangan area atau punya `critical_bonus`.
- Uji bos: enam orang setingkat, perlengkapan setara toko satu kota sebelumnya, tiga Mega Medicine, tanpa Resonansi. "Pemain aktif" memakai sihir serangan dan menyembuhkan di bawah separuh HP. "Tidak selesai" berarti belum ada pertarungan yang tuntas dalam batas waktu uji.
- Uji War Battle: "bermain hati-hati" menghitung ancaman tiap petak, bertahan, dan mengepung; "asal maju" menyerang musuh terdekat.

| Pertarungan | Bos | HP | Serangan senjata | Lv / senjata | Pemain aktif | Auto Battle |
|---|---|---|---|---|---|---|
| `battle_ch4_chain_post` | Kepala Pemeriksa Wabah | 3850 | 118 | 20 / 5 | 8/10, 15-23 ronde | 0/10 |
| `battle_ch4_fenrik_duel` | Fenrik | 3900 | 109 | 21 / 6 | 6/10, 9-15 ronde | 0/10 |
| `battle_ch4_salt_vault` | Ondine Vass | 3700 | 104 | 21 / 6 | 8/10, 9-19 ronde | 0/10 |
| `battle_ch4_sunken_pool` | Alpha yang Mengamuk | 4000 | 93 | 22 / 6 | 9/10, 14-23 ronde | 0/10 |
| `battle_ch4_cannon_seat` | Mesin Penggali Soul | 5050 | 148 | 23 / 7 | 7/10, 12-20 ronde | 0/9 |
| `battle_ch4_seven_towers` | Regent Malvern Thorne | 4800 | 107 | 24 / 8 | 8/8, 12-14 ronde | 0/5 |

| Pertempuran | Tambahan kekuatan musuh | Bermain hati-hati | Asal maju |
|---|---|---|---|
| `war_ch4_eastwatch_ford` | Serang +4, pasukan x1.4 | 5/6 | 2/7 |
| `war_ch4_brineport_harbor` | Serang +1, pasukan x1.1 | 3/3 | 0/8 |
| `war_ch4_howlfen_siege` | Serang +1, pasukan x1.1 | 4/4 | 1/8 |
| `war_ch4_grey_mine_exodus` | Serang +4, pasukan x1.4 | 4/4 | 0/8 |
| `war_ch4_dawnspire_dawn` | Serang +2, pasukan x1.2 | 4/4 | 0/8 |
