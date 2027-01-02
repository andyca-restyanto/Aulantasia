# Chapter 7: Utara yang Dijemput

Status: **disetujui** (2 Januari 2027). Tahap 1 sedang dikerjakan.

## 1. Inti cerita

Gerbang Salju Utara sudah tidak terpalang, tetapi badai dan longsoran batu menutup jalannya (`field_ch6_snow_gate_open`). Ternyata badai itu buatan: Vane memakai Rune Purba milik gadis yang ia tangkap. Menaranya ada di Utara lama, wilayah yang ditinggalkan Raiden dengan satu kapal kecil di Chapter 1. Jadi jalan menuju Zepharion melewati rumahnya sendiri.

Chapter ini membebaskan enam kota di Utara lama, lalu empat kota di tanah Zepharion, dan berakhir saat seluruh pasukan berkumpul di depan Benteng Wolfspire.

**Tema:** pulang. Di Chapter 1 Raiden hanya bisa lari. Sekarang ia menjemput orang-orang yang tertinggal, dan sebagian dari mereka marah karena ia baru datang.

**Di Zepharion** pasukan pembebasan tidak disambut. Warganya juga lapar dan takut, dan bagi mereka Raiden adalah penyerbu. Tiap kota di sana harus diyakinkan, bukan direbut.

| | Jalur Mahkota | Jalur Kursi Kosong |
|---|---|---|
| Raja | Masih hidup, ditahan di Wolfspire | Sudah meninggal; kabarnya diterima di Palebridge |
| Maelis | Direkrut di Palebridge (Gema 32) | Ditawan di Wolfspire, diselamatkan di Chapter 8 |
| Vane | Jenderal yang mulai curiga kepada Dewan | Mengangkat diri menjadi Kaisar |
| Seraphine dan Evander | Ada di party | **Gugur sebagai penyulut meriam** (bagian 5) |
| Soul Cannon | Belum selesai diperbaiki | Sudah menembak dua kali |
| Gema paling banyak | 99 (98 bila Garrick gugur) | 94 |

Peta, dungeon, bos, War Battle, dan jumlah story sama di kedua jalur.

## 2. Peta

**Utara lama** (`world_map`). Daratannya diperluas ke utara sampai sekitar z -130, di atas Jalur Hutan Utara, untuk tiga kota baru. Ishwara, Oakhaven, dan Brindle tetap di tempatnya dan berganti suasana lewat flag (diduduki, lalu bebas).

**Zepharion** (`northern_map`, World Map kelima) mengisi pegunungan di kiri Northwatch sampai sudut kiri atas layar World Map. Pintunya `NorthwatchPass10.tscn`, yang sekarang jalan buntu. Jalannya berjalan dari kanan ke kiri: Palebridge, Blackpine, Kingsrest, Highmarch, lalu Benteng Wolfspire di ujung kiri atas.

| No. | Kota | Wilayah | Ciri | Dungeon | War Battle |
|---|---|---|---|---|---|
| 1 | **Ishwara** | Utara lama | Desa hangus yang dijadikan kamp kerja | - | - |
| 2 | **Thornwick** (baru) | Utara lama | Desa gembala dan penenun wol di bukit | - | - |
| 3 | **Oakhaven** | Utara lama | Pelabuhan yang dikosongkan dari kapal nelayan | - | 1 |
| 4 | **Embermoor** (baru) | Utara lama | Rawa gambut berkabut, tempat bahan bakar digali | Terowongan Gambut | - |
| 5 | **Brindle** | Utara lama | Kota tambang yang dipaksa menggali siang malam | Urat Dalam | - |
| 6 | **Lanternfell** (baru) | Utara lama | Desa pembuat lentera di tebing laut yang selalu badai | Menara Badai | - |
| 7 | **Palebridge** (baru) | Zepharion | Kota di atas jembatan batu dan sungai beku | Gua Sungai Beku | 2 |
| 8 | **Blackpine** (baru) | Zepharion | Kota penebang dan bengkel meriam | Tungku Hitam | - |
| 9 | **Kingsrest** (baru) | Zepharion | Kota makam para Raja dan keluarga prajurit | Makam Sembilan Raja | - |
| 10 | **Highmarch** (baru) | Zepharion | Kota garnisun terakhir di kaki Wolfspire | - | 3 |

**Benteng Wolfspire** tampak di peta dan dari tembok Highmarch sejak Chapter 7, tetapi baru bisa dimasuki di Chapter 8.

## 3. Seratus story

Tiap kota punya sepuluh story: tujuh utama (U) dan tiga opsional (O). Jadi yang wajib 70, dan yang opsional 30. ID dialognya `ch7_s{kota}_{nomor}`, misalnya `ch7_s03_07`. Yang opsional tidak pernah menjadi syarat, tidak terkunci, dan bisa dikerjakan setelah chapter tamat.

### Babak 1: Pulang (kota 1-6)

**1. Ishwara**

| Story | | Isi |
|---|---|---|
| 1.1 | U | Balairung: badai di Gerbang Salju bukan badai biasa. Jalannya lewat Utara lama, dan Raiden memutuskan mulai dari desanya |
| 1.2 | U | Raiden, Yumi, dan Soren melihat Ishwara lagi: gubuk kerja di atas puing, dan api unggun pesta panen yang sudah dingin |
| 1.3 | U | Persembunyian di bukit timur. Anak-anak yang dulu diselamatkan Pak Sardi sudah belajar berjaga |
| 1.4 | O | Labu bernama Raiden: seorang anak menanam lagi bijinya dan meminta Raiden menyiramnya |
| 1.5 | U | Juna, teman masa kecil yang dikira gugur, ternyata memimpin perlawanan. Ia marah karena tidak ada yang kembali |
| 1.6 | O | Mengumpulkan tiga benda yang terkubur di rumah hangus untuk pemiliknya |
| 1.7 | U | Membuka tiga kandang kerja pada malam hari tanpa membunyikan lonceng |
| 1.8 | U | **Bos:** Kapten Garrison, yang kalah di Brindle dan diturunkan menjadi kepala kamp |
| 1.9 | U | Makam kepala desa. Raiden menyebut nama setiap orang yang gugur, dan Ishwara bebas |
| 1.10 | O | Pintu rumah Raiden yang selalu macet diperbaiki Yumi |

**2. Thornwick**

| Story | | Isi |
|---|---|---|
| 2.1 | U | Desa ini tidak dijaga prajurit dan tampak makmur. Warganya meminta rombongan pergi |
| 2.2 | U | Thornwick menenun seragam Zepharion. Warga Ishwara menyebut mereka pengkhianat |
| 2.3 | O | Domba yang selalu kembali ke rumah kosong |
| 2.4 | U | Ternyata dua puluh anak desa "disekolahkan" di Embermoor sebagai jaminan |
| 2.5 | U | Di dalam jahitan seragam ada sandi: para penenun sudah setahun mengirim kabar yang tidak pernah terbaca |
| 2.6 | O | Mengantar selimut kepada bekas warga Ishwara yang menolak menerimanya |
| 2.7 | U | Petugas pengumpul kain datang. Pemain memilih menyembunyikan warga atau menghadapinya; keduanya berhasil dengan jalan berbeda |
| 2.8 | U | **Bos:** Kolektor Brauer dan anjing-anjing pelacaknya |
| 2.9 | O | Hakon dan tongkat gembala kakeknya |
| 2.10 | U | Warga Thornwick dan Ishwara makan di satu meja. Thornwick bebas, dan kain sandinya menunjuk Oakhaven |

**3. Oakhaven**

| Story | | Isi |
|---|---|---|
| 3.1 | U | Menyamar sebagai pembawa kain masuk kota, mengulang penyamaran di Chapter 1 |
| 3.2 | U | Berta masih membuka The Rusty Anchor. Gudang bawahnya menjadi persembunyian |
| 3.3 | U | Klinik Mira dijalankan muridnya. Mira bimbang antara menetap dan pergi, lalu menyerahkan klinik itu kepada muridnya dan tetap ikut |
| 3.4 | O | Nelayan Tua menunggu perahu anaknya yang disita |
| 3.5 | U | Laksamana Selwyn menahan semua kapal untuk memindahkan tawanan ke Lanternfell |
| 3.6 | O | Freyda memburu paus putih yang menabrak kapal penjara |
| 3.7 | U | Vesper memanggil teman-teman lamanya dengan lampu Mistral |
| 3.8 | O | Tiga kapal teman Vesper yang tenggelam: mencari lonceng salah satunya |
| 3.9 | U | **War Battle 1:** merebut pelabuhan. Musuh mencoba membakar kapal-kapal nelayan |
| 3.10 | U | **Bos:** Laksamana Selwyn. Oakhaven bebas, dan warganya saling menyapa |

**4. Embermoor**

| Story | | Isi |
|---|---|---|
| 4.1 | U | Kabut rawa. Jalan papan berpindah setiap malam |
| 4.2 | U | Anak-anak Thornwick ada di sini, menggali gambut karena tangan mereka kecil |
| 4.3 | O | Cahaya rawa yang menyebut nama pemain |
| 4.4 | U | Ansel, penggali gambut, tahu jalan lama di bawah rawa, tetapi takut membukanya |
| 4.5 | U | Gambut ini bukan untuk tungku biasa, melainkan untuk memanaskan kristal Menara Badai |
| 4.6 | O | Sepatu-sepatu yang tertinggal di papan, dan siapa pemiliknya |
| 4.7 | U | **Dungeon Terowongan Gambut.** Anak-anak dituntun keluar selagi rombongan masuk lebih dalam |
| 4.8 | U | **Bos:** Raja Lumpur, makhluk rawa yang terbangun karena penggalian |
| 4.9 | O | Ansel menutup sumur tempat adiknya hilang |
| 4.10 | U | Anak-anak pulang ke Thornwick. Embermoor bebas, dan kiriman gambut berhenti |

**5. Brindle**

| Story | | Isi |
|---|---|---|
| 5.1 | U | Darian pulang. Bengkelnya dipakai orang lain membuat rantai |
| 5.2 | U | Para penambang tidak percaya lagi kepada siapa pun yang menjanjikan bantuan |
| 5.3 | O | Palu pertama Darian dijual muridnya untuk membeli roti |
| 5.4 | U | Bor besar di Urat Dalam bisa membuka longsoran Gerbang Salju |
| 5.5 | U | Pengawas mengancam meruntuhkan tambang bila ada yang melawan |
| 5.6 | O | Viggo dan bahan peledak yang ia sembunyikan di kaleng biskuit |
| 5.7 | U | **Dungeon Urat Dalam.** Bahan peledak harus dijinakkan dari dalam |
| 5.8 | U | **Bos:** Cacing Bijih, yang bersarang di terowongan bor |
| 5.9 | O | Papan nama semua penambang yang gugur sejak Chapter 1 |
| 5.10 | U | Penambang membawa bor itu ke Northwatch. Brindle bebas |

**6. Lanternfell**

| Story | | Isi |
|---|---|---|
| 6.1 | U | Desa tebing yang lenteranya padam semua. Menyalakannya dilarang |
| 6.2 | U | Dari menara terdengar nyanyian seorang gadis. Warga bilang badai berhenti setiap ia tertidur |
| 6.3 | O | Lotte meramal cuaca dengan tulang ikan, dan tidak pernah salah |
| 6.4 | U | Ia Eirlys, anak penjaga lonceng, pembawa **Winterglass Rune**. Vane menyimpannya sebagai penyulut dan sementara itu memakai kekuatannya |
| 6.5 | U | Menyalakan lentera seluruh desa supaya pasukan penjaga turun dari menara |
| 6.6 | O | Lentera untuk setiap nelayan yang tidak pulang |
| 6.7 | U | **Dungeon Menara Badai** |
| 6.8 | U | **Bos:** Penjaga Badai. Rantai Eirlys diputus dan badai berhenti; ia bergabung |
| 6.9 | O | Lonceng ayah Eirlys dipasang lagi |
| 6.10 | U | Enam kota Utara lama bebas. Jalan di Gerbang Salju dibor, dan **jalur Kursi Kosong mendapat adegan tembakan pertama** |

### Babak 2: Tanah Zepharion (kota 7-10)

**7. Palebridge**

| Story | | Isi |
|---|---|---|
| 7.1 | U | **War Battle 2:** Gerbang Salju Utara |
| 7.2 | U | Kota menutup semua pintu. Anak-anak melempar batu kepada Raiden |
| 7.3 | O | Seorang ibu menanyakan kabar putranya, prajurit di Barat. Jawabannya bergantung pada Chapter 6 |
| 7.4 | U | Roti habis: Dewan menimbun gandum Selatan di gudang sungai |
| 7.5 | U | Maelis berbicara di jembatan (Mahkota), atau warga membacakan pengumuman wafatnya Raja (Kursi Kosong) |
| 7.6 | O | Saskia menyelundupkan obat lewat es, dan meminta ganti yang aneh |
| 7.7 | U | **Dungeon Gua Sungai Beku,** jalan ke gudang di bawah kota |
| 7.8 | U | **Bos:** Ular Sungai Beku |
| 7.9 | O | Lagu pengantar tidur yang sama dinyanyikan di Ishwara dan Palebridge |
| 7.10 | U | Gandum dibagi rata. Palebridge membuka pintunya; **Maelis bergabung** (Mahkota) |

**8. Blackpine**

| Story | | Isi |
|---|---|---|
| 8.1 | U | Hutan hitam dan suara tempa siang malam |
| 8.2 | U | Para pekerja bengkel tidak tahu apa yang mereka buat, atau berkata tidak tahu |
| 8.3 | O | Konrad menolak menebang pohon tertua |
| 8.4 | U | Ottoline, kepala insinyur, menghitung sendiri berapa orang yang akan mati oleh meriamnya |
| 8.5 | U | Membantu para pekerja mogok tanpa ada yang tertangkap |
| 8.6 | O | Surat-surat pekerja yang tidak pernah dikirim |
| 8.7 | U | **Dungeon Tungku Hitam** |
| 8.8 | U | **Bos:** Prototipe Soul Cannon, versi kecil yang bisa berjalan |
| 8.9 | O | Ottoline membakar gambar rancangannya satu per satu |
| 8.10 | U | Tungku padam dan Blackpine bebas. **Jalur Kursi Kosong: tembakan kedua** |

**9. Kingsrest**

| Story | | Isi |
|---|---|---|
| 9.1 | U | Kota janda dan anak prajurit. Hampir tidak ada laki-laki muda |
| 9.2 | U | Aldemar Kaul, Ketua Dewan Bangsawan, memberi penghormatan palsu di makam Raja |
| 9.3 | O | Petronel menjaga makam yang tidak pernah dikunjungi siapa pun |
| 9.4 | U | Varek dan Kael bertemu keluarga teman seregu mereka |
| 9.5 | U | Bukti racun Dewan: daftar belanja tabib istana disimpan di makam Raja kesembilan |
| 9.6 | O | Leopold melukis wajah prajurit yang gugur dari ingatan keluarganya |
| 9.7 | U | **Dungeon Makam Sembilan Raja** |
| 9.8 | U | **Bos:** Raja Pertama, yang menguji siapa yang pantas membuka makamnya |
| 9.9 | O | Menulis nama Roderic dan musuh yang membunuhnya di batu yang sama |
| 9.10 | U | Bukti dibacakan di alun-alun. Kingsrest berhenti mengirim anaknya ke garnisun |

**10. Highmarch**

| Story | | Isi |
|---|---|---|
| 10.1 | U | Wolfspire terlihat untuk pertama kali. Garnisun Highmarch belum menyerang, dan belum menyerah |
| 10.2 | U | Torsten, wakil komandan, meminta bertemu tanpa senjata |
| 10.3 | O | Pertandingan gulat antara dua pasukan yang besok akan berperang |
| 10.4 | U | Vane datang sendiri ke jembatan. Ia dan Raiden berbicara untuk pertama kalinya, tanpa bertarung |
| 10.5 | U | **War Battle 3:** Highmarch. Pasukan Torsten berpihak menurut hasil story 10.2 |
| 10.6 | U | **Bos:** Jenderal Reiss, tangan kanan Vane |
| 10.7 | O | Surat terakhir: tiap anggota party utama menulis satu surat |
| 10.8 | O | Kabar dari lima wilayah: kunjungan singkat para pemimpin kota yang pernah dibantu |
| 10.9 | U | Balairung: rencana penyerangan Wolfspire. Pemain menetapkan siapa memimpin tiga sayap pasukan, yang dipakai di awal Chapter 8 |
| 10.10 | U | Malam terakhir di depan Wolfspire. **Chapter 7 selesai** |

Layar akhir chapter dipindah dari Chapter 6 ke sini. Chapter 6 lalu langsung bersambung ke story 1.1.

## 4. Rekrutan: 30 (15 petarung, 15 spesialis markas)

Nomor Gema yang tersisa tepat 30: 32-36 (Langit) dan 75-99 (Bumi). Tidak ada yang bisa terlewat.

- **Lewat cerita utama (2):** Eirlys (6.8) dan Maelis (7.10, hanya Jalur Mahkota).
- **Opsional (28):** dicari sendiri, dan bisa kapan saja. Ysmay menunjukkan kotanya seperti di Chapter 6.
- **Empat belas orang di wilayah lama** sudah bisa ditemui sejak chapter dimulai.
- **Orang di kota Utara** baru bisa direkrut setelah **kotanya sendiri** bebas. Sebelum itu mereka tampil sebagai warga.
- **Level 5 markas** butuh 81 Gema. Pemain yang merekrut semua orang sebelumnya punya 69, jadi cukup menambah 12.

### Petarung

| Gema | Nama | Asal | Jangkauan | Peran |
|---|---|---|---|---|
| 33 | **Eirlys** | Lanternfell | `L` | Penyihir es, **Rune Purba Winterglass** |
| 34 | Torsten | Highmarch | `M` | Tombak dan perisai, penahan serangan |
| 35 | Juna | Ishwara | `L` | Ketapel, cepat dan kritikal tinggi |
| 75 | Hakon | Thornwick | `S` | Tongkat gembala, HP tinggi |
| 76 | Freyda | Oakhaven | `M` | Harpun, damage besar dan lambat |
| 77 | Ansel | Embermoor | `S` | Sabit gambut, keberuntungan tinggi |
| 78 | Viggo | Brindle | `L` | Pelempar bahan peledak |
| 79 | Saskia | Palebridge | `S` | Dua pisau, paling cepat di chapter ini |
| 80 | Konrad | Blackpine | `S` | Kapak besar, penahan serangan |
| 81 | Petronel | Kingsrest | `M` | Halberd, seimbang fisik dan sihir |
| 82 | Corwen | Sylvanveil (Barat) | `L` | Elf, penyihir angin |
| 83 | Gareth | Gildencross (Central) | `S` | Pedang dan perisai, bekas pengawal lelang |
| 84 | Tarn | Howlfen (Timur) | `S` | Lycanthrope, petarung tangan kosong |
| 85 | Dunya | Sunscar Terrace (Timur) | `L` | Penyihir cahaya |
| 86 | Vigdis | Cinderhold (Selatan) | `M` | Dwarf, palu bergagang panjang |

### Spesialis dan fungsinya

Semua ruangan yang sekarang hanya hiasan mendapat fungsi. Ruang bawah tanah diperluas dari satu ruangan menjadi empat.

| Gema | Nama | Asal | Tempat di markas | Fungsi |
|---|---|---|---|---|
| 87 | Maud | Misstown | Ruang bawah tanah: pemandian | Mandi sekali tiap bermalam: lima pertarungan berikutnya dimulai dengan penghalang kecil |
| 88 | Oskar | Oakhaven | Ruang bawah tanah: danau | Memancing. Ikannya bisa dijual atau dimasak Jossa menjadi hidangan baru |
| 89 | Ottoline | Blackpine | Ruang bawah tanah: bengkel daur ulang | **Daur ulang:** tiga bagian set dilebur menjadi satu perlengkapan istimewa acak (bagian 4A) |
| 90 | Imke | Ravenholt | Ruang bawah tanah: gudang | Mengambilkan isi peti di dungeon yang sudah tertutup |
| 91 | Rosalba | Palmreach | Sayap kiri, Aula Makan | Malam cerita: mempertemukan dua Gema dan membuka Resonansi baru |
| 92 | Matthis | Ishwara | Sayap kiri, Perpustakaan | Membacakan buku yang ditemukan pemain; tiap buku menaikkan satu statistik selamanya |
| 93 | Nadja | Dawnspire | Halaman, di sebelah kebun Oswin | **Peternakan:** memelihara hewan yang memberi hasil tiap bermalam (bagian 4B) |
| 94 | Basilio | Brineport | Sayap kanan, Pasar Dalam | Jual beli barang dagangan antarkota dengan harga yang berubah tiap bermalam |
| 95 | Quentin | Valenport | Sayap kanan, Pasar Dalam | Lelang tiga barang langka, berganti tiap bermalam |
| 32 | **Maelis** | Zepharion | Sayap kanan, Kamar Tamu Kehormatan | Satu pasukan musuh menyerah di awal tiap War Battle melawan Zepharion |
| 36 | Bastien | Aethelgard | Sayap kanan, Galeri Bendera | **Medali:** pencapaian pemain (misalnya mengalahkan 20 bos) memberi medali; tiap petarung memakai satu, dengan bonus kecil |
| 96 | Emeline | Caelum-Spire | Sayap kanan Lantai 4 | Mengukir Rune: satu charge tambahan di satu level, sekali untuk tiap petarung |
| 97 | Leopold | Kingsrest | Sayap kanan Lantai 4, Ruang Lukis | Mengganti warna bingkai dialog dan menu |
| 98 | Lotte | Lanternfell | Sayap kiri, Asrama | **Lentera sihir:** menyimpan satu sihir dari Rune milik party ke dalam lentera, yang bisa dipakai siapa pun sekali di pertarungan; paling banyak tiga lentera |
| 99 | Ferran | Willowmere | Sayap kanan Lantai 4, Menara Pandang | Elang kurir: membeli ramuan dari toko markas di mana pun, juga di dalam dungeon, sekali tiap bermalam |

**Keseimbangan:** bos ditala tanpa perlengkapan istimewa, medali, dan lentera sihir, karena ketiganya opsional. Bonusnya diuji supaya bos tidak menjadi terlalu mudah.

**Tentang Level 5:** di game sekarang perluasan sayap **kiri** terbuka di Level 4, dan sayap **kanan** (serta kanan Lantai 4) di Level 5. Rancangan ini tidak mengubahnya. Spesialis yang ruangannya belum terbuka berdiri di tempat acak, dan fungsinya menunggu sampai ruangannya siap.

### 4A. Daur ulang Ottoline

**Bahan:** tiga bagian set apa saja (Taring Bulan, Cermin Danau, Janji Besi, Embun Lumut, Penunggang Terakhir, Percik Abadi, Arus Ganda, Duri Balasan, dan dua set baru Chapter 7), ditambah 5.000 Potch. Perlengkapan istimewa yang tidak disukai juga bisa menjadi bahan, dihitung sebagai satu bagian. Perlengkapan toko, Key Item, dan yang sedang dipakai tidak bisa dilebur.

**Hasil:** satu perlengkapan dari daftar di bawah, dengan peluang **Langka 60%, Istimewa 32%, Legendaris 8%**.

- Yang belum dimiliki selalu didahulukan di tingkat yang keluar. Barang kembar baru muncul setelah satu tingkat lengkap.
- Hasilnya sudah ditentukan di simpanan, jadi memuat ulang tidak mengubahnya.
- Pemain melihat bahan, biaya, dan peluangnya sebelum menekan tombol, lalu dimintai konfirmasi. Bahan yang dilebur tidak bisa kembali.
- Tidak tumpang tindih dengan Rikkit: Rikkit menukar satu bagian set dengan bagian set lain yang **dipilih** pemain, sedangkan Ottoline memberi barang **acak** yang tidak ada di tempat lain.

**Daftar perlengkapan istimewa (24).** Tidak dijual, tidak ada di peti, dan tidak dijatuhkan monster. Efeknya langsung aktif dari satu barang, tanpa perlu melengkapi set.

| No. | Tingkat | Nama | Slot | Statistik | Efek | Tipe efek |
|---|---|---|---|---|---|---|
| 1 | Langka | Topi Jerami Oswin | Kepala | DEF 26, MDF 12, LCK 8 | Memulihkan 3% HP tiap giliran | `turn_regeneration` |
| 2 | Langka | Kacamata Juru Lelang | Kepala | DEF 25, MDF 13, LCK 6 | Potch dari pertarungan +15% | `potch_bonus` (baru) |
| 3 | Langka | Helm Kaleng Biskuit | Kepala | DEF 32, MDF 9 | Damage fisik yang diterima -6% | `damage_reduction` |
| 4 | Langka | Celemek Tukang Lebur | Badan | DEF 46, MDF 15 | Damage sihir yang diterima -10% | `magic_damage_reduction` |
| 5 | Langka | Rompi Pelana Bekas | Badan | DEF 44, MDF 13, SPD 5 | Peluang 15% membalas serangan jarak dekat | `counter_chance` |
| 6 | Langka | Mantel Surat Kilat | Badan | DEF 42, MDF 14, SPD 8 | EXP pemakainya +15% | `experience_bonus` (baru) |
| 7 | Langka | Jubah Tirai Panggung | Badan | DEF 40, MDF 20, MGC 6 | Kekuatan sihir +6% | `magic_power_bonus` |
| 8 | Langka | Sandal Juru Masak | Sepatu | DEF 25, MDF 8, SPD 7 | Memulihkan 2% HP tiap giliran | `turn_regeneration` |
| 9 | Langka | Sepatu Pemetik Buah | Sepatu | DEF 24, MDF 7, SPD 11 | Peluang kritikal +5% | `critical_chance_bonus` |
| 10 | Langka | Sepatu Tapal Karat | Sepatu | DEF 29, MDF 6, SPD 4 | Memantulkan 8% damage | `damage_reflect` |
| 11 | Langka | Perisai Tutup Kuali | Perisai | DEF 32, MDF 11, tangkis 12% | Memantulkan 10% damage | `damage_reflect` |
| 12 | Langka | Perisai Papan Nama | Perisai | DEF 34, MDF 9, tangkis 15% | Damage fisik yang diterima -5% | `damage_reduction` |
| 13 | Istimewa | Topeng Kaca Retak | Kepala | DEF 28, MDF 12, SKL 6 | Peluang kritikal +12% | `critical_chance_bonus` |
| 14 | Istimewa | Lingkar Lentera Padam | Kepala | DEF 27, MDF 17, MGC 9 | Peluang 15% sihir tidak memakai MP | `charge_save_chance` |
| 15 | Istimewa | Zirah Jam Pasir | Badan | DEF 50, MDF 16 | Memulai pertarungan dengan penghalang 15% HP | `opening_barrier` (baru) |
| 16 | Istimewa | Jubah Benang Merah | Badan | DEF 45, MDF 18, PWR 5 | Memulihkan 10% dari damage serangan senjata | `life_steal` |
| 17 | Istimewa | Sepatu Bulu Serigala | Sepatu | DEF 28, MDF 8, SPD 12 | Peluang 15% menyerang sekali lagi | `double_strike_chance` |
| 18 | Istimewa | Sepatu Langkah Terakhir | Sepatu | DEF 29, MDF 9, SPD 6 | Damage senjata naik sampai 25% seiring HP berkurang | `low_hp_power` |
| 19 | Istimewa | Sepatu Salju Pertama | Sepatu | DEF 27, MDF 13, SPD 8, MGC 5 | Mengalahkan musuh memulihkan 1 MP | `kill_charge` |
| 20 | Istimewa | Perisai Cermin Kembar | Perisai | DEF 36, MDF 18, tangkis 16% | Damage sihir yang diterima -15% | `magic_damage_reduction` |
| 21 | Legendaris | Mahkota Tanpa Kerajaan | Kepala | DEF 33, MDF 18, semua statistik lain +4 | Seluruh party memulihkan 3% HP tiap ronde | `team_regeneration` |
| 22 | Legendaris | Zirah Seratus Nama | Badan | DEF 58, MDF 20, HP 80 | Sekali tiap pertarungan, bangkit dengan 25% HP | `last_stand` |
| 23 | Legendaris | Sepatu Penempuh Benua | Sepatu | DEF 32, MDF 12, SPD 16 | Peluang 20% menyerang sekali lagi | `double_strike_chance` |
| 24 | Legendaris | Perisai Pintu Rumah Raiden | Perisai | DEF 42, MDF 16, tangkis 20% | Damage fisik yang diterima -12% | `damage_reduction` |

- **Statistiknya** sedikit di atas toko terakhir Chapter 6 (kepala DEF 31, badan 49, sepatu 28, perisai 34). Angka akhirnya dicocokkan setelah toko Chapter 7 ada.
- **Yang perlu dibuat:** efek pasif pada satu barang (sekarang hanya pada set dan Rune) dan tiga tipe baru: `potch_bonus`, `experience_bonus`, dan `opening_barrier`. Efek bertipe sama dijumlahkan, dengan batas yang sudah berlaku.

### 4B. Peternakan Nadja

Kandangnya ada di halaman markas. Hewannya dibeli dari warga kota lain atau didapat dari cerita opsional, lalu tampak berjalan di dalam pagar.

| Hewan | Didapat di | Hasil | Waktu | Kegunaan |
|---|---|---|---|---|
| Ayam | Solis-Acre | Telur | Tiap bermalam | Item pemulih HP kecil, bahan hidangan Jossa |
| Kambing | Ironhollow | Susu | Tiap bermalam | Memulihkan HP satu anggota, bahan hidangan |
| Sapi | Amberfield | Keju | Dua kali bermalam | Item pemulih HP besar, bahan hidangan |
| Lebah | Willowmere | Madu | Dua kali bermalam | Memulihkan MP, harga jual tinggi |
| Domba | Thornwick (story 2.3) | Wol | Tiga kali bermalam | Barang dagangan termahal untuk Basilio |
| Unta | Dustmarch | Kantong air gurun | Tiga kali bermalam | Item yang memulihkan HP seluruh party |

- **Kandang:** mulai dengan tiga tempat. Menjadi enam dengan membayar Potch.
- **Pakan:** dibayar Potch sekali untuk beberapa malam. Hewan yang tidak diberi pakan berhenti memberi hasil, tetapi tidak pernah mati atau kabur.
- **Kedekatan:** mengelus hewan sekali tiap bermalam menaikkan kedekatannya. Pada tingkat tertinggi hasilnya dua kali lipat.
- **Hidangan baru Jossa** dari hasil ternak dan ikan Oskar: tiga resep, dengan aturan satu hidangan tiap bermalam yang sama.
- **Gambar:** hewan dibuat dengan skrip yang sama seperti kuda, rusa, dan unta (`tools/animal_sprites.py`); sprite unta sudah ada.

### Winterglass Rune (Rune Purba)

Terkunci pada Eirlys. Cirinya menahan waktu musuh, hal yang belum dimiliki Rune lain.

| Level | Nama | Efek |
|---|---|---|
| 1 | Hujan Kaca | Damage es ke satu musuh |
| 2 | Jendela Musim Dingin | Penghalang untuk seluruh party |
| 3 | Sungai Berhenti | Damage ke satu baris, dan sasarannya kehilangan satu giliran |
| 4 | Malam Tanpa Fajar | Damage ke semua musuh, dan semuanya kehilangan satu giliran |

Bos yang bertindak dua kali tiap ronde hanya kehilangan salah satunya, dan tidak bisa dikenai dua ronde berturut-turut.

## 5. Gugurnya Seraphine dan Evander (Jalur Kursi Kosong)

Keduanya tidak pernah direkrut di jalur ini, jadi tidak ada anggota party, perlengkapan, atau Gema yang hilang. Yang hilang adalah kesempatan menolong mereka.

| Kejadian | Isi |
|---|---|
| 6.2-6.4 | Eirlys mendengar dua tahanan lain dibawa pergi. Seraphine merawat lukanya semalam sebelum itu |
| **6.10: tembakan pertama** | Langit menyala. Gerbang Salju Utara lenyap bersama prajurit Zepharion yang menjaganya. Seraphine yang menjadi penyulutnya |
| 7.5 | Raja wafat dan Vane menjadi Kaisar |
| 8.4 | Ottoline menyimpan buku catatan: nama penyulut pertama, penyulut kedua, dan baris ketiga yang masih kosong untuk Eirlys |
| **8.10: tembakan kedua** | Evander. Sasarannya danau beku tempat para pembelot bersembunyi. Ottoline berkata apinya padam lebih cepat, karena Evander melawan dari dalam |
| 9.9 | Nama mereka ditulis di batu Kingsrest. Yumi membawa dua mangkuk dari Balairung |
| 10.4 | Vane menyebut keduanya dengan nama lengkap. Ia ingat semuanya, dan tetap akan melakukannya lagi |

Tembakan tidak diperlihatkan mengenai orang: yang tampak cahaya di langit, lalu sunyi, lalu kabarnya. Di Jalur Mahkota meriam belum selesai, dan adegan yang sama diganti kabar persiapannya.

Kalimat Hadrik di `ch6_s29_d_free` ("Aku mengirim dua") sudah cocok dan tidak perlu diubah.

## 6. Dungeon

Enam, masing-masing enam layar utama, dua cabang tiga layar, satu teka-teki di layar 5, dan satu jalan pintas bertuas. Semuanya punya lokasi sendiri di World Map, susunan layarnya berbeda, dan teka-tekinya masuk `build_puzzles.py` supaya dipastikan punya satu jawaban.

| Dungeon | Kota | Teka-teki layar 5 | Bos |
|---|---|---|---|
| Terowongan Gambut | Embermoor | Asap berat dan ringan: tiga lubang angin menentukan lorong mana yang bisa dilewati | Raja Lumpur |
| Urat Dalam | Brindle | Menjinakkan sumbu peledak: urutan memotong dari catatan para penambang | Cacing Bijih |
| Menara Badai | Lanternfell | Lentera berwarna dan kaca pembias | Penjaga Badai |
| Gua Sungai Beku | Palebridge | Balok es yang meluncur sampai menabrak sesuatu | Ular Sungai Beku |
| Tungku Hitam | Blackpine | Menyeimbangkan tekanan empat ketel | Prototipe Soul Cannon |
| Makam Sembilan Raja | Kingsrest | Menyusun sembilan Raja menurut petunjuk silsilah | Raja Pertama |

## 7. Kekuatan dan isi lain

- **Level:** mulai sekitar Lv 38, selesai sekitar Lv 50. Wilayah lama Utara diberi monster baru sejak `ch7_started`, karena monster Chapter 1 di sana Lv 3-9.
- **Bos:** sepuluh (enam dungeon dan empat di kota), ditala dengan cara yang sama: pemain aktif menang 60-90%, Auto Battle umumnya kalah.
- **War Battle:** tiga (Oakhaven, Gerbang Salju, Highmarch).
- **Tempa:** senjata Lv 16-18. **Set perlengkapan:** dua set baru, di dungeon Zepharion.
- **Patroli dan persembunyian** mengikuti pola kota Barat di Chapter 6.
- **Demo:** tidak berubah, tetap sampai Chapter 5.
- **Gambar yang dibutuhkan:** 30 rekrutan (Maelis sudah ada sebagian), 10 bos, sekitar 12 monster, dan warga tujuh kota baru. Prompt disiapkan tiap tahap, dan gambar pengganti dipakai sampai yang asli ada.

## 8. Urutan pengerjaan

Tiap tahap selesai dalam keadaan bisa dimainkan dan diuji, lalu bisa di-commit sendiri.

| Tahap | Isi |
|---|---|
| 1 | Data 30 rekrutan, Winterglass Rune (efek kehilangan giliran), sambungan Chapter 6 ke 7, perluasan peta Utara lama |
| 2 | 14 rekrutan di wilayah lama, ruang bawah tanah baru, dan fungsi spesialisnya |
| 3 | Ishwara dan Thornwick |
| 4 | Oakhaven (War Battle 1) dan Embermoor (dungeon 1) |
| 5 | Brindle (dungeon 2) dan Lanternfell (dungeon 3) |
| 6 | Peta Zepharion, Gerbang Salju (War Battle 2), dan Palebridge (dungeon 4) |
| 7 | Blackpine (dungeon 5) dan Kingsrest (dungeon 6) |
| 8 | Highmarch (War Battle 3), persiapan penyerangan, dan layar akhir |
| 9 | Uji keseimbangan dan alur penuh di kedua jalur |

Jalur Mahkota dibuat lebih dulu di tiap tahap, lalu baris dan adegan Jalur Kursi Kosong ditambahkan sebelum tahap itu dianggap selesai.

## 9. Yang berubah dari rancangan lama

`docs/ch5_ch6_branches.md` menaruh penyusupan istana, penawar Raja, dan gugurnya sebagian tokoh di Chapter 7. Karena chapter ini sekarang berakhir pada persiapan penyerangan, penyusupan istana, penyelamatan Raja, pembebasan Maelis (Kursi Kosong), duel Vane, dan bos terakhir semuanya pindah ke Chapter 8.
