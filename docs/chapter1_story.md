# Chapter 1 "Utara yang Jatuh": Jalan Cerita dan Adegan

Dokumen ini merangkum Chapter 1 **seperti yang sudah dibuat di game**: jalan cerita, urutan adegan, pemicunya, pilihan pemain, pertarungan, dan rekrutan. Naskah lengkapnya ada di `data/json/dialogue.json`; bila keduanya berbeda, yang berlaku adalah data game.

## 1. Garis besar

Raiden, pemuda Desa Ishwara, menjalani hari biasa bersama sahabatnya, Yumi dan Soren. Malam harinya, saat pesta panen, pasukan Zepharion membakar desa untuk merebut sebuah peti kristal. Raiden lari membawa peti itu melewati hutan ke pelabuhan Oakhaven, lalu ke tambang Brindle. Di tengah jalan segel di dalam peti memilihnya, dan ia mendengar sembilan puluh sembilan suara yang memanggil.

Di Brindle rombongan mengetahui rencana Zepharion: Soul Cannon, meriam raksasa berbahan bakar nyawa manusia. Mereka terlambat menyelamatkan wilayah Utara. Tujuh orang berlayar ke barat untuk mencari teman dan kembali suatu hari nanti.

| Babak | Tempat | Inti cerita | Bergabung | Puncak |
|---|---|---|---|---|
| 1. Hari terakhir yang damai | Ishwara, Oakhaven | Mengantar kayu bakar, lalu pesta panen | Yumi | Lonceng tanda bahaya |
| 2. Ishwara terbakar | Gerbang Ishwara | Menjaga peti kristal dan lari dari desa | Soren | Pengepungan di gerbang utara |
| 3. Pelarian di hutan | Jalur Hutan Utara | Bersembunyi, disergap di jembatan, bertemu pembelot | Kael | Penyergapan di jembatan |
| 4. Kota yang ditindas | Oakhaven | Mencari kapal di kota yang dijaga tentara | Mira, Vesper | Penyamaran di depan Malakor |
| 5. Segel terbangun | Gua Pesisir | Peti retak, Raiden menerima Sovereign Crest Rune | - | Bos Inkuisitor Malakor |
| 6. Tambang Brindle | Brindle | Membebaskan sandera dan menemukan rancangan Soul Cannon | Darian | Bos Kapten Garrison |
| 7. Meninggalkan Utara | Tebing pelabuhan barat, sungai | Utara jatuh, tujuh Gema berlayar ke barat | - | Janji untuk pulang |

### Alur waktu

Diperkirakan dari dialog dan suasana petanya.

| Waktu | Kejadian |
|---|---|
| Hari 1, pagi sampai sore | Bangun tidur, latihan tanding, pergi dan pulang dari Oakhaven |
| Hari 1, malam | Pesta panen, penyerangan, bersembunyi di pondok hutan |
| Hari 2 | Jembatan, Kael, menyusuri hutan |
| Hari 2, malam | Jam malam di Oakhaven, kedai, merawat pasien Mira sampai menjelang pagi |
| Hari 3 | Penyamaran di dermaga, Vesper |
| Hari 3, malam | Gua Pesisir, Malakor, Brindle |
| Hari 4, pagi | Berlayar ke barat |

## 2. Tokoh

### Rombongan

| Tokoh | Siapa dia | Alasan ikut | Gema |
|---|---|---|---|
| Raiden | Pemuda Ishwara yang suka tidur, tetapi selalu menolong orang | Tokoh utama | 1 |
| Yumi | Sahabat Raiden, pemakai sihir angin yang ceria | Menemani Raiden sejak pagi pertama | 2 |
| Soren | Pemanah penjaga desa, tenang dan waspada | Menjalankan pesan terakhir kepala desa: menjaga peti | 3 |
| Vesper | Kapten kapal Mistral, berani dan tidak suka diperintah | Zepharion menenggelamkan tiga kapal temannya | 4 |
| Kael | Perwira Zepharion bersenjata tombak | Menolak perintah membunuh pengungsi | 37 |
| Mira | Tabib Oakhaven | Ingin menghentikan sebab orang terluka, bukan hanya mengobatinya | 38 |
| Darian | Pandai besi Brindle | Ingin menghancurkan senjata yang pernah ia buat | 39 |

Raiden memulai game **tanpa Rune**. Adegan sebelum Gua Pesisir tidak boleh menampilkan lambang atau kekuatan segelnya.

### Tokoh lain

| Tokoh | Peran |
|---|---|
| Tetua Desa | Penyimpan buku dan sejarah Ishwara. Selamat, dan muncul lagi di Chapter 3 |
| Kepala desa | Menitipkan peti kristal kepada Yumi. Gugur di balai desa. Ia **bukan** Tetua Desa |
| Pak Sardi | Pemilik warung, membagikan kue labu dan sup. Menyelamatkan anak-anak ke bukit timur |
| Berta | Pemilik kedai The Rusty Anchor, pembawa kabar soal Raja yang diracun |
| Jenderal Vane | Pemimpin penyerbuan Utara. Hanya disebut namanya dan belum muncul |
| Inkuisitor Malakor | Pemburu segel. Bertemu Raiden dua kali, lalu mundur setelah kalah |
| Kapten Garrison | Penguasa Brindle, menyandera penambang dan memaksa Darian bekerja |

## 3. Urutan adegan

"Selesai" berisi flag yang menjadi syarat adegan berikutnya. Kutipan diambil dari naskah game.

### Babak 1: Hari terakhir yang damai

**1.1 Pagi di rumah Raiden** · `ev00_ishwara_morning`
- **Tempat dan pemicu:** `RaidenHouseInterior.tscn`, otomatis setelah New Game.
- **Adegan:** Yumi masuk lewat jendela dan membangunkan Raiden. Raiden duduk, bergeser ke tepi, lalu melompat turun dari tempat tidur. Mereka makan kue labu Pak Sardi dan membicarakan pajak Zepharion yang berat.
- **Kutipan:** Yumi: "Desa Ishwara memang miskin, tapi semua orang di sini saling berbagi. Karena itu aku betah tinggal di sini."
- **Pilihan:** membantu memperbaiki atap lumbung, atau minta tidur lima menit lagi. Hanya mengubah jawaban Yumi.
- **Selesai:** Yumi bergabung, `ch01_morning_started`.

**1.2 Kabar dari menara** · `ev00_ishwara_sunset_trigger`
- **Tempat dan pemicu:** pos jaga utara `IshwaraPeaceful.tscn`, saat mendekat atau berbicara dengan Soren.
- **Adegan:** Soren melihat pasukan Zepharion di perbatasan. Mereka membawa alat gali dan peta tua, bukan kereta pajak. Warga akan mengungsi besok, tetapi pesta panen malam ini tetap diadakan.
- **Pilihan:** bertanya soal kepala desa atau soal waktu kedatangan pasukan. Kedua jawaban Soren menyebut perkiraan dua hari lagi, yang membuat penyerangan malam itu mengejutkan.
- **Selesai:** `soren_post_visited`.

**1.3 Latihan tanding** · `ev00b_soren_sparring`, `ev00b_sparring_won`
- **Tempat dan pemicu:** berbicara lagi dengan Soren.
- **Adegan:** Raiden dan Yumi melawan Soren; yang kalah mencuci piring satu desa. Adegan ini sekaligus tutorial baris depan, baris belakang, dan sihir. Soren kalah, lalu ucapannya mendadak serius.
- **Kutipan:** Soren: "Kalau nanti terjadi sesuatu dan aku tidak ada di dekat kalian, aku yakin kalian pasti bisa bertahan."
- **Pilihan:** minta saran atau langsung mulai; lalu dua cara menenangkan Soren.
- **Pertarungan:** `battle_soren_sparring`. Kalah tidak menyebabkan Game Over.
- **Selesai:** party dipulihkan, `soren_sparring_done`.

**1.4 Titipan Tetua Desa** · `ev00b_elder_errand`
- **Tempat dan pemicu:** berbicara dengan Tetua Desa di rumahnya, di bawah pos jaga.
- **Adegan:** Tetua meminta kayu bakar diantar ke Tabib Mira di Oakhaven, dan obat pinggangnya dibawa pulang supaya ia kuat mengungsi.
- **Selesai:** gerbang timur desa terbuka, `oakhaven_errand_started`.

**1.5 Pertama kali keluar desa** · `ev00_worldmap_intro`
- **Tempat dan pemicu:** World Map, otomatis.
- **Adegan:** Yumi kagum melihat dunia luar, Raiden mengeluh soal kayu. Pemain diberi tahu bahwa jalan aman dari monster.
- **Selesai:** `worldmap_intro_seen`.

**1.6 Pasar Oakhaven** · `ev00_oakhaven_arrival`
- **Tempat dan pemicu:** `OakhavenPort.tscn`, saat masuk ke pasar.
- **Adegan:** Raiden dan Yumi melihat laut. Nelayan Tua menunjukkan jalan ke klinik. Kota ini ramai, tetapi orang-orangnya tidak saling menyapa.
- **Selesai:** `oakhaven_arrival_seen`.

**1.7 Tabib Mira** · `ev00_oakhaven_mira_intro`
- **Tempat dan pemicu:** berbicara dengan Mira di `OakhavenClinicInterior.tscn`.
- **Adegan:** Mira mencabut serpihan kayu dari jari Raiden dan menolak dibayar.
- **Kutipan:** Mira: "Luka kecil juga harus diobati supaya tidak bertambah parah."
- **Selesai:** Ramuan Encok Mira (`oakhaven_medicine`), `mira_first_met`.

**1.8 Keributan di dermaga** · `ev00_oakhaven_harbor_rumor`
- **Tempat dan pemicu:** dermaga timur Oakhaven, saat mendekat.
- **Adegan:** petugas Zepharion ingin menggeledah kapal Mistral untuk mencari benda kuno dari utara. Kapten Vesper mengusirnya karena ia tidak membawa surat. Raiden dan Yumi menghubungkannya dengan peta tua yang dilihat Soren.
- **Kutipan:** Petugas: "Suratnya menyusul." Vesper: "Kalau begitu, pemeriksaannya juga menyusul."
- **Selesai:** `oakhaven_first_visit_done`.

**1.9 Pesta dimulai** · `ev00c_harvest_banquet`
- **Tempat dan pemicu:** alun-alun Ishwara, berbicara dengan Tetua Desa sambil membawa obat.
- **Adegan:** Tetua minum obat pahitnya. Yumi pergi membantu Pak Sardi, jadi Raiden bebas berkeliling sendirian.
- **Selesai:** obat diserahkan, Yumi keluar sementara dari party, `harvest_banquet_started`.

**1.10 Api unggun dan lonceng** · `ev00d_banquet_alarm`
- **Tempat dan pemicu:** duduk di dekat api unggun Ishwara.
- **Adegan:** warga makan sup labu dan bercanda soal labu bernama Raiden. Semua mengangkat mangkuk untuk Ishwara. Setelah anak-anak tertidur, lonceng tanda bahaya berbunyi dan rumah di ujung selatan terbakar. Soren pergi menjaga jalan ke gerbang utara.
- **Kutipan:** Yumi: "Raiden, aku ingin kita bisa berkumpul seperti ini setiap tahun. Kamu juga, kan?" Raiden: "Tentu. Tahun depan kita rayakan bersama lagi."
- **Selesai:** Yumi kembali ke party, `ishwara_prologue_done`, pindah ke `IshwaraGate.tscn`.

### Babak 2: Ishwara terbakar

**2.1 Peti kristal** · `ev01_ishwara_attack`
- **Tempat dan pemicu:** `IshwaraGate.tscn`, otomatis tidak jauh dari titik datang.
- **Adegan:** kepala desa sudah menitipkan peti kristal kepada Yumi. Perwira Zepharion menawarkan sisa desa sebagai ganti peti itu, dan Raiden menolak.
- **Kutipan:** Raiden: "Jadi mereka membakar desa kita hanya untuk peti tua ini?"
- **Pilihan:** menantang perwira, atau menyuruh Yumi berlindung (Yumi menolak bersembunyi).
- **Pertarungan:** `battle_ishwara_tutorial`.
- **Selesai:** `ch01_ishwara_attacked`.

**2.2 Rumah tetua dikepung (opsional)** · `ev01b_ishwara_house_ambush`, `ev01b_house_saved`
- **Tempat dan pemicu:** rumah tetua di sisi timur, saat mendekat. Boleh dilewati.
- **Adegan:** pasukan membakar buku dan peta lama supaya warga kehilangan sejarahnya, sementara Tetua Desa masih di dalam. Setelah menang, Tetua selamat dan membawa sisa bukunya ke bukit timur.
- **Kutipan:** Yumi: "Kita masih hidup, jadi sejarah desa kita tidak akan hilang."
- **Pertarungan:** `battle_ishwara_house_rescue`. Menang dalam tiga ronde memberi Gulungan Utara Kuno (`ancient_northern_scroll`).
- **Selesai:** `ishwara_house_saved`.

**2.3 Tiga anak panah** · `ev02_soren_gate`
- **Tempat dan pemicu:** gerbang utara `IshwaraGate.tscn`, saat mendekat.
- **Adegan:** Raiden dan Yumi terkepung dan kelelahan. Tiga anak panah menjatuhkan tiga prajurit, lalu Soren muncul. Ia membawa kabar bahwa kepala desa tidak sempat keluar dari balai. Mereka lari lewat jalan rahasia di balik air terjun.
- **Kutipan:** Raiden: "Padahal tadi kita masih tertawa bersama di depan api unggun..."
- **Pilihan:** berjanji akan kembali, atau marah karena harus meninggalkan warga.
- **Selesai:** Soren bergabung, `soren_joined`.

### Babak 3: Pelarian di hutan

**3.1 Malam di pondok** · `ev03a_forest_night_camp`
- **Tempat dan pemicu:** `NorthForestPath.tscn`, saat berjalan ke utara.
- **Adegan:** anjing pelacak mendekat. Mereka menggosok badan dengan getah pinus, dan jubah Soren dipakai memancing anjing ke sungai. Di dalam pondok mereka membagi kue labu terakhir. Yumi menangis, dan Soren menyalahkan dirinya karena salah menghitung kedatangan musuh. Layar beralih ke pagi berkabut.
- **Kutipan:** Yumi: "Tadi pagi aku masih mengeluh soal pintu rumahmu. Sekarang rumah itu sudah tidak ada..."
- **Pilihan:** membiarkan Yumi menangis, atau berjanji membangun desa lagi.
- **Selesai:** party dipulihkan, `forest_camp_rested`.

**3.2 Jembatan berkabut** · `ev03b_bridge_ambush`, `ev03b_bridge_crossed`
- **Tempat dan pemicu:** jembatan sungai di peta yang sama, saat mendekat.
- **Adegan:** tidak ada suara burung. Dua anjing pelacak dan pemanah muncul dari kabut. Setelah menang, seorang ibu pengungsi keluar dari bawah jembatan. Ia diselamatkan seorang perwira Zepharion yang kini terluka dan lari ke utara.
- **Pilihan:** meniup kabut atau menerobos; lalu mengajak ibu itu atau menyarankan jalan sungai. Keduanya tidak mengubah pertarungan.
- **Pertarungan:** `battle_bridge_ambush`.
- **Selesai:** `bridge_ambush_cleared`.

**3.3 Perwira yang membelot** · `ev03_kael_forest`
- **Tempat dan pemicu:** ujung utara `NorthForestPath.tscn`, saat mendekat.
- **Adegan:** Kael berlutut memegang tombaknya, dan Soren membidiknya. Kael bercerita bahwa ia diperintahkan membunuh pengungsi tetapi menyuruh mereka lari. Ia menggores lambang Zepharion di zirahnya sampai hilang.
- **Pilihan:** langsung percaya atau masih ragu. Kael tetap bergabung.
- **Selesai:** Kael bergabung, `kael_joined`. Oakhaven sejak ini tampil sebagai kota pendudukan.

**Perjalanan ke Oakhaven:** Hutan Area 2 sampai 5 (Lv 3-7), masing-masing dengan satu peti. Area 1 dan 3 punya api unggun pemulih. Tidak ada adegan cerita di sini.

### Babak 4: Kota yang ditindas

**4.1 Jam malam** · `ev04b_curfew_checkpoint`
- **Tempat dan pemicu:** sisi barat `OakhavenPort.tscn`, saat masuk.
- **Adegan:** prajurit menyita ikan Nelayan Tua yang dulu menunjukkan jalan. Raiden ingin menyerang, tetapi Kael menahannya: ada enam pemanah di menara. Yumi diam-diam memasukkan sisa kue labu ke keranjang si nelayan.
- **Kutipan:** Kael: "Kita cari kapal dulu, setelah itu baru kita melawan. Waktunya pasti tiba, Raiden. Aku janji."
- **Selesai:** `oakhaven_curfew_seen`. Janji Kael ini ditepati di adegan 6.2.

**4.2 Bisikan di kedai** · `ev04c_tavern_whispers`
- **Tempat dan pemicu:** berbicara dengan Berta di `OakhavenTavern.tscn`.
- **Adegan:** Raja Zepharion ternyata diracun, dan pencicip makanannya dipilih Dewan Bangsawan. Kael mulai bertanya siapa yang selama ini ia patuhi. Berta menyuruh mereka menemui Mira untuk mencari kapal.
- **Selesai:** `tavern_intel_heard`.

**4.3 Anak di kanal (opsional)** · `ev04d_drowning_child`
- **Tempat dan pemicu:** tepi kanal di selatan kota, saat mendekat. Boleh dilewati.
- **Adegan:** seorang anak pengungsi hanyut sementara patroli semakin dekat.
- **Pilihan yang berakibat:**

  | Pilihan | Akibat |
  |---|---|
  | Menolongnya | Raiden melompat ke kanal dan menerima Liontin Perak Tua (`old_silver_locket`). `saved_oakhaven_child` menyala, dan anak itu berdiri di kota sampai manifest dicuri |
  | Jalan terus | Seorang nelayan melempar tali, nasib anak itu tidak dipastikan, dan Yumi tidak mau bicara |

- **Selesai:** `oakhaven_canal_event_done`.

**4.4 Daun untuk pasien Mira** · `ev04_mira_oakhaven`
- **Tempat dan pemicu:** berbicara dengan Mira di kliniknya.
- **Adegan:** klinik penuh pengungsi dan obatnya disita tentara. Mira butuh Moonleaf Herb, yang tumbuh di tepi sungai `NorthForestPath.tscn` dan boleh diambil sebelum diminta. Rombongan merawat pasien semalaman, lalu Mira ikut.
- **Kutipan:** Mira: "Selama Zepharion terus menyerang, orang yang terluka tidak akan habis. Baik, aku ikut dengan kalian."
- **Selesai:** daun diserahkan, Mira bergabung, `mira_joined`.

**4.5 Penyamaran di dermaga** · `ev05a_oakhaven_dock_interrogation`, `ev05a_ambush_won`
- **Tempat dan pemicu:** memeriksa dokumen di pos dermaga timur Oakhaven.
- **Adegan:** Raiden dan Kael menyamar untuk mengambil manifest. Malakor datang memeriksa. Kael dikenali Malakor, jadi Raiden yang harus menjawab dengan divisi, muatan, dan nama atasan.
- **Pilihan yang berakibat:**

  | Jawaban | Akibat |
  |---|---|
  | "Divisi Logistik Sektor 4..." | Malakor tertipu; manifest didapat tanpa bertarung |
  | "Kami petugas pelabuhan..." | Ketahuan karena sepatu tentaranya; pertarungan `battle_oakhaven_ambush` melawan enam musuh, lalu manifest didapat |

- **Selesai:** Manifest Zepharion (`zepharion_manifest`), `oakhaven_dock_cleared`. Kota menjadi mendung, warga hilang dari jalan, dan patroli muncul.

**4.6 Syarat Vesper** · `ev05_vesper_dock`
- **Tempat dan pemicu:** berbicara dengan Vesper di gudang dermaga. Bisa didatangi sebelum 4.5 untuk mendengar syaratnya.
- **Adegan:** manifest menunjukkan muatan rahasia itu adalah Rune-Ore dari Brindle. Demi bijih ini Zepharion menenggelamkan tiga kapal teman Vesper.
- **Selesai:** manifest diserahkan, Vesper bergabung, `vesper_joined`. Kapal Mistral di ujung dermaga berlayar lewat `SailingCutscene.tscn`.

### Babak 5: Segel terbangun

**5.1 Sembilan puluh sembilan suara** · `ev05b_rune_awakening`
- **Tempat dan pemicu:** mendekati haluan Mistral di `SeaCavernPath.tscn`.
- **Adegan:** kapal hitam Malakor menghadang di mulut gua. Meriam sihirnya mengenai Mistral, peti kristal retak, dan cahaya memancar. Raiden mendengar sembilan puluh sembilan suara. Sebuah segel muncul di tangan kanannya dan menyembuhkan semua orang.
- **Kutipan:** Malakor: "Itu Sovereign Crest Rune! Tidak mungkin! Segel milik raja memilih seorang anak desa?!"
- **Pilihan:** meminta kekuatan untuk melindungi teman (suara menjawab), atau bertanya siapa mereka (suara diam tetapi terasa hangat).
- **Pertarungan:** bos `boss_malakor_cavern`, Malakor Lv 7 dengan dua prajurit.
- **Selesai:** Sovereign Crest Rune terpasang di tangan kanan, `sovereign_rune_awakened`.

**5.2 Setelah cahaya padam** · `ev05b_after_awakening`
- **Tempat dan pemicu:** bersambung setelah menang.
- **Adegan:** Malakor mundur dan mengancam bahwa seluruh Zepharion akan memburu pembawa segel. Mira memeriksa tangan Raiden: segelnya berdenyut mengikuti detak jantung.
- **Kutipan:** Raiden: "Aku tidak sempat menyelamatkan Ishwara. Tapi kalian pasti akan kulindungi."
- **Pilihan:** bertekad melindungi teman, atau mengaku takut.
- **Selesai:** `brindle_path_cleared`.

**Perjalanan ke Brindle:** Gua Pesisir Area 2 sampai 5 (Lv 5-9): rel lori tua, jembatan jurang kristal, ruang penggalian, dan lorong pendakian. Tiap area punya satu peti. Mata air di Area 5 memulihkan party dan menjadi titik simpan. Tidak ada adegan cerita di sini.

### Babak 6: Tambang Brindle

**6.1 Seratus hitungan** · `ev06a_brindle_hostage_ultimatum`, `ev06a_hostage_freed`
- **Tempat dan pemicu:** jembatan masuk `BrindleMineTown.tscn`, saat mendekat.
- **Adegan:** kapten mengikat belasan penambang di depan barikade dan meminta segel Raiden. Soren dan Vesper memanjat tebing kiri untuk memotong sumbu peledak, sementara Raiden mengulur waktu selama seratus hitungan.
- **Kutipan:** Kapten: "Kenapa kau berhitung?" Soren: "Seratus!"
- **Pilihan:** pura-pura menyerahkan Rune, atau menakut-nakuti kapten.
- **Pertarungan:** `battle_brindle_barricade`. Musuh terkejut selama satu ronde.
- **Selesai:** sandera bebas, kapten kabur ke bengkel, `brindle_hostages_freed`.

**6.2 Janji Kael ditepati** · `ev06_darian_brindle`, `ev06_darian_after_battle`
- **Tempat dan pemicu:** masuk ke `BrindleForgeInterior.tscn` di sisi timur.
- **Adegan:** kapten mengancam murid Darian supaya sepuluh laras meriam selesai. Raiden bertanya apakah sekarang mereka boleh melawan. Setelah kapten kalah, Darian mengaku bahwa senjata yang membakar Ishwara adalah buatannya. Lalu Soren melihat obor pasukan utama Vane di bukit.
- **Kutipan:** Kael: "Ya. Aku pernah berjanji waktunya akan tiba. Sekaranglah waktunya." (hanya bila pemain memilih "Kael, inilah waktunya.")
- **Pertarungan:** bos `boss_brindle_captain`, Kapten Garrison Lv 11 dengan dua prajurit dan dua pemanah.
- **Selesai:** Darian bergabung, `darian_joined`, `north_fallen`. Brindle menjadi mendung dan patroli muncul.

**6.3 Rancangan terlarang** · `ev06b_forbidden_blueprint`
- **Tempat dan pemicu:** memeriksa meja di `BrindleBarracksInterior.tscn`.
- **Adegan:** Darian membuka peti bergembok buatannya sendiri. Isinya rancangan Soul Cannon dengan ruang seukuran tubuh manusia.
- **Kutipan:** Mira: "Nyawa manusia. Jadi ini sebabnya banyak pengungsi menghilang dan tidak pernah ditemukan."
- **Pilihan:** menyimpan atau membakar gambarnya. Bila memilih membakar, Kael mencegahnya, jadi gambar itu selalu disimpan.
- **Selesai:** Cetak Biru Soul Cannon (`soul_cannon_blueprint`), `soul_cannon_blueprint_found`.

### Babak 7: Meninggalkan Utara

**7.1 Janji di tebing** · `ev06c_exodus_to_west`
- **Tempat dan pemicu:** tebing pelabuhan barat Brindle, saat mendekat.
- **Adegan:** pagi hari, asap terlihat dari Ishwara, Oakhaven, dan Brindle. Tujuh orang membicarakan apa yang hilang dan ke mana mereka pergi. Segel berdenyut, dan suara-suara itu memanggil dari barat.
- **Kutipan:** Raiden: "Tunggu kami, semuanya. Kami pasti akan pulang."
- **Pilihan:** mencari semua pemilik suara untuk melawan Zepharion, atau berjanji pulang ke Ishwara membawa banyak teman.
- **Selesai:** party dipulihkan, `ch01_completed`. Tidak ada layar tamat; layar memudar langsung ke pelayaran.

**7.2 Menyusuri sungai** · `ev_ch1_to_ch2_bridge`
- **Tempat dan pemicu:** geladak Mistral di `WestwardVoyage.tscn`, otomatis.
- **Adegan:** hari pertama, mereka bersembunyi dari dua kapal hitam. Malam ketiga, mereka sepakat beristirahat di Misstown lalu mencari sekutu. Raiden sulit tidur karena suara-suara itu, dan Yumi yang berjaga.
- **Selesai:** Chapter 2 dimulai (`ch2_started`), tiba di dermaga Misstown.

## 4. Cerita sampingan

Empat cerita opsional. Semuanya dimulai dengan berbicara kepada warga atau memeriksa benda, tidak menahan cerita utama, dan tidak mengubah alurnya. Petunjuk tujuan di layar tetap milik cerita utama; langkah berikutnya disebut ucapan warganya.

| Cerita | Tempat dan masa | Langkah | Hadiah | Selesai |
|---|---|---|---|---|
| **Lampion Pesta Panen** (`ch1_side_lantern_*`) | Anak Desa di alun-alun Ishwara, sejak `ch01_morning_started` sampai pesta dimulai | Cari tiga ikat lampion yang terbawa angin (ladang barat laut, sudut tenggara, belakang rumah utara), bebas urutannya. Lampionnya lalu tergantung di alun-alun. Setelah penyerangan, lampion bergambar Raiden, Yumi, dan Soren ditemukan hangus di `IshwaraGate.tscn` | 2 Dupa Penyembuh | `ch1_side_lantern_done` |
| **Prajurit yang Tertinggal** (`ch1_side_lorin_*`) | Lorin di `NorthForestArea3.tscn`, sejak `kael_joined` sampai Chapter 1 selesai | Lorin, bekas anak buah Kael, ikut menolak perintah di jembatan dan kini diburu. Rawat lukanya, kalahkan pengejarnya (`battle_ch1_side_lorin`), lalu ia pulang ke ibunya | Traveler Boots, Mana Dew | `ch1_side_lorin_done` |
| **Jaring Nelayan Tua** (`ch1_side_net_*`) | Nelayan Tua di gubuknya, sejak `tavern_intel_heard` | Ambil jaringnya dari barang sitaan di sisi timur kota saat penjaga berganti, tanpa bertarung, lalu kembalikan | 3 Healing Herb, Mana Dew | `ch1_side_net_done` |
| **Tiga Kalung Nama** (`ch1_side_tags_*`) | Gua Pesisir Area 2, 3, dan 4, sejak `brindle_path_cleared` | Temukan kalung nama Milo, Selma, dan Jorik, lalu bawa ke Mandor Tambang di rumahnya setelah `darian_joined`. Ucapannya berbeda setelah cetak biru Soul Cannon ditemukan | Iron Miner Helm, 2 Mega Medicine | `ch1_side_tags_done` |

Nasib Milo, Selma, dan Jorik sengaja belum diceritakan; mereka termasuk pengungsi dan pekerja yang hilang di Chapter 3.

## 5. Pilihan pemain

Hanya tiga hal yang mengubah isi permainan. Pilihan lain hanya mengganti satu atau dua baris jawaban, dan ketujuh anggota selalu bergabung.

| Pilihan | Yang berubah |
|---|---|
| Menolong rumah tetua (2.2) | Tetua Desa tampil di halaman; Gulungan Utara Kuno bila menang dalam tiga ronde |
| Menolong anak di kanal (4.3) | Liontin Perak Tua dan ucapan anak itu |
| Jawaban kepada Malakor (4.5) | Ada atau tidaknya pertarungan |

Gulungan dan liontin adalah Key Item kenangan; saat ini belum dipakai di chapter mana pun.

## 6. Pertarungan cerita

| Adegan | Encounter | Lawan | Catatan |
|---|---|---|---|
| 1.3 | `battle_soren_sparring` | Soren | Latihan, tanpa Game Over |
| 2.1 | `battle_ishwara_tutorial` | 1 prajurit, 1 pemanah | |
| 2.2 | `battle_ishwara_house_rescue` | 2 prajurit | Opsional; hadiah dalam 3 ronde |
| 3.2 | `battle_bridge_ambush` | 2 anjing pelacak, 2 pemanah | |
| Sampingan | `battle_ch1_side_lorin` | 2 anjing pelacak, 1 prajurit, 1 pemanah | Opsional |
| 4.5 | `battle_oakhaven_ambush` | 3 prajurit, 3 pemanah | Hanya bila ketahuan |
| 5.1 | `boss_malakor_cavern` | **Malakor**, 2 prajurit | Bos |
| 6.1 | `battle_brindle_barricade` | 3 prajurit, 2 pemanah | Musuh terkejut 1 ronde |
| 6.2 | `boss_brindle_captain` | **Kapten Garrison**, 2 prajurit, 2 pemanah | Bos |

## 7. Benang cerita ke chapter berikutnya

| Yang ditanam di Chapter 1 | Lanjutannya |
|---|---|
| Sembilan puluh sembilan suara | Pencarian 99 Gema Cakrawala di seluruh game |
| Pengungsi yang hilang | Chapter 3: didaftar Konsil Central dan dikirim ke Timur sebagai bahan bakar Soul Cannon |
| Raja Zepharion diracun | Chapter 3: racunnya dibeli Dewan Bangsawan Zepharion dari Kanselir Corvus |
| Kelemahan Soul Cannon | Chapter 3: Bramwell menemukan larasnya retak bila didinginkan mendadak |
| Malakor mundur | Kembali di Chapter 3, lalu ditangkap di Chapter 5 |
| Tetua Desa dan bukunya | Chapter 3: menjadi penjaga arsip markas dan memberi Prasasti Cakrawala |
| Janji pulang ke Ishwara | Desanya belum direbut kembali sampai akhir Chapter 6 |
