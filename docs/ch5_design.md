# Chapter 5: Palu dan Panen di Selatan Aulantasia

Dokumen desain. Status: **semua tahap (0 sampai 8, dari sambungan Chapter 4 sampai Ravenholt) sudah dibuat**. Di akhir chapter pemain memilih satu dari dua jalur cerita, dan salah satunya berujung sad ending (`docs/ch5_ch6_branches.md`).

Chapter 1-4 tidak diubah, kecuali tiga sambungan yang memang sudah disiapkan: layar akhir Chapter 4 diganti perjalanan langsung, `ch5_river_south_open` akhirnya dinyalakan, dan penjaga toko di markas mendapat penerus.

## 1. Inti cerita

Vane lari ke selatan setelah meriamnya pincang di Tambang Kelabu. Di Selatan ia mencari bagian terakhir Soul Cannon: **ruang isi**, tempat meriam itu diisi. Vespera sudah memberi petunjuknya di Chapter 3: meriam itu bisa dimatikan "bukan di larasnya, tapi di tempat dia diisi". Ruang isi hanya bisa dipahat oleh Dwarf.

Berbeda dengan Timur, di sini Zepharion menyerang terang-terangan. Desa yang menolak menyerahkan panen dibakar. Raiden datang untuk mengejar Vane, tetapi yang ia temukan adalah desa-desa yang melawan sendiri-sendiri. Dari sinilah **Pasukan Pembebasan** lahir: petani, nelayan, pengembara gurun, dan Dwarf yang berdiri dalam satu barisan.

**Tema:** janji. Dwarf terikat janji yang salah, tuan tanah menjual janji, dan Raiden harus membuat janji yang sanggup ia tepati.

### Konflik politik

| Konflik | Asal | Perkembangan di Chapter 5 |
|---|---|---|
| Dewan Bangsawan Zepharion meracuni Raja | Kedai Oakhaven (Ch 1), buku hitam Corvus (Ch 3) | Varek, pengawal utusan yang hilang di Oakhaven, membawa resep obatnya |
| Vane melawan Dewan Bangsawan | Baru terlihat | Dewan tidak percaya lagi pada Vane dan mengirim Marsekal Oriane Drace. Keduanya berebut hasil perang |
| Sisa kaki tangan Corvus di Central | Ch 3 | Komandan perbatasan menutup jalan supaya Central tidak tahu Selatan sudah diserang |
| **Baru: Perjanjian Palu** | Selatan | Dwarf berjanji seratus tahun memasok baja. Zepharion memakai janji itu untuk memesan ruang isi, dan klan Dwarf pecah dua |
| **Baru: Liga Tuan Tanah** | Selatan | Pemilik ladang menjual panen dan nama petani yang menolak |
| **Baru: siapa memimpin Pasukan Pembebasan** | Markas | Barat, Central, Timur, dan Selatan sama-sama mengirim pasukan, dan masing-masing ingin memegang perintah |

### Kebohongan yang dibuka di tiap kota

| Kota | Yang dikira orang | Yang sebenarnya |
|---|---|---|
| Meridian Gate | Sungai mampet karena banjir | Kayunya ditebang dan disusun orang |
| Amberfield | Ladang dibakar bandit | Liga Tuan Tanah menunjuk ladang mana yang dibakar |
| Willowmere | Dwarf meracuni danau | Racunnya dari pengolahan Rune-Ore Zepharion di hulu |
| Dustmarch | Batu Jalan cuma dongeng | Malakor ingin memindahkan meriam lewat Batu Jalan dalam satu malam |
| Cinderhold | Dwarf memihak Zepharion | Mereka terikat Perjanjian Palu dan tidak tahu gunanya pesanan itu |
| Deepanvil | Ruang isi itu tungku pemurnian | Isinya manusia, dan Thane Morgrund tahu |
| Palmreach | Kapal hitam membawa gandum | Kapal itu membawa ruang isi yang sudah jadi ke Utara |
| Ravenholt | Meriam itu cuma butuh laras, lensa, dan ruang isi | Penyulutnya Rune Purba. Itu sebabnya Vane selalu mau Raiden hidup-hidup |

## 2. Geografi

- **Pintu masuk:** hanya lewat kota perbatasan **Meridian Gate** di ujung bawah Central. Dicapai lewat jalan darat dari Peta Central, lalu juga lewat Sungai Selatan setelah bendungan kayu dibersihkan (`ch5_river_south_open`). Tidak ada jalan darat lain ke Selatan.
- **Peta Benua Selatan:** `SouthernMap.tscn` (`map_id` `southern_map`), World Map keempat, dibuat dengan pola yang sama seperti `tools/build_eastern_map.py`. Di layar World Map letaknya di bawah Central.
- Semua `map_id` berawalan `southern_`. Scene di `scenes/world/chapter5/`. Perlu preset eksplorasi `southern_city` dan pola `southern_*` di `exploration.json`.

| No | Kota | `map_id` | Penghuni | Ciri | Fasilitas | Terbuka sejak |
|---|---|---|---|---|---|---|
| 1 | Meridian Gate (perbatasan) | `southern_gate` | Manusia dari Central dan Selatan | Dua gerbang berhadapan, pasar pengungsi di tengah, dermaga sungai | Penginapan, toko barang, bengkel | `ch5_started` |
| 2 | Amberfield | `southern_amberfield` | Petani | Ladang gandum emas, kincir, separuh desa hangus | Penginapan, toko barang | `ch5_gate_cleared` |
| 3 | Willowmere | `southern_willowmere` | Nelayan danau | Rumah panggung di danau, pohon willow raksasa | Penginapan, toko barang, toko Rune | `ch5_amberfield_cleared` |
| 4 | Dustmarch | `southern_dustmarch` | Pengembara gurun | Tenda warna-warni, sumur dalam, lingkaran Batu Jalan | Penginapan, semua toko | `ch5_willowmere_cleared` |
| 5 | Cinderhold | `southern_cinderhold` | Dwarf | Kota bengkel di lereng gunung api, sungai lava | Penginapan, toko perlengkapan, bengkel | `ch5_dustmarch_cleared` |
| 6 | Deepanvil | `southern_deepanvil` | Dwarf | Ibu kota Dwarf di dalam gunung, jembatan batu, lift rantai | Penginapan, semua toko, bengkel | `ch5_cinderhold_cleared` |
| 7 | Palmreach | `southern_palmreach` | Pelaut dan pedagang | Teluk hangat, pohon palem, galangan kapal | Penginapan, semua toko | `ch5_deepanvil_cleared` |
| 8 | Ravenholt | `southern_ravenholt` | Campuran, diduduki Zepharion | Kota benteng di bukit, bekas ibu kota Selatan | Penginapan, semua toko, bengkel | `ch5_palmreach_cleared` |

Standar tiap kota mengikuti kota Timur: sekitar 58 x 36,5 unit, tiga jalan sejajar, deret fasilitas, lima rumah yang bisa dimasuki, dan warga acak.

## 3. Ras baru: Dwarf

| Hal | Isi |
|---|---|
| Tempat tinggal | Cinderhold dan Deepanvil. Kedua kota itu hanya dihuni Dwarf, seperti Howlfen untuk Lycanthrope dan Burrowdeep untuk Kobold |
| Tubuh | Pendek, berbahu lebar, berambut tebal dan dikepang. Lebih tinggi sedikit dari Kobold |
| Watak | Keras kepala dan jujur. Janji ditulis di batu, bukan di kertas |
| Pemerintahan | Tiap klan dipimpin seorang Thane. Keputusan besar diambil di Meja Palu: tiap Thane memukul meja sekali untuk setuju |
| Cara bicara | Kalimat pendek dan mantap, memakai "aku/kau" dan "tidak". Suka menimbang: "Janji itu berat. Kau kuat mengangkatnya?" |
| Hubungan dengan Kobold | Pernah berebut lorong. Dwarf bilang Kobold mencuri lorong, Kobold bilang lorongnya disewa dan belum dibayar. Jadi bahan bercanda, bukan permusuhan |
| Beda dengan Stonehand | Stonehand manusia. Ia belajar menempa dari Dwarf dan masih berutang satu palu di Cinderhold |

## 4. Rekrutan: 15 karakter

Nomor Gema melanjutkan yang sudah ada (Langit 15, Bumi 55). Setelah Chapter 5 lengkap: 20 Gema Langit dan 29 Gema Bumi, **49 dari 99**.

> **Akibatnya:** markas tetap Level 3 sampai akhir chapter (Level 4 butuh 51), dan sihir Level 3 Sovereign Crest Rune (60 Gema) baru terbuka di Chapter 6. Jangan menulis adegan yang mengandaikan keduanya.

### Petarung (7)

| ID | Nama | Ras | Gema | Senjata | Peran | Rekrut |
|---|---|---|---|---|---|---|
| `char_ch5_hesta` | Hesta | Manusia | 16, Langit: Sabit Panen Terakhir | `M` sabit panjang | Fighter seimbang, pemimpin penjaga ladang | Amberfield, wajib |
| `char_ch5_hargrim` | Hargrim | Dwarf | 17, Langit: Palu Penepat Janji | `S` palu perang | Tank, HP dan DEF tertinggi, SPD rendah | Deepanvil, wajib |
| `char_ch5_varek` | Varek | Manusia | 18, Langit: Pedang Tanpa Bendera | `S` pedang | Knight cepat, bekas rekan Kael | Ravenholt, wajib |
| `char_ch5_odalys` | Odalys | Manusia | 58, Bumi: Hujan di Atas Danau | `L` tongkat willow | Penyihir air, serangan dan penyembuhan | Willowmere, **bisa terlewat** |
| `char_ch5_zahra` | Zahra | Manusia | 60, Bumi: Dua Bilah Angin Gurun | `S` pedang kembar | Fighter cepat, kritikal tinggi | Dustmarch, **bisa terlewat** |
| `char_ch5_sigrun` | Sigrun | Dwarf | 62, Bumi: Panah Besi Cinderhold | `L` busur silang | Pemanah berat, SKL tinggi | Cinderhold, **bisa terlewat** |
| `char_ch5_rafe` | Rafe | Manusia | 64, Bumi: Kail Teluk Hangat | `M` tombak kail | Fighter, bekas perompak | Palmreach, wajib |

### Spesialis markas (8, `"combatant": false`)

| ID | Nama | Ras | Gema | Tugas di markas | Rekrut |
|---|---|---|---|---|---|
| `char_ch5_ines` | Ines Sorrel | Manusia | 20, Langit: Garis Seluruh Benua | **Ahli peta.** Memberi Key Item Atlas Aulantasia, berbagi Kamar Peta dengan Lyra | Meridian Gate, wajib |
| `char_ch5_nahla` | Nahla | Manusia | 19, Langit: Penjaga Batu Jalan | **Ahli teleportasi.** Memberi Key Item Batu Pulang dan mengantar ke kota lain | Dustmarch, wajib |
| `char_ch5_pippa` | Pippa | Manusia | 56, Bumi: Tas Serba Ada | **Penjaga toko item**, menggantikan Pak Wessel | Meridian Gate, wajib |
| `char_ch5_dagna` | Dagna | Dwarf | 61, Bumi: Pahat Bisikan Batu | **Penjaga toko Rune**, menggantikan petugas toko Rune | Cinderhold, wajib |
| `char_ch5_oswin` | Oswin | Manusia | 57, Bumi: Benih di Saku | **Petani.** Menanam di Taman Halaman | Amberfield, wajib |
| `char_ch5_gimble` | Gimble | Dwarf | 63, Bumi: Rantai Naik Turun | **Pembuat lift.** Pindah lantai kastil dari satu tempat | Deepanvil, wajib |
| `char_ch5_linnea` | Linnea | Manusia | 59, Bumi: Buku Seribu Taring | **Pencatat monster.** Membuka buku monster | Willowmere, wajib |
| `char_ch5_jossa` | Jossa | Manusia | 65, Bumi: Kuali Teluk | **Juru masak.** Hidangan sebelum berangkat | Palmreach, **bisa terlewat** |

Lima peran yang diminta (petani, toko item, toko Rune, ahli peta, ahli teleportasi) semuanya wajib, jadi fiturnya tidak pernah hilang karena pemain melewatkan sesuatu. Tidak ada petarung yang berjualan, sesuai `CastleRules.can_run_service()`.

### Yang bisa terlewat

| Rekrutan | Sub-story | Terkunci saat |
|---|---|---|
| Odalys | 5.3.5 | Bos Willowmere kalah (`ch5_s3_07_done`) |
| Zahra | 5.4.5 | Malakor kalah (`ch5_s4_07_done`) |
| Sigrun | 5.5.5 | Bos Cinderhold kalah (`ch5_s5_07_done`) |
| Jossa | 5.7.5 | Bos Palmreach kalah (`ch5_s7_07_done`) |

Semuanya didaftarkan di `missables.json`. Sebelum tiap titik kunci ada pilihan "Nanti dulu", dan seorang anggota party menyebut nama orang yang masih menunggu.

### Resonansi baru

| ID | Nama | Anggota | Alasan |
|---|---|---|---|
| `unite_hargrim_sigrun` | Palu dan Anak Panah | Hargrim, Sigrun | Dua klan Dwarf yang berseberangan, lalu satu barisan |
| `unite_kael_varek` | Sumpah yang Sama | Kael, Varek | Sama-sama bersumpah untuk Raja, bukan untuk Dewan |
| `unite_hesta_dorian` | Penjaga Panen | Hesta, Dorian | Dua penjaga lumbung dari dua wilayah |

## 5. Sistem baru

### Atlas Aulantasia (dari Ines)

- Key Item `world_atlas`, `use_action` `open_world_map`: membuka `WorldMapUI` dari tas, di mana saja.
- Tombol "World Map" di menu jeda **tetap ada** supaya Chapter 1-4 tidak berubah. Atlas menambahkan yang belum ada di sana: wilayah Selatan, letak dungeon, dan jumlah peti yang belum dibuka di tiap tempat.
- Diberikan di 5.1.4, sebelum pemain masuk Peta Benua Selatan. Tanpa Atlas, Selatan tetap tertutup kertas.

### Batu Pulang dan perjalanan dari markas (dari Nahla)

| Arah | Cara | Aturan |
|---|---|---|
| Mana saja ke markas | Key Item `waystone_shard` dari tas (`use_action` `return_to_hq`), lalu konfirmasi | Pemain tiba di depan batu induk, halaman markas |
| Markas ke kota | **Harus berbicara dengan Nahla** di markas, lalu memilih kota | Hanya kota yang sudah pernah dimasuki dan sedang terbuka |

- Batu Pulang tidak bisa dipakai saat dialog, saat bertarung, dan selama adegan pelarian. Peta atau fase yang melarangnya ditandai di data (`blocks_return`), dan pesannya menyebut alasannya.
- Di dungeon boleh dipakai. Itu jalan keluar yang aman, tetapi pemain mengulang dari pintu dungeon.
- Daftar kota memakai `world_view.json` yang sudah mencatat tempat yang dijelajahi, dikurangi kota yang tertutup oleh cerita (mis. Misstown dan Vaelen setelah jatuh).
- Teleport tidak pernah melewati cerita: kota yang belum terbuka tidak muncul, dan `story_party.json` tetap berlaku.
- Nahla dan batu induknya ada di **halaman markas** (`Waystone Circle`, terbuka sejak Level 1), bukan di ruang bawah tanah seperti rancangan awal. Ruang bawah tanah baru terbuka di Level 3, jadi pemain dengan sedikit rekrutan bisa tidak menemukannya; dengan satu tempat tetap, ia juga tidak perlu berpindah.
- Kota Barat yang jatuh di Chapter 2 (Misstown, Vaelen, Aethelgard, Sylvanveil) tidak didaftarkan. Tujuan lain: Selatan 4, Timur 7, Central 5, Barat 2, Utara 3.

### Spesialis lain

| Fitur | Aturan |
|---|---|
| Kebun Oswin (`courtyard_garden`) | Pilih satu dari tiga benih. Panen setelah bermalam dua kali, hasilnya obat dan bahan masakan. Tidak menghasilkan Potch supaya ekonomi tidak rusak |
| Toko Pippa dan Dagna | Memakai `successor` di `shops.json`, sama seperti Marlow dan Corvina. Toko kota tetap dijaga orangnya sendiri |
| Lift Gimble | Memilih lantai kastil yang sudah terbuka dari Lantai 1 |
| Buku monster Linnea | Daftar monster yang pernah dikalahkan: statistik, jatuhan, dan tempatnya |
| Dapur Jossa | Satu hidangan tiap bermalam: tambahan kecil untuk satu statistik sampai menginap berikutnya |

## 6. Alur cerita: 9 story di tiap kota

**Cara membaca.** Nomor `5.{kota}.{story}` sama dengan ID dialog `ch5_s{kota}_{story}_{nama}`, dan flag selesainya `ch5_s{kota}_{story}_done`. **U** = cerita utama (wajib), **S** = cerita sampingan (opsional). Tiap kota punya 6 U dan 3 S, jadi totalnya 48 story utama dan 24 sampingan. Story ketujuh selalu dungeon dan bosnya. Story kesembilan menutup kota dan membuka kota berikutnya.

Story S tidak pernah menjadi syarat story U. Story S kedelapan terbuka setelah bos kalah dan tidak bisa terlewat.

### Pembuka: 5.0 Kabar dari Selatan (`ch5_s0_01_southern_call`)

Balairung markas. Halden membawa seorang pedagang yang lolos dari Selatan: jalan ditutup, sungai mampet, dan malam hari langit selatan merah. Cassian menandai Meridian Gate di peta. Menyalakan `ch5_started`, dan adegan akhir Chapter 4 langsung bersambung ke sini.

### Kota 1: Meridian Gate

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.1.1 | `ch5_s1_01_two_gates` | U | Dua Gerbang | Gerbang selatan ditutup. Pengungsi menggedor dari luar, dan Komandan Brusk bilang itu cuma badai |
| 5.1.2 | `ch5_s1_02_market_between` | U | Pasar di Tengah | Pippa berjualan dari tas untuk pengungsi yang terjebak. Ia bercerita soal kapak yang terdengar tiap malam |
| 5.1.3 | `ch5_s1_03_lost_luggage` | S | Tas yang Tertukar | Tiga keluarga pengungsi memegang tas yang salah. Cocokkan isinya dengan cerita pemiliknya |
| 5.1.4 | `ch5_s1_04_ines_atlas` | U | Peta yang Disita | Ines ditahan karena menggambar sungai yang tidak mampet. Bebaskan dia; ia bergabung dan memberi **Atlas Aulantasia** |
| 5.1.5 | `ch5_s1_05_night_watch` | S | Jaga Malam | Penjaga muda ingin membuka gerbang, tetapi takut sendirian. Kumpulkan tiga temannya |
| 5.1.6 | `ch5_s1_06_fresh_cut` | U | Bekas Kapak | Peta Ines membuktikan kayunya ditebang orang. Brusk lari ke bendungan dan membawa kunci gerbang |
| 5.1.7 | `ch5_s1_07_driftwood_dam` | U | Bendungan Kayu Hanyut | **Dungeon dan bos Komandan Brusk.** Sungai Selatan mengalir lagi (`ch5_river_south_open`) |
| 5.1.8 | `ch5_s1_08_first_boat` | S | Perahu Pertama | Antar perahu pertama ke markas bersama Toby atau Edda, siapa pun yang sudah direkrut |
| 5.1.9 | `ch5_s1_09_gate_opens` | U | Gerbang Terbuka | Pengungsi masuk. Pippa bergabung. Langit di atas Amberfield merah (`ch5_gate_cleared`) |

### Kota 2: Amberfield

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.2.1 | `ch5_s2_01_burning_rows` | U | Ladang Terbakar | Party menolong warga memadamkan api. Anehnya, ladang tuan tanah di sebelahnya utuh |
| 5.2.2 | `ch5_s2_02_hesta_line` | U | Barisan Sabit | Hesta memimpin dua puluh petani. Ia menolak bantuan: "Yang datang menolong biasanya ikut makan" |
| 5.2.3 | `ch5_s2_03_scarecrow_letters` | S | Surat Orang-Orangan | Petani saling mengirim pesan lewat orang-orangan sawah. Baca tiga pesan dan temukan anak yang bersembunyi |
| 5.2.4 | `ch5_s2_04_oswin_seeds` | U | Benih di Saku | Oswin menyimpan benih terakhir desa. Selamatkan dia dari lumbung, lalu ia menunjukkan catatan panen yang dipalsukan |
| 5.2.5 | `ch5_s2_05_mill_heart` | S | Kincir yang Berhenti | Perbaiki kincir desa supaya pompa airnya jalan lagi |
| 5.2.6 | `ch5_s2_06_landowner_dinner` | U | Makan Malam Tuan Tanah | Cassian menyusup ke jamuan Liga. Baron Crane membacakan daftar ladang yang "boleh dibakar" |
| 5.2.7 | `ch5_s2_07_sealed_granary` | U | Lumbung Bawah Tanah | **Dungeon dan bos Penuai Besi**, mesin panen yang dijalankan Baron Crane |
| 5.2.8 | `ch5_s2_08_names_on_sacks` | S | Nama di Karung | Kembalikan gandum yang dicuri ke lima rumah menurut nama di karungnya |
| 5.2.9 | `ch5_s2_09_harvest_stand` | U | Panen Terakhir | **War Battle** mempertahankan desa. Hesta dan Oswin bergabung; petani menyebut diri mereka Pasukan Pembebasan (`ch5_amberfield_cleared`) |

### Kota 3: Willowmere

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.3.1 | `ch5_s3_01_silent_lake` | U | Danau yang Diam | Ikan mati mengapung. Warga menyiapkan obor untuk menyerang Dwarf di hulu |
| 5.3.2 | `ch5_s3_02_teacher_maelis` | U | Guru di Rumah Panggung | Maelis, guru desa, menahan warga supaya tidak berperang. Ia tahu terlalu banyak soal Zepharion |
| 5.3.3 | `ch5_s3_03_linnea_book` | S | Buku yang Tenggelam | Buku monster Linnea jatuh ke danau. Ikuti jejak basahnya dan ambil kembali. Bila dilewati, Linnea menemukannya sendiri setelah danau jernih |
| 5.3.4 | `ch5_s3_04_upstream_barrels` | U | Tong di Hulu | Tong limbahnya bercap Zepharion, bukan Dwarf. Mira mengenali bau Rune-Ore |
| 5.3.5 | `ch5_s3_05_odalys_rain` | S | Hujan yang Ditahan | Odalys menahan racun dengan sihir sejak sepuluh hari lalu dan hampir roboh. Gantikan tugasnya. **Odalys bergabung** |
| 5.3.6 | `ch5_s3_06_torches_down` | U | Turunkan Obor | Raiden menunjukkan tong itu di depan warga. Pilihannya menentukan siapa yang ikut membantu, bukan hasil akhirnya |
| 5.3.7 | `ch5_s3_07_willow_roots` | U | Akar Willow Tua | **Dungeon dan bos Induk Akar Busuk.** Sumber racunnya ditutup |
| 5.3.8 | `ch5_s3_08_paper_boats` | S | Perahu Kertas | Anak-anak ingin menulis nama yang hilang di perahu kertas. Kumpulkan lima nama |
| 5.3.9 | `ch5_s3_09_clear_water` | U | Air Jernih | Danau pulih dan **Linnea bergabung**. Maelis menitip surat untuk Dustmarch dan menolak wajahnya digambar Lyra (`ch5_willowmere_cleared`) |

### Kota 4: Dustmarch

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.4.1 | `ch5_s4_01_tents_in_wind` | U | Tenda di Tengah Angin | Kafilah menutup sumur untuk orang asing. Ada orang berjubah perak bertanya soal batu tua |
| 5.4.2 | `ch5_s4_02_well_price` | U | Harga Seember Air | Menangkan kepercayaan kepala kafilah dengan membawa pulang unta yang hilang di badai |
| 5.4.3 | `ch5_s4_03_star_road` | S | Jalan Bintang | Ikuti tiga rasi bintang untuk menemukan sumur lama |
| 5.4.4 | `ch5_s4_04_nahla_stones` | U | Penjaga Batu Jalan | Nahla menunjukkan Batu Jalan menyala saat segel Raiden mendekat. Batu itu dulu menghubungkan semua kota dengan Aethel-Crown |
| 5.4.5 | `ch5_s4_05_zahra_duel` | S | Dua Bilah | Zahra mencari orang berjubah perak yang membakar kafilahnya. Lacak dia bersama Zahra sebelum bertemu Malakor. **Zahra bergabung** |
| 5.4.6 | `ch5_s4_06_silver_cloak` | U | Jubah Perak | Malakor menawar: serahkan segel, dan ia berhenti memakai orang sebagai bahan bakar. Raiden menolak |
| 5.4.7 | `ch5_s4_07_waystone_ruins` | U | Reruntuhan Batu Jalan | **Dungeon dan bos Inkuisitor Malakor.** Ia kalah dan ditangkap. Benang ceritanya sejak Chapter 1 selesai di sini |
| 5.4.8 | `ch5_s4_08_malakor_cell` | S | Setengah Lambang | Bicara dengan Malakor di tahanan. Ia menyebut penyulut meriam tanpa menjelaskannya |
| 5.4.9 | `ch5_s4_09_road_home` | U | Jalan Pulang | Nahla bergabung dan memberi **Batu Pulang**. Perjalanan pertamanya langsung ke markas (`ch5_dustmarch_cleared`) |

### Kota 5: Cinderhold

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.5.1 | `ch5_s5_01_cold_forges` | U | Tungku Dingin | Bengkel Dwarf mogok. Mereka tidak suka orang luar, apalagi yang membawa utang Stonehand |
| 5.5.2 | `ch5_s5_02_hammer_pact` | U | Perjanjian Palu | Dagna membacakan batu perjanjian: seratus tahun baja, tanpa bertanya. Tinggal tiga tahun lagi |
| 5.5.3 | `ch5_s5_03_stonehand_debt` | S | Utang Satu Palu | Bayar utang lama Stonehand. Pemiliknya cuma ingin tahu kenapa ia tidak pernah pamit |
| 5.5.4 | `ch5_s5_04_strike_line` | U | Garis Mogok | Pasukan Marsekal Drace mengancam menyandera keluarga pemogok. Sembunyikan mereka lewat lorong pendingin |
| 5.5.5 | `ch5_s5_05_sigrun_shot` | S | Tiga Anak Panah | Sigrun ditugasi klannya menembak pemimpin mogok, yaitu kakaknya sendiri. Cegah dia dari atap. **Sigrun bergabung** |
| 5.5.6 | `ch5_s5_06_last_order` | U | Pesanan Terakhir | Gambar pesanannya cocok dengan gambar rancangan Soul Cannon milik Darian: ini ruang isi |
| 5.5.7 | `ch5_s5_07_first_furnace` | U | Tungku Purba | **Dungeon dan bos Penjaga Bara.** Cetakan ruang isi dihancurkan |
| 5.5.8 | `ch5_s5_08_lava_bell` | S | Lonceng Lava | Nyalakan lagi lonceng kerja kota dengan mengatur tiga pintu lava |
| 5.5.9 | `ch5_s5_09_forge_siege` | U | Palu untuk Diri Sendiri | **War Battle** di jembatan lava. Dagna bergabung. Satu ruang isi ternyata sudah jadi di Deepanvil (`ch5_cinderhold_cleared`) |

### Kota 6: Deepanvil

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.6.1 | `ch5_s6_01_under_mountain` | U | Di Bawah Gunung | Gimble menurunkan party dengan lift yang "hampir selalu berhenti". Thane Morgrund menyambut terlalu ramah |
| 5.6.2 | `ch5_s6_02_hammer_table` | U | Meja Palu | Sidang tujuh Thane. Tiga setuju membatalkan perjanjian, tiga menolak. Kursi ketujuh milik Hargrim, yang diasingkan |
| 5.6.3 | `ch5_s6_03_kobold_lease` | S | Sewa Lorong | Kobold menagih sewa lorong dua ratus tahun. Jadi penengah; hasilnya jalan dagang ke Burrowdeep |
| 5.6.4 | `ch5_s6_04_hargrim_exile` | U | Penjaga Lorong Kosong | Hargrim menjaga lorong runtuh sendirian karena pernah berjanji pada yang mati di sana. **Hargrim bergabung** |
| 5.6.5 | `ch5_s6_05_stone_songs` | S | Lagu Batu | Lengkapi lagu kerja Dwarf dari empat dinding. Lagunya menyimpan peringatan soal Batu Jalan |
| 5.6.6 | `ch5_s6_06_weight_of_word` | U | Berat Sebuah Janji | Hargrim membuktikan Morgrund tahu isi ruang itu manusia. Janji yang dibuat dengan bohong tidak punya berat |
| 5.6.7 | `ch5_s6_07_thousand_hammers` | U | Lorong Seribu Palu | **Dungeon dan bos Thane Morgrund** dalam baju uap. Ruang isinya sudah dikirim ke pelabuhan |
| 5.6.8 | `ch5_s6_08_new_stone` | S | Batu Baru | Tulis perjanjian baru di batu. Pemain memilih satu dari tiga kalimat pembukanya |
| 5.6.9 | `ch5_s6_09_seven_strikes` | U | Tujuh Pukulan | Tujuh Thane memukul meja untuk Pasukan Pembebasan. Gimble bergabung (`ch5_deepanvil_cleared`) |

### Kota 7: Palmreach

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.7.1 | `ch5_s7_01_black_sails` | U | Layar Hitam di Teluk | Enam kapal Laksamana Drusk mengunci teluk. Satu kapal duduk terlalu rendah di air |
| 5.7.2 | `ch5_s7_02_rafe_wager` | U | Taruhan Rafe | Rafe, bekas perompak, tahu jalan masuk ke galangan. Ia mau membantu bila kapalnya kembali |
| 5.7.3 | `ch5_s7_03_lighthouse` | S | Mercusuar Padam | Nyalakan mercusuar supaya nelayan bisa pulang |
| 5.7.4 | `ch5_s7_04_four_flags` | U | Empat Bendera | Wakil Barat, Central, Timur, dan Selatan bertengkar soal siapa yang memimpin. Maelis menengahi, dan Kael mengenali cincinnya |
| 5.7.5 | `ch5_s7_05_jossa_pot` | S | Kuali Terakhir | Dapur Jossa memberi makan pengungsi dan prajurit kabur. Carikan tiga bahan sebelum kapal datang. **Jossa bergabung** |
| 5.7.6 | `ch5_s7_06_princess_name` | U | Nama yang Disembunyikan | Maelis mengaku putri Raja Zepharion. Ia kabur setelah pencicip makanan Raja mati |
| 5.7.7 | `ch5_s7_07_coral_shipyard` | U | Galangan Karang | **Dungeon dan bos Laksamana Drusk.** Ruang isi sudah berpindah ke Ravenholt |
| 5.7.8 | `ch5_s7_08_rafe_crew` | S | Awak Lama | Kumpulkan lagi awak Rafe. Salah satunya pernah berlayar dengan Vesper |
| 5.7.9 | `ch5_s7_09_liberation_charter` | U | Piagam Pembebasan | **War Battle** di teluk, lalu keempat wilayah menandatangani piagam. Isinya satu pasal: tidak ada yang pulang sebelum semua bisa pulang. Rafe bergabung (`ch5_palmreach_cleared`) |

### Kota 8: Ravenholt

| No | ID | Jenis | Judul | Isi |
|---|---|---|---|---|
| 5.8.1 | `ch5_s8_01_occupied_city` | U | Kota yang Diduduki | Party menyusup lewat karavan gandum. Warga berjalan menunduk, dan ada jam malam |
| 5.8.2 | `ch5_s8_02_marshal_and_general` | U | Marsekal dan Jenderal | Raiden mendengar Drace dan Vane bertengkar. Drace mau hasil panen, Vane mau meriamnya menyala |
| 5.8.3 | `ch5_s8_03_hidden_school` | S | Sekolah di Loteng | Murid Maelis bersembunyi di tiga loteng. Antar buku mereka tanpa ketahuan patroli |
| 5.8.4 | `ch5_s8_04_varek_choice` | U | Pedang Tanpa Bendera | Varek menjaga penjara. Dulu ia mengawal utusan yang hilang di Oakhaven. Kael memintanya memilih. **Varek bergabung** membawa resep obat Raja |
| 5.8.5 | `ch5_s8_05_raven_keeper` | S | Penjaga Gagak | Gagak pos kota ditahan. Lepaskan empat ekor supaya kabar serangan sampai ke semua desa |
| 5.8.6 | `ch5_s8_06_igniter` | U | Penyulut | Catatan Vane menjelaskan semuanya: meriam disulut Rune Purba, dan pembawanya harus hidup |
| 5.8.7 | `ch5_s8_07_raven_fortress` | U | Benteng Gagak | **Dungeon dan bos Marsekal Oriane Drace.** Ruang isi diledakkan sebagian, tetapi Vane membawa intinya ke Utara |
| 5.8.8 | `ch5_s8_08_flags_down` | S | Bendera Turun | Warga bingung mau memasang bendera apa. Kumpulkan satu potong kain dari tiap kota Selatan |
| 5.8.9 | `ch5_s8_09_south_stands` | U | Selatan Berdiri | **War Battle** terbesar chapter ini. Maelis menyebut namanya dari atas tembok, dan Varek membacakan resep obat Raja. Separuh prajurit Zepharion menurunkan senjata. Maelis minta ditemani pulang, dan **pemain memilih**: mengantar Maelis (`ch5_route_crown`) atau mengejar Vane (`ch5_route_empty_chair`). Keduanya menyalakan `ch5_completed` |

### Alur Maelis

Maelis muncul di Willowmere, menengahi di Palmreach, dan mengaku di sana. Ia **bukan** rekrutan Chapter 5, hanya Guest dari 5.7.6 sampai 5.8.9. Ia direkrut tetap di Chapter 6 (Gema Langit) hanya bila pemain memilih mengantarnya.

## 7. Dungeon dan bos

Tiap dungeon punya enam layar utama dan dua cabang opsional, dengan pola yang sama seperti dungeon Chapter 4: satu api unggun pemulih, satu teka-teki, satu jalan pintas bertuas. Susunan layarnya berbeda di tiap dungeon (`links` di `tools/build_ch5_dungeons.py`), begitu juga bentuk tiap layarnya. Hanya dungeon yang menempel di kota (Bendungan Kayu Hanyut, Lorong Seribu Palu, Galangan Karang, Benteng Gagak) yang punya palka kedua ke kotanya; empat yang lain hanya lewat layar pertama.

Dungeon kota 2, 3, 4, dan 5 berada di luar kota, di Peta Benua Selatan: pemain harus keluar dari kota dan berjalan ke sana. Setelah bosnya kalah, cerita mengembalikan pemain ke kota.

| Kota | Dungeon | Teka-teki | Bos | ID |
|---|---|---|---|---|
| 1 | Bendungan Kayu Hanyut | Lepas gelondong menurut urutan supaya arus membuka jalan | Komandan Brusk | `boss_ch5_brusk` |
| 2 | Lumbung Bawah Tanah | Atur ban berjalan gandum | Penuai Besi | `boss_ch5_iron_reaper` |
| 3 | Akar Willow Tua | Jernihkan kolam; air jernih membuka akar | Induk Akar Busuk | `boss_ch5_rotroot` |
| 4 | Reruntuhan Batu Jalan | Lompat antar Batu Jalan yang berpasangan | Inkuisitor Malakor | `boss_ch5_malakor` |
| 5 | Tungku Purba | Alirkan atau hentikan lava | Penjaga Bara | `boss_ch5_ember_warden` |
| 6 | Lorong Seribu Palu | Lift rantai dengan beban penyeimbang | Thane Morgrund | `boss_ch5_morgrund` |
| 7 | Galangan Karang | Pasang surut air laut | Laksamana Drusk | `boss_ch5_drusk` |
| 8 | Benteng Gagak | Ganti jadwal jaga dengan lonceng | Marsekal Oriane Drace | `boss_ch5_drace` |

### Angka awal bos

Melanjutkan tabel Chapter 4 (tingkat 12, DEF 52). **Selain Brusk, Penuai Besi, Induk Akar Busuk, Malakor, Penjaga Bara, dan Morgrund, angka ini titik awal dan belum disimulasikan.** Uji seperti Chapter 4 sebelum dipakai: pemain aktif harus hampir selalu menang.

| Tingkat | Bos | Lv | HP | DEF | Kekhasan | Level senjata yang diandaikan |
|---|---|---|---|---|---|---|
| 13 | Komandan Brusk | 25 | 5100 | 54 | Memanggil dua penjaga satu kali | 8 |
| 14 | Penuai Besi | 26 | 4900 | 56 | Sabetan satu baris tiap giliran ketiga | 9 |
| 15 | Induk Akar Busuk | 27 | 5700 | 58 | Pulih 1,2% HP tiap giliran (0,6% bila obor warga dipinjam) kecuali terkena sihir api | 9 |
| 16 | Inkuisitor Malakor | 28 | 5800 | 56 | Menyedot charge Rune satu baris tiap giliran keenam, diselingi Voltaic Spire | 10 |
| 17 | Penjaga Bara | 30 | 6600 | 60 | Mengeras (damage senjata x0,35), membalas senjata `S`, sapuan satu baris, dan sihir Magma Heart | 10 |
| 18 | Thane Morgrund | 31 | 6200 | 64 | Baju uap (`steam_armor`): damage fisik x0,6 sampai HP di bawah 50% atau tiga kali terkena sihir air, lalu DEF turun 16 | 11 |
| 19 | Laksamana Drusk | 32 | 6500 | 66 | Jangkar menahan satu anggota | 11 |
| 20 | Marsekal Oriane Drace | 34 | 6600 | 68 | Dua fase, didampingi dua pengawal | 12 |

### War Battle

| ID | Kota | Menang dengan | Kekhasan |
|---|---|---|---|
| `war_ch5_amberfield` | 2 | Bertahan 7 giliran | Petak gandum yang bisa terbakar |
| `war_ch5_cinderhold_bridge` | 5 | Bertahan 8 giliran | Jembatan sempit di atas lava, unit Dwarf |
| `war_ch5_palmreach_bay` | 7 | Bertahan 8 giliran | Dermaga dan kapal |
| `war_ch5_ravenholt` | 8 | Bertahan 10 giliran | Bala bantuan dari tiap kota yang dibebaskan |

## 8. Tempa dan toko

- Tempa Lv 9-12 (`min_chapter` 5), hanya Potch: 3300, 4500, 6000, 8000. Selalu lebih mahal dari level sebelumnya (Lv 8 = 2400).
- Barang baru Selatan tidak masuk toko Chapter 1-4. Keahlian tiap kota: Amberfield makanan, Willowmere obat dan Rune air, Dustmarch perlengkapan ringan, Cinderhold dan Deepanvil baja berat, Palmreach barang impor.
- Dua Rune baru yang dijual, dirancang saat tahap 5: satu elemen api berat, satu pasif bertahan. Tidak ada Rune Purba baru di chapter ini.

## 9. Urutan implementasi

Satu tahap = satu kota lengkap (peta, 9 story, dungeon, bos, rekrutan), diuji dulu sebelum lanjut, seperti Chapter 4.

| Tahap | Isi | Catatan |
|---|---|---|
| 0 | Sambungan dari Chapter 4, Peta Benua Selatan, preset `southern_city`, tempa Lv 9-12 | Layar akhir Chapter 4 diganti perjalanan ke markas |
| 1 | Meridian Gate | Sudah dibuat, hasil ujinya di bawah tabel ini |
| 2 | Amberfield | Sudah dibuat beserta Kebun Oswin, hasil ujinya di bawah tabel ini |
| 3 | Willowmere | Sudah dibuat beserta buku monster Linnea, hasil ujinya di bawah tabel ini |
| 4 | Dustmarch | Sudah dibuat beserta Batu Pulang dan perjalanan lewat Nahla, hasil ujinya di bawah tabel ini |
| 5 | Cinderhold | Sudah dibuat, hasil ujinya di bawah tabel ini |
| 6 | Deepanvil | Sudah dibuat beserta lift markas Gimble, hasil ujinya di bawah tabel ini |
| 7 | Palmreach | Sudah dibuat beserta hidangan Jossa dan Maelis sebagai Guest, hasil ujinya di bawah tabel ini |
| 8 | Ravenholt | Sudah dibuat beserta pilihan jalur 5.8.9 dan layar akhir chapter, hasil ujinya di bawah tabel ini |

### Hasil uji tahap 1

- Komandan Brusk (`battle_ch5_driftwood_dam`, Lv 25, senjata Lv 8, syarat uji sama dengan Chapter 4): pemain aktif 8/8 dalam 14-34 ronde dengan sisa HP 64-85%, Auto Battle 1/8. MDF-nya diturunkan dari 44 ke 38 karena laganya semula terlalu panjang.
- Penjaga yang dipanggil Lv 22 dan hanya datang sekali.

### Hasil uji tahap 2

- Penuai Besi (`battle_ch5_sealed_granary`, Lv 26, senjata Lv 9): pemain aktif 12/12 dalam 10-20 ronde dengan sisa HP 41-74%, Auto Battle 3/8. HP-nya diturunkan dari 5400 ke 4900 karena pada angka awal pemain aktif kalah 1 dari 5.
- `war_ch5_amberfield`: bot sederhana tanpa kemampuan khusus yang menjaga mulut lumbung menang 11/12, dan yang menyerang terus 5/6. Raiden mulai tepat di mulut lumbung (satu petak), karena pertempuran kalah bila ia tumbang.
- Kesembilan story, teka-teki ban berjalan, lima karung, dan tiga jenis panen kebun sudah dimainkan sampai selesai lewat skrip.

### Hasil uji tahap 3

- Induk Akar Busuk (`battle_ch5_willow_roots`, Lv 27, senjata Lv 9), pemain aktif 8/8 di setiap cara: dengan Rune api 7-8 ronde, dengan obor warga 11-13 ronde, tanpa keduanya 12-16 ronde. Auto Battle hanya menang 1/6 (2/6 dengan obor).
- Pemulihannya diturunkan dari 5% ke 1,2%. Pada 5% dan 2%, pemain tanpa sihir api kalah hampir selalu karena bosnya pulih lebih cepat daripada damage party.
- Kesembilan story, jalur Odalys terlewat, teka-teki kolam, buku monster, dan pengisian buku untuk simpanan lama sudah dimainkan sampai selesai lewat skrip.
- Rune api dijual di Willowmere (Solaris Ember, Hearth Vow), jadi kelemahan bosnya selalu bisa dipakai.

### Hasil uji tahap 4

- Malakor (`battle_ch5_waystone_ruins`): pemain aktif 12/12 di Lv 28 dan 11/12 di Lv 27 (senjata Lv 10), serta 12/12 di Lv 28 dengan senjata Lv 9, dalam 12-27 ronde. Auto Battle 0/6. Angka awalnya (HP 6100, DEF 60, menyedot tiap giliran keempat) membuat pemain aktif kalah sekitar 1 dari 4, karena charge penyembuh habis sebelum bosnya tumbang.
- Duel Zahra (Lv 27, senjata Lv 9): menang 6/6 dalam 4-5 ronde; kalah pun bukan Game Over.
- Perjalanan dari markas dicoba ke ke-21 kota. Di semuanya pemain bisa bergerak begitu tiba dan Batu Pulang bisa dipakai.
- Kesembilan story, urutan batu bintang yang salah, pasangan Batu Jalan, Zahra yang terlewat, serta pulang dari dalam dungeon sudah dimainkan lewat skrip.

### Hasil uji tahap 5

- Penjaga Bara (`battle_ch5_first_furnace`): pemain aktif 4/4 di Lv 30 dengan senjata Lv 10 dan 4/4 di Lv 29 dengan senjata Lv 9, dalam 12-37 ronde. Auto Battle belum selesai dalam batas simulasi (sekitar 35 ronde), karena terus memakai senjata saat kulitnya mengeras; hasil akhirnya belum diketahui.
- War Battle `war_ch5_cinderhold_bridge`: menjaga mulut jembatan menang 6/6, menyerang maju 4/6, dan diam saja 0/6. Susunan pertama yang menyumbat jembatan membuat pemain menang tanpa berbuat apa-apa, jadi satu petak sengaja dibiarkan kosong.
- Pertarungan acak Tungku Purba (Lv 27-28): Auto Battle 6/6 dengan party Lv 29. Kelompok pertama yang berisi tiga siput terak selalu mengalahkan Auto Battle dan sudah diganti. Patroli Kessel: Auto Battle 3/3.
- Anvil Oath mengurangi damage fisik 15,0% (400 serangan).
- Kesembilan story, dua cara menghadapi Kessel, Sigrun yang terlewat, dan teka-teki lava dari dua arah sudah dimainkan lewat skrip. Yang belum dimainkan utuh hanya War Battle dari layar pertama sampai adegan penutupnya; keduanya diuji terpisah.

### Hasil uji tahap 6

- Morgrund (`battle_ch5_thousand_hammers`): dengan HP 6200, pemain aktif 5/5 di Lv 31 dengan senjata Lv 11 (10-22 ronde), dan 3/4 di Lv 30 dengan senjata Lv 10. Dengan Rune air 3/3; baju uapnya pecah di ronde ketiga. Pada HP awal 6900 juga menang 10/10, tetapi laganya sampai 28 ronde. Auto Battle belum selesai dalam batas simulasi (sekitar 40 ronde, HP party masih sekitar 80%), jadi hasil akhirnya belum diketahui.
- Pertarungan acak (Lv 28-29, party Lv 28): Auto Battle 9/10. Pertarungan Lorong Kosong: pemain aktif 6/6 dalam 1-2 ronde.
- Teka-teki beban dimainkan dengan berjalan sungguhan: tanpa besi dan dengan sembilan besi terhalang, dengan delapan sampai ke ujung, dan setelah dikunci bisa kembali tanpa besi. Sejak badan pemain ikut dihitung, jawabannya tujuh besi; 0 sampai 9 besi sudah dicoba lewat skrip dan hanya tujuh yang lolos.
- Semua layar, titik masuk, dan pintunya terjangkau. Kesembilan story dan lift markas sudah dijalankan lewat skrip; pertarungan bosnya diuji terpisah dari adegannya.

### Hasil uji tahap 7

- Laksamana Drusk (`battle_ch5_coral_shipyard`, HP 6500): pemain aktif 11/11 di Lv 31 dengan senjata Lv 11 (12-30 ronde). Sebelum serangannya diturunkan (`base_attack` 98 ke 94, salvo 0,8 ke 0,75) hasilnya 7/8, dan 3/4 di Lv 30 dengan senjata Lv 10. HP awal 7300 diturunkan karena laganya sampai 30 ronde. Auto Battle belum selesai dalam batas simulasi (sekitar 40 ronde), jadi hasil akhirnya belum diketahui.
- Pertarungan acak (Lv 29-30, party Lv 30): Auto Battle 13/13. Dengan dua `mon_ch3_sluice_lamprey` atau tiga `mon_ch3_prism_jelly` sekaligus Auto Battle kalah, jadi bobot keduanya sengaja kecil. Penjaga dermaga: pemain aktif 5/5 dalam 2-4 ronde.
- War Battle `war_ch5_palmreach_bay`: menjaga dermaga menang 5/5 (3 di antaranya dengan rekrutan sedikit), menyerang 3/3, dan tanpa bergerak kalah 3/3.
- Teka-teki pasang surut dimainkan dengan berjalan sungguhan: 24 detik sampai ke tuas (saat periodenya 16 detik; sekarang 9 detik dan belum dimainkan ulang dengan berjalan). Pemain yang terjebak air terdorong ke tepi asalnya.
- Semua layar, titik masuk, dan pintunya terjangkau. Kesembilan story sudah dijalankan lewat skrip; pertarungan bos dan War Battle-nya diuji terpisah dari adegannya.

### Aset yang perlu dibuat

- 15 karakter: sheet overworld dan potret lima emosi; 7 di antaranya juga battle sheet.
- 7 bos baru, ditambah pembaruan Malakor (gambar yang ada diperiksa dulu), Vane, dan Maelis.
- 2 warga dasar Dwarf untuk diwarnai ulang, dan warga umum tiap kota lewat pewarnaan ulang seperti Chapter 4.
- Monster liar Selatan: 6-8 jenis.
- Musik: kota Selatan, kota Dwarf, dan peta Selatan.

### Hasil uji tahap 8

- Marsekal Oriane Drace (`battle_ch5_raven_fortress`, HP 6600, didampingi dua Penjaga Benteng): pemain aktif 6/6 di Lv 33 dengan senjata Lv 12 (10-23 ronde). HP rancangan 8000 diturunkan karena dua pengawalnya ikut memperpanjang laga. Auto Battle kalah sekali dan belum selesai dalam batas simulasi pada laga lainnya. Fase kedua (`last_order`) menyala saat HP-nya di bawah setengah.
- Penjaga penjara dan patroli: Auto Battle masing-masing 3/3 di Lv 32 (patroli memakan 16-17 ronde). Pertarungan acak (Lv 31-32): Auto Battle 4/4.
- War Battle `war_ch5_ravenholt`: menutup tiga celah tembok menang 14/15 (5 di antaranya dengan rekrutan sedikit), menyerbu keluar kalah 5/5, dan tanpa bergerak menang 1/3. Versi pertamanya (10 giliran, dengan kavaleri) hampir selalu kalah.
- Teka-teki lonceng dimainkan dengan berjalan sungguhan: lonceng kecil dan sedang membuat pemain tertangkap dan kembali ke pintu barat, lonceng besar meloloskannya dalam 5 detik. Sekarang lonceng besar harus dipukul tiga kali.
- Kedua jalur, menunda jawaban, dan mengubahnya sebelum yakin sudah dimainkan sampai layar akhir chapter dan kembali ke Ravenholt. Semua layar terjangkau kecuali yang memang ditahan pos jaga dan bos. Pertarungan bos dan War Battle diuji terpisah dari adegannya.

## 10. Keputusan (23 Desember 2026)

1. **Percabangan:** dimulai dari pilihan dialog pemain di 5.8.9. Jalur Mahkota berujung ending baik atau biasa, Jalur Kursi Kosong berujung sad ending.
2. **Jumlah story:** 9 di tiap kota, 72 seluruhnya, dengan satu dungeon dan satu bos per kota.
3. **Rekrutan yang bisa terlewat:** empat, yaitu Odalys, Zahra, Sigrun, dan Jossa. Sebelas lainnya wajib.

## Kesulitan bos dan War Battle (berlaku sekarang)

Tabel ini menggantikan angka HP, serangan, dan hasil simulasi yang ditulis lebih awal di dokumen ini.

- Semua bos bertindak dua kali tiap ronde (`boss.turns_per_round`). Beberapa di antaranya lebih sering memakai serangan area atau punya `critical_bonus`.
- Uji bos: enam orang setingkat, perlengkapan setara toko satu kota sebelumnya, tiga Mega Medicine, tanpa Resonansi. "Pemain aktif" memakai sihir serangan dan menyembuhkan di bawah separuh HP. "Tidak selesai" berarti belum ada pertarungan yang tuntas dalam batas waktu uji.
- Uji War Battle: "bermain hati-hati" menghitung ancaman tiap petak, bertahan, dan mengepung; "asal maju" menyerang musuh terdekat.

| Pertarungan | Bos | HP | Serangan senjata | Lv / senjata | Pemain aktif | Auto Battle |
|---|---|---|---|---|---|---|
| `battle_ch5_driftwood_dam` | Komandan Brusk | 5100 | 130 | 25 / 8 | 9/10, 11-17 ronde | 0/10 |
| `battle_ch5_sealed_granary` | Penuai Besi | 4900 | 67 | 26 / 9 | 7/10, 10-22 ronde | 0/10 |
| `battle_ch5_zahra_duel` | Zahra | 4950 | 140 | 27 / 10 | 10/10, 8-9 ronde | 0/10 |
| `battle_ch5_willow_roots` | Induk Akar Busuk | 5700 | 102 | 27 / 9 | 8/10, 12-21 ronde | 0/8 |
| `battle_ch5_waystone_ruins` | Inkuisitor Malakor | 5800 | 95 | 28 / 10 | 8/10, 8-22 ronde | 0/9 |
| `battle_ch5_first_furnace` | Penjaga Bara | 6600 | 149 | 30 / 10 | 8/10, 12-24 ronde | 0/7 |
| `battle_ch5_thousand_hammers` | Thane Morgrund | 6200 | 172 | 31 / 11 | 9/10, 10-19 ronde | 0/10 |
| `battle_ch5_coral_shipyard` | Laksamana Drusk | 7450 | 188 | 32 / 11 | 9/10, 13-18 ronde | 0/7 |
| `battle_ch5_raven_fortress` | Marsekal Oriane Drace | 7600 | 184 | 33 / 12 | 9/10, 12-16 ronde | 0/9 |

| Pertempuran | Tambahan kekuatan musuh | Bermain hati-hati | Asal maju |
|---|---|---|---|
| `war_ch5_amberfield` | Serang +3, pasukan x1.3 | 4/5 | 1/8 |
| `war_ch5_cinderhold_bridge` | Serang +1, pasukan x1.1 | 6/6 | 0/8 |
| `war_ch5_palmreach_bay` | Serang +3, pasukan x1.3 | 6/6 | 0/8 |
| `war_ch5_ravenholt` | Serang +2, pasukan x1.15 | 5/5 | 2/8 |
