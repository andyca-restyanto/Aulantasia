# Chapter 4 "Fajar di Timur Aulantasia": Alur Cerita dan Syarat Rekrut

Dokumen ini merangkum Chapter 4 **seperti yang sudah dibuat di game**: urutan 30 story, tempat dan cara memicunya, dungeon, War Battle, rekrutan wajib, dan langkah lima rekrutan missable beserta batas waktunya. Naskah lengkap dan rancangan aslinya ada di `docs/ch4_story_complete.md`; bila keduanya berbeda, yang berlaku adalah dokumen ini dan data di `data/json/`.

## 1. Garis besar

Setelah markas Aethel-Crown berdiri, Raiden menyusuri Sungai Timur bersama konvoi. Timur Aulantasia dipimpin Dewan Enam Kota, tetapi Regent Malvern Thorne memalsukan cap Margravine dan menjual kota-kotanya kepada Zepharion. Pengungsi didaftar dengan dalih "pemeriksaan wabah" lalu dikirim menjadi bahan bakar Soul Cannon. Lima tahap cerita mengikuti satu kota per tahap, masing-masing dengan dungeon, bos, dan War Battle.

| Tahap | Kota | Inti cerita | Dungeon dan bos | War Battle |
|---|---|---|---|---|
| 1 | Eastwatch Ford, Oakhaven Hollow | Tarif sungai dan tenda wabah palsu; rantai Sungai Timur | Rantai Sungai Timur (`ChainPost1-4`), Kepala Pemeriksa | `war_ch4_eastwatch_ford` |
| 2 | Brineport | Serikat Garam dan manifest kembar; botol Bulan Darah | Gudang Garam Bawah (`SaltVault1-5`), Ondine Vass | `war_ch4_brineport_harbor` |
| 3 | Howlfen | Klan Lycanthrope dibuat gila dengan Bulan Darah | Kolam Bulan Tenggelam (`SunkenPool1-5`), Alpha yang mengamuk | `war_ch4_howlfen_siege` |
| 4 | Burrowdeep | Kobold dipaksa menggali dudukan Soul Cannon | Tambang Kelabu (`GreyMine1-7`), Mesin Penggali Jiwa | `war_ch4_grey_mine_exodus` |
| 5 | Sunscar Terrace, Dawnspire Bastion | Lensa Sunscar untuk meriam; Margravine diracun | Tujuh Menara (`SevenTowers1-6`), Regent Thorne | `war_ch4_dawnspire_dawn` |

Timur hanya bisa dicapai lewat Sungai Timur. Kota-kota terbuka satu per satu di Peta Benua Timur:

| Lokasi | Terbuka sejak |
|---|---|
| Eastwatch Ford | Selalu (awal Chapter 4) |
| Oakhaven Hollow | `ch4_edda_joined` |
| Brineport | `ch4_hollow_cleared` |
| Howlfen | `ch4_brineport_sealed` |
| Burrowdeep | `ch4_howlfen_siege_won` |
| Sunscar Terrace | `ch4_mine_sealed` |
| Dawnspire Bastion | `ch4_sunscar_arrived` |

## 2. Alur story

Kolom "Pemicu" menjelaskan apa yang dilakukan pemain. Kolom "Selesai" berisi flag yang menjadi syarat story berikutnya.

### Tahap 1: Arungan dan Hutan

| Story | Pemicu | Isi | Selesai |
|---|---|---|---|
| 4.1.1 Pakta di Geladak | Otomatis setelah `ch3_ev19_preparations` (Balairung markas), di perahu konvoi `EasternConvoy.tscn` | Konvoi menyusuri Sungai Timur; Toby di kemudi bila sudah direkrut | `ch4_started` |
| 4.1.2 Palang Tarif | Otomatis saat tiba di Eastwatch Ford | Pos tarif sungai; Edda menendang palang tarif | `ch4_ford_arrived` |
| (rekrut) Edda | Bicara dengan Edda di dermaga rakit Eastwatch | Edda bergabung (spesialis markas); rakit lalu menyeberangkan rombongan ke Peta Benua Timur | `ch4_edda_joined` |
| 4.1.3 Tenda Putih | Berjalan ke tenda di `HollowRoad.tscn` (jalan masuk Hollow) | Penjaga tenda wabah menahan rombongan. Panah Wren dari pohon pinus memutus tali palang, lalu Wren melompat turun dan pergi ke hutan | `ch4_hollow_arrived`, membuka sub-story Wren |
| 4.1.4 Yang Dibayar untuk Diam | Bicara dengan Tetua Hollow | Tetua membuka palang jalan tebing di celah pagar timur Eastwatch | `ch4_hollow_council_done` |
| 4.1.5 Pos Rantai | Ujung dungeon Rantai Sungai Timur (layar 4) | Pilihan "Masuk sekarang" / "Nanti dulu", lalu bos Kepala Pemeriksa dan Buku Catatan Pemeriksa. **Batas Wren.** | `ch4_ledger_found` |
| 4.1.6 Sungai Tanpa Rantai | Kembali ke Eastwatch lewat jalan pintas | War Battle di arungan | `ch4_ford_cleared`, `ch4_hollow_cleared`, `ch4_river_east_open` |

Setelah Tahap 1, perahu markas bisa berlayar ke Sungai Timur (pilihan "Sungai Timur" di dermaga markas).

### Tahap 2: Garam dan Kabut

| Story | Pemicu | Isi | Selesai |
|---|---|---|---|
| 4.2.1 Kabut Pelabuhan | Otomatis saat masuk Brineport | Pelabuhan berkabut dan dijaga Serikat Garam | `ch4_brineport_arrived`, membuka sub-story Nerys |
| 4.2.2 Lantai Bawah Jangkar Asin | Masuk penginapan Brineport | Pengungsi bersembunyi di bawah lantai; lalu bicara dengan Marlow untuk merekrutnya | `ch4_marlow_joined` |
| 4.2.3 Sidang Serikat | Pintu gudang landmark ke `BrineportGuildHall.tscn` | Sidang Serikat Garam | `ch4_guild_heard` |
| 4.2.4 Manifest Kembar | Kantor bea di belakang balai (`BrineportCustoms.tscn`) | Dua manifest dibandingkan; pintu turun ke gudang terbuka | `ch4_manifest_compared` |
| 4.2.5 Gudang Garam Bawah | Dungeon `SaltVault1-5`: tuas pintu air di layar 2, istirahat sekali di layar 4 | Bos Ondine Vass dan botol Bulan Darah | `ch4_blood_moon_found` |
| 4.2.6 Blokade Pelabuhan | Dermaga Brineport (jalan pintas dari gudang) | Pilihan "Mulai sekarang" / "Siapkan dulu", lalu War Battle pelabuhan. **Batas Nerys.** | `ch4_brineport_sealed` (setelah `ch4_s2_06b_to_the_marsh`) |

### Tahap 3: Purnama di Rawa

| Story | Pemicu | Isi | Selesai |
|---|---|---|---|
| 4.3.1 Penjaga Rawa | Otomatis saat masuk Howlfen | Klan Lycanthrope curiga pada orang luar | `ch4_howlfen_entered`, membuka sub-story Ulva |
| 4.3.2 Lingkar Batu | Mulut lingkar batu di selatan kota | Duel Fenrik (kalah tidak menyebabkan Game Over) | `ch4_fenrik_beaten` |
| 4.3.3 Botol di Tangan Fenrik | Lanjut dari duel | Fenrik bergabung | `ch4_fenrik_joined` |
| 4.3.4 Malam Purnama | Jalan papan di barat kota | Malam purnama; kabut barat terbuka | `ch4_howlfen_full_moon` |
| 4.3.5 Kolam Bulan Tenggelam | Dungeon `SunkenPool1-5` (ke barat): tuas di layar 3, api unggun di layar 4 | Bos Alpha yang mengamuk | `ch4_moonmad_cured` |
| 4.3.6 Pengepungan Howlfen | Tepi rawa timur | Pilihan "Mulai sekarang" / "Siapkan dulu", lalu War Battle Howlfen. **Batas Ulva.** | `ch4_howlfen_siege_won` (setelah `ch4_s3_06b_pack_oath`) |

### Tahap 4: Di Bawah Tanah

| Story | Pemicu | Isi | Selesai |
|---|---|---|---|
| 4.4.1 Orang Tinggi di Gerbang | Otomatis saat masuk Burrowdeep | Kobold menahan orang luar | `ch4_burrowdeep_arrived`, membuka sub-story Skrit |
| 4.4.2 Pasar Kerikil | Bicara dengan Corvina di depan kios selatan | Corvina langsung bergabung | `ch4_corvina_joined` |
| 4.4.3 Musyawarah Lorong | Masuk balai musyawarah (`BurrowdeepMoot.tscn`) di deret utara | Musyawarah Kobold; peti 600 Potch | `ch4_burrow_moot_done` |
| 4.4.4 Dua Ribu Nama | Tambang Kelabu layar 1 (gerbang barat kota) | Penampungan pengungsi bersama Ren | `ch4_mine_entered` |
| 4.4.5 Dudukan Meriam | Tambang Kelabu layar 7: lori di layar 5, api unggun di layar 4 | Bos Mesin Penggali Jiwa; Vane kabur; rombongan pindah ke Burrowdeep | `ch4_cannon_damaged` |
| 4.4.6 Lorong Keluar | Otomatis di gerbang barat Burrowdeep, atau bicara dengan Kepala Lorong di sana | Pilihan "Mulai sekarang" / "Siapkan dulu", lalu War Battle lorong. **Batas Skrit.** Gerbang barat runtuh sejak `ch4_cannon_damaged` | `ch4_mine_sealed` (setelah `ch4_s4_06b_sealed`) |

Sejak `ch4_mine_sealed`, Brineport dan Sunscar punya dermaga yang saling menyeberang.

### Tahap 5: Fajar di Dawnspire

| Story | Pemicu | Isi | Selesai |
|---|---|---|---|
| 4.5.1 Teras Garam | Otomatis saat masuk Sunscar Terrace | Lensa terbesar Sunscar dikirim ke Dawnspire; Amara bergabung | `ch4_sunscar_arrived`, `ch4_amara_joined`, membuka sub-story Aurel |
| 4.5.2 Cap di Gerbang | Otomatis saat masuk Dawnspire | Amara mengenali cap palsu (tinta merah, bukan emas kuil) | `ch4_regent_order_seen` |
| 4.5.3 Pilihan Aldric | Bicara dengan Aldric di depan benteng selatan | Aldric lalu Percival bergabung; Key Item Perjanjian Dewan Enam Kota | `ch4_aldric_joined`, `ch4_percival_joined` |
| 4.5.4 Dewan Enam Kota | Masuk balai Dewan (`DawnspireBastionCouncil.tscn`) | Pilihan "Masuk ke rapat" / "Nanti dulu". Saksi dari tiap kota yang rekrutannya sudah bergabung bicara; Regent kabur ke Tujuh Menara. Kas Dewan 1000 Potch ada di peti pojok. **Batas Aurel.** | `ch4_dawnspire_march` |
| 4.5.5 Tujuh Menara | Dungeon `SevenTowers1-6` lewat gerbang barat Dawnspire | Teka-teki cermin (lihat catatan di bawah), kapel istirahat di layar 5, bos Regent Thorne di layar 6; Margravine Isadora ditemukan | `ch4_regent_fallen` |
| 4.5.6 Fajar di Timur | Otomatis setelah turun ke halaman Bastion | Pilihan "Mulai sekarang" / "Siapkan dulu", War Battle Dawnspire, lalu epilog | `ch4_completed` |

- **Teka-teki cermin:** prasasti hanya memberi aturannya. Jawaban layar 2: fajar, senja, siang, fajar. Jawaban layar 4: fajar, malam, siang, malam, senja. Salah atau benar baru ketahuan setelah cermin terakhir, lalu semuanya kembali ke awal bila salah. Teka-teki ini dan yang lain dibuat `tools/build_puzzles.py`.
- **Penutup:** setelah epilog tampil layar "Chapter 4 Tamat". "Lanjut Menjelajah" mengembalikan pemain ke Dawnspire dengan tujuan "Vane lari ke selatan. Sungai Selatan masih tertutup kayu hanyut." Chapter 5 belum dibuat.

### Tokoh yang wajib ikut per fase

| Fase | Berlaku | Wajib di party | Guest |
|---|---|---|---|
| Eastwatch | `ch4_started` sampai `ch4_river_east_open` | Raiden, Yumi | Cassian |
| Brineport | `ch4_brineport_arrived` sampai `ch4_brineport_sealed` | Raiden, Lyra | Cassian |
| Howlfen | `ch4_howlfen_entered` sampai `ch4_fenrik_joined` | Raiden, Bramwell | - |
| Howlfen (kawanan) | `ch4_fenrik_joined` sampai `ch4_howlfen_siege_won` | Raiden, Fenrik, Bramwell | - |
| Tambang Kelabu | `ch4_mine_entered` sampai `ch4_mine_sealed` | Raiden, Bramwell | Corvina |
| Dawnspire | `ch4_dawnspire_march` sampai `ch4_completed` | Raiden, Aldric | Percival |

## 3. Rekrutan Chapter 4

Ada 12 rekrutan baru. Tujuh wajib dan pasti bergabung lewat cerita; lima missable bisa terlewat.

| Rekrutan | Gema | Peran | Petarung | Cara bergabung |
|---|---|---|---|---|
| Edda | 15, Langit | Boatworks | Tidak | Wajib: dermaga rakit Eastwatch (4.1.2) |
| Marlow | 51, Bumi | Penjaga penginapan markas | Tidak | Wajib: penginapan Brineport (4.2.2) |
| Fenrik | 12, Langit | Training Ground | Ya (S) | Wajib: lingkar batu Howlfen (4.3.3) |
| Corvina | 52, Bumi | Penjual perlengkapan markas | Tidak | Wajib: pasar kerikil Burrowdeep (4.4.2) |
| Amara | 13, Langit | Chapel | Ya (L) | Wajib: Sunscar (4.5.1) |
| Aldric Venn | 14, Langit | Training Ground | Ya (S) | Wajib: gerbang dalam Dawnspire (4.5.3) |
| Percival Hale | 55, Bumi | Courier Post | Tidak | Wajib: gerbang dalam Dawnspire (4.5.3) |
| Wren | 48, Bumi | Archery Range | Ya (L) | **Missable**, Tahap 1 |
| Nerys | 49, Bumi | Harbor | Ya (M) | **Missable**, Tahap 2 |
| Ulva | 53, Bumi | Infirmary | Tidak | **Missable**, Tahap 3 |
| Skrit | 50, Bumi | Supply Depot | Ya (M) | **Missable**, Tahap 4 |
| Aurel | 54, Bumi | Alchemy Lab | Tidak | **Missable**, Tahap 5 |

Marlow dan Corvina bukan petarung, jadi tidak pernah masuk party.

## 4. Syarat rekrut karakter missable

### Ringkasan batas waktu

| Rekrutan | Terbuka | Tempat | Selesai bila | Terkunci saat | Titik tanpa jalan kembali |
|---|---|---|---|---|---|
| Wren | 4.1.3 (`ch4_sub_wren_open`) | Oakhaven Hollow | `ch4_sub_wren_done` | `ch4_ledger_found` | Memilih "Masuk sekarang" di Pos Rantai (4.1.5) |
| Nerys | 4.2.1 (`ch4_sub_nerys_open`) | Brineport | `ch4_sub_nerys_done` | `ch4_brineport_sealed` | Memilih "Mulai sekarang" di blokade pelabuhan (4.2.6) |
| Ulva | 4.3.1 (`ch4_sub_ulva_open`) | Howlfen | `ch4_sub_ulva_done` | `ch4_howlfen_siege_won` | Memilih "Mulai sekarang" di pengepungan Howlfen (4.3.6) |
| Skrit | 4.4.1 (`ch4_sub_skrit_open`) | Burrowdeep | `ch4_sub_skrit_done` | `ch4_mine_sealed` | Memilih "Mulai sekarang" di lorong keluar (4.4.6) |
| Aurel | 4.5.1 (`ch4_sub_aurel_open`) | Sunscar Terrace | `ch4_sub_aurel_done` | `ch4_dawnspire_march` | Memilih "Masuk ke rapat" di balai Dewan (4.5.4) |

Aturan yang sama untuk kelimanya:

- **Peringatan dulu.** Sebelum titik tanpa jalan kembali, rekan party memperingatkan bila sub-story belum selesai (Yumi untuk Wren, Lyra untuk Nerys, Fenrik untuk Ulva, Corvina untuk Skrit, Amara untuk Aurel). Sesudah itu selalu ada pilihan untuk mundur ("Nanti dulu" / "Siapkan dulu").
- **Kunci otomatis.** Kuncinya diatur `data/json/missables.json`, bukan oleh dialog. Saat flag pengunci menyala dan sub-story belum selesai, flag `_open` dan `_active` dimatikan, `ch4_sub_{nama}_locked` menyala, dan rekrutan itu tidak bisa didapat lagi.
- **Bekas yang ditinggalkan.** Tempat rekrutan yang terlewat diganti benda yang bisa diperiksa: dahan kosong, tambatan perahu yang dipotong, pondok dipalang, lorong runtuh, atau tungku dingin.
- **Selesai lebih awal aman.** Sub-story yang sudah selesai tidak terpengaruh flag pengunci.

### Wren, Busur Kayu Ek (Tahap 1)

1. **Pertemuan pertama (4.1.3).** Di jalan masuk Hollow, panah Wren memutus tali palang tenda wabah. Ia melompat turun dari pinus, bilang ayahnya dibawa "tenda itu", lalu pergi ke hutan. Sub-story terbuka (`ch4_sub_wren_open`).
2. **Bicara dengan Wren** di jalan utama Oakhaven Hollow (`ch4_sub_wren_01_treehouse`). Tali busur ayahnya disita di tenda pemeriksa dekat gerbang timur desa.
3. **Ambil tali busur dari peti di depan tenda pemeriksa** (`ch4_sub_wren_02_tent`). Dua petugas berpatroli di depannya. Bila mereka melihat Raiden, terjadi pertarungan kecil (`battle_ch4_hollow_patrol`), bukan kegagalan; patroli yang kalah tidak muncul lagi. Hasilnya Key Item `wren_bowstring` dan flag `ch4_sub_wren_active`.
4. **Kembali ke Wren** (`ch4_sub_wren_done`). Wren bergabung.

- **Batas:** sebelum memilih "Masuk sekarang" di Pos Rantai (4.1.5), yang menyalakan `ch4_ledger_found`.
- **Bila terlewat:** di tempat Wren berdiri hanya tersisa tali busur putus di dahan (`WrenTreeEmpty`), dan patroli tenda hilang.

### Nerys, Tombak Pasang Asin (Tahap 2)

1. **Terbuka di 4.2.1** saat tiba di Brineport (`ch4_sub_nerys_open`).
2. **Bicara dengan Nerys** di dermaga nelayan, sisi barat pelabuhan (`ch4_sub_nerys_01_pier`). Perahunya, si Camar, ditahan di gudang Serikat dengan alasan pajak.
3. **Periksa pintu gudang perahu** di ujung timur dermaga (`ch4_sub_nerys_02_shed`). Kuli bayaran Serikat menyerang (`battle_ch4_guild_dockhands`). Menang menyalakan `ch4_sub_nerys_dockhands_beaten`, lalu `ch4_sub_nerys_03_gull` menyalakan `ch4_sub_nerys_active`.
4. **Kembali ke Nerys** (`ch4_sub_nerys_done`). Nerys bergabung.

- **Batas:** sebelum memilih "Mulai sekarang" di blokade pelabuhan (4.2.6), yang akhirnya menyalakan `ch4_brineport_sealed`.
- **Bila terlewat:** di dermaga tersisa tali tambat si Camar yang dipotong (`NerysMooringCut`).

### Ulva, Penghitung Bulan (Tahap 3)

1. **Terbuka di 4.3.1** saat tiba di Howlfen (`ch4_sub_ulva_open`).
2. **Bicara dengan Ulva** di depan pondok jamunya, barat laut kota (`ch4_sub_ulva_01_hut`). Ia butuh daun bulan yang **tenggelam** dari tiga kolam; yang mengapung sudah mati.
3. **Ambil tiga daun tenggelam**, satu di tiap kolam, dalam urutan bebas: kolam barat laut, kolam selatan-barat, dan kolam timur lingkar batu. Di tiap kolam ada dua daun berdampingan. Daun tenggelam menyalakan `ch4_sub_ulva_leaf_{1,2,3}`, sedangkan daun mengapung hanya memberi baris "Ulva bilang jangan." Setelah ketiganya terkumpul, `ch4_sub_ulva_active` menyala.
4. **Kembali ke Ulva** (`ch4_sub_ulva_done`). Ulva bergabung.

- **Batas:** sebelum memilih "Mulai sekarang" di pengepungan Howlfen (4.3.6), yang akhirnya menyalakan `ch4_howlfen_siege_won`.
- **Bila terlewat:** pintu pondok dipalang dari luar karena klan sudah pindah (`UlvaHutBarred`).

### Skrit, Cakar Lorong Gelap (Tahap 4)

1. **Terbuka di 4.4.1** saat tiba di Burrowdeep (`ch4_sub_skrit_open`).
2. **Bicara dengan Skrit** di dekat kios timur (`ch4_sub_skrit_01_market`). Lentera ibunya jatuh di lorong sembilan.
3. **Masuk lorong sembilan** lewat pintu di mulut tambang tua, deret utara (`BurrowdeepTunnelNine.tscn`). Di ujungnya terjadi pertarungan melawan perayap lorong (`battle_ch4_tunnel_crawlers`). Menang menyalakan `ch4_sub_skrit_tunnel_cleared`, lalu `ch4_sub_skrit_02_lantern` memberi Key Item `skrit_mother_lantern` dan menyalakan `ch4_sub_skrit_active`.
4. **Kembali ke Skrit** (`ch4_sub_skrit_done`). Skrit bergabung.

- **Batas:** sebelum memilih "Mulai sekarang" di lorong keluar (4.4.6), yang akhirnya menyalakan `ch4_mine_sealed`.
- **Bila terlewat:** pintu lorong sembilan tertutup dan tersisa runtuhan dengan lentera padam di baliknya (`TunnelNineSealed`). Lorong sembilan masih bisa dimasuki selama pilihan "Siapkan dulu" di 4.4.6 belum dijawab "Mulai sekarang".

### Aurel, Kaca Matahari (Tahap 5)

1. **Terbuka di 4.5.1** saat tiba di Sunscar Terrace (`ch4_sub_aurel_open`). Di akhir adegan, Amara menyebut Aurel di tungku kaca.
2. **Bicara dengan Aurel** di tungku kaca, ujung barat teras (`ch4_sub_aurel_01_furnace`). Cetakan lensa induk ada di salah satu dari tiga peti bertanda matahari di gudang garam timur; yang asli terasa dingin.
3. **Periksa peti di gudang garam**, dekat karung garam di sisi timur. Peti tengah (`SunCrate2`, `ch4_sub_aurel_02_crate`) memberi Key Item `aurel_lens_mold` dan menyalakan `ch4_sub_aurel_active`. Dua peti lainnya hangat dan hanya berisi garam. Tidak ada pertarungan.
4. **Kembali ke Aurel** (`ch4_sub_aurel_done`). Aurel bergabung.

- **Batas:** sebelum memilih "Masuk ke rapat" di balai Dewan Dawnspire (4.5.4), yang menyalakan `ch4_dawnspire_march`.
- **Bila terlewat:** tungku kaca dingin dan Aurel sudah pergi (`FurnaceCold`).

## 5. Urutan aman untuk merekrut semuanya

1. **Tahap 1:** setelah 4.1.3 dan 4.1.4, selesaikan Wren di Hollow sebelum masuk ke Kepala Pemeriksa di Pos Rantai.
2. **Tahap 2:** setelah tiba di Brineport, selesaikan Nerys kapan saja sebelum blokade pelabuhan.
3. **Tahap 3:** kumpulkan tiga daun untuk Ulva sebelum pengepungan Howlfen. Daunnya ada di kota, bukan di dungeon.
4. **Tahap 4:** masuk lorong sembilan untuk Skrit sebelum Tambang Kelabu, atau saat pilihan "Siapkan dulu" muncul di 4.4.6.
5. **Tahap 5:** selesaikan Aurel di Sunscar sebelum berangkat ke Dawnspire. Bila sudah di Dawnspire, pilih "Nanti dulu" di balai Dewan, lalu kembali ke Sunscar lewat Peta Benua Timur.

## 6. Pemeriksaan

- `python tools/audit_ch4_story.py` memeriksa flag yang dibaca tetapi belum dinyalakan, `dialogue_id` dan tujuan pintu di scene, spawn, dan kelima missable.
- Kunci dan flag missable: `data/json/missables.json`. Letak rekrutan, peti, dan pintu: data `story` per kota di `tools/build_ch4_towns.py`.

## Cabang dungeon (opsional)

Tiap dungeon punya delapan layar tambahan dalam dua cabang. Tidak ada yang wajib, dan tidak ada yang melewati bos.

| Dungeon | Pintu masuk cabang | Tuas jalan pintas | Keluar ke kota |
|---|---|---|---|
| Rantai Sungai Timur | Dinding utara layar 2 dan 3 | Kerekan di Jalur Pintu Air 4 | Rumah pompa Eastwatch |
| Gudang Garam Bawah | Dinding utara layar 2 dan 3 | Tuas pintu baja di Bungker Mesiu 4 | Palka di lorong pelabuhan Brineport |
| Kolam Bulan Tenggelam | Dinding utara layar 2 dan 3 | Batu cermin di Kuil Pantulan 4 | Gerbang utara Howlfen |
| Tambang Kelabu | Dinding utara layar 2 dan 4 | Katup uap di Rel Lori Kobold 3 | Palka teras tambang Burrowdeep, tertutup setelah tambang runtuh |
| Tujuh Menara | Dinding utara layar 3 dan 4 | Roda gerbang di Sayap Arsenal 3 | Pintu pelataran dalam Dawnspire |

Pintu kota ada di layar 4 cabang B dan harus dibuka dari dalam dulu; setelah itu bisa dipakai masuk dan keluar. Peti Tambang Kelabu harus diambil sebelum tambangnya ditutup.

## Cerita kota (opsional)

Satu cerita di tiap kota, dimulai dengan berbicara kepada pemberinya. Tidak ada yang bisa terlewat, dan tidak ada yang menjadi syarat cerita utama atau rekrutan.

| Kota | Cerita | Terbuka sejak | Pemberi cerita | Langkah |
|---|---|---|---|---|
| Eastwatch Ford | Gema di Balik Bendungan | `ch4_ford_cleared` | Warga Arungan | Baca papan di gerobak timur, tarik tali atas lalu tali tengah di bendungan tepi sungai, bawa arsip pulang |
| Oakhaven Hollow | Benih Lumbung Musim Hujan | `ch4_hollow_cleared` dan `ch4_marlow_joined` | Tetua Hollow | Tiga karung benih, urutan bebas; yang di batang tumbang dijaga dua orang-orangan sawah |
| Brineport | Lentera Kapal Tanpa Bendera | `ch4_brineport_sealed` | Buruh Dermaga | Lentera barat dermaga, tanda "dua pendek, satu panjang" di peti timur, lawan penyelundup |
| Howlfen | Lagu Kabut untuk Anak-Anak Klan | `ch4_howlfen_siege_won` | Tetua Fenris | Sentuh batu kabut (barat), bulan (tengah), air (timur); salah urut mengulang |
| Burrowdeep | Cetak Biru Rel Terdalam | `ch4_mine_sealed` | Skitter | Tiga potong gambar, urutan bebas; yang di kios timur dijaga dua mandor bayaran |
| Sunscar Terrace | Cermin Suar di Puncak Angin | `ch4_amara_joined` | Pekerja Kolam Garam | Dua patokan, lalu putar lensa di kincir ke tenggara, miring dua garis |
| Dawnspire Bastion | Nama-Nama di Dinding Fajar | `ch4_completed` | Pelayan Bastion | Tiga daftar nama, urutan bebas, lalu piagam di dinding pelataran tenggara |

Ucapan para wakil kota di Dawnspire berubah menurut cerita kota mana saja yang sudah diselesaikan.
