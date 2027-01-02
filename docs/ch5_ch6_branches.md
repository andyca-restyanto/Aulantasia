# Percabangan Cerita dan Ending

> **Pergeseran chapter (29 Desember 2026):** Chapter 6 sekarang berisi pembebasan Barat (`docs/ch6_design.md`). Peta dan alurnya sama untuk kedua jalur, tetapi di Jalur Kursi Kosong Seraphine, Leoric, Samir, dan Evander tidak bisa direkrut, dan Garrick selalu selamat (bagian 15 dokumen itu). Karena itu cerita Zepharion di dokumen ini menjadi Chapter 7 dan penutupnya Chapter 8. Maelis direkrut di Chapter 7, hanya di Jalur Mahkota. Bila Garrick gugur di Chapter 6, Gema paling banyak 98 dan ending baik tertutup juga di Jalur Mahkota.

> **Rancangan Chapter 7 (2 Januari 2027)** ada di `docs/ch7_design.md`. Isi Chapter 7 di bagian 3 dan 4 dokumen ini sudah digantikan, dan penyusupan istana pindah ke Chapter 8.

Status: **rancangan** (23 Desember 2026). Cerita bercabang lewat **satu pilihan dialog pemain** di akhir Chapter 5 (story 5.8.9). Isi Chapter 5 ada di `docs/ch5_design.md` dan sama untuk semua pemain sampai pilihan itu.

## 1. Bagan

```text
Chapter 5 (sama untuk semua)
        |
5.8.9: "Kita antar kamu pulang" atau "Kita kejar Vane dulu"?
        |
        +-- Antar Maelis --> Jalur Mahkota --+-- 99 Gema --> Ending Baik: Panen di Ishwara
        |                                   +-- di bawah 99 --> Ending Biasa: Kursi yang Ditinggalkan
        |
        +-- Kejar Vane ----> Jalur Kursi Kosong ------------> Sad Ending: Satu Mangkuk Lebih
```

| | **Jalur Mahkota** (jalur utama) | **Jalur Kursi Kosong** (sad ending) |
|---|---|---|
| Pilihan pemain | Mengantar Maelis menyelamatkan Raja | Mengejar Vane selagi meriamnya rusak |
| Flag | `ch5_route_crown` | `ch5_route_empty_chair` |
| Raja Zepharion | Masih bisa diselamatkan | Meninggal |
| Maelis | Direkrut di Chapter 7 | Pulang sendiri, lalu ditawan |
| Vane | Tahu ia ditipu Dewan | Merebut takhta |
| Bos terakhir | Aldemar Kaul, Ketua Dewan Bangsawan | Kaisar Vane |
| Ending | Baik atau biasa | Sedih |

## 2. Pilihan pemain (5.8.9)

Terjadi setelah War Battle Ravenholt, sesudah Maelis menyebut namanya dan Varek membacakan resep obat Raja.

> **Maelis:** Ayahku masih hidup, tapi obat itu dikirim tiap bulan. Aku harus pulang sebelum kiriman berikutnya.
> **Kael:** Vane lewat jalan yang sama, dan meriamnya sedang rusak. Kesempatan seperti ini tidak datang dua kali.
> **Cassian:** Pasukan kita cuma cukup buat satu tujuan. Kamu yang pilih, Raiden.
>
> - **"Kita antar kamu pulang, Maelis."**
> - **"Kita kejar Vane dulu."**

Kedua pilihan terdengar masuk akal. Yang kedua bukan pilihan jahat: Raiden ingin perang cepat selesai, tetapi untuk pertama kalinya ia membiarkan seseorang pergi sendirian.

**Konfirmasi.** Karena tidak bisa diubah, pilihan mana pun ditanyakan sekali lagi:

> **Yumi:** Sekali kita berangkat, nggak ada jalan balik. Yakin?
>
> - **"Yakin."**
> - **"Aku pikir-pikir dulu."** (kembali; pemain bisa menyimpan di penginapan, lalu bicara lagi dengan Maelis)

**Petunjuk yang adil.** Sebelum titik ini, tiga adegan sudah menunjukkan apa akibatnya meninggalkan orang:
- 5.3.6: warga Willowmere hampir berperang karena tidak ada yang menemani mereka bertanya.
- 5.6.4: Hargrim menjaga lorong kosong karena dulu ia datang terlambat.
- 5.7.9: isi Piagam Pembebasan, "tidak ada yang pulang sebelum semua bisa pulang". Mengejar Vane berarti melanggarnya.

### Balasan setelah memilih

> **(Antar Maelis) Maelis:** ...Aku sudah siap berangkat sendiri. Makasih.

> **(Kejar Vane) Maelis:** Nggak apa-apa. Aku sudah biasa pulang sendirian.
> **Raiden:** (Dia tersenyum. Rasanya ada yang salah.)

## 3. Jalur Mahkota

**Chapter 7: Salju di Atas Mahkota**
- Pasukan Pembebasan melewati Gerbang Salju Utara (`ch6_north_border_open`) masuk ke Zepharion bersama Maelis, yang bergabung sebagai Gema Langit.
- Rakyat Zepharion ternyata juga lapar dan takut. Tiap kota punya komandan yang harus diyakinkan dengan bukti, bukan selalu dikalahkan.
- Mira, Bramwell, dan peramu dari Timur membuat penawar. Party menyusup ke istana untuk memberikannya kepada Raja.
- Vane menemukan sendiri bahwa Dewan meracuni Raja yang ia bela.

**Chapter 8: Pulang**
- Dewan Bangsawan merebut meriam dan mengarahkannya ke ibu kota mereka sendiri.
- Duel terakhir dengan Vane, yang tidak meminta maaf dan tidak berharap dimaafkan.
- Bos terakhir: Aldemar Kaul, menyatu dengan inti Soul Cannon.

| Ending | Syarat | Isi |
|---|---|---|
| **Biasa: Kursi yang Ditinggalkan** | Di bawah 99 Gema | Raja sempat menyerahkan mahkota kepada Maelis, lalu meninggal. Vane tewas menahan meriam. Raiden menolak takhta. Perang selesai, tetapi beberapa kursi di Aethel-Crown tetap kosong |
| **Baik: Panen di Ishwara** | 99 Gema | Semua orang memikul segel bersama saat memadamkan meriam. Raja selamat. Vane diadili dan mendengar nama orang-orang Ishwara dibacakan. Raiden pulang, dan cerita ditutup dengan pesta panen seperti di awal permainan |

## 4. Jalur Kursi Kosong

**Chapter 7: Suara yang Hilang**
- Pasukan mengejar Vane lewat Gerbang Salju Utara. Mereka menemukan perkemahannya kosong: ia sudah memancing mereka menjauh dari ibu kota.
- Kabar datang terlambat. Raja meninggal, Maelis ditawan, dan Vane menghukum Dewan Bangsawan lalu mengangkat dirinya menjadi Kaisar.
- Meriam menembak penuh untuk pertama kalinya, ke Gerbang Northwatch yang baru dikosongkan. Sebagian kota memilih menyerah.
- Suara dalam segel, yaitu orang-orang yang berdiri di samping Raiden, mulai hilang satu per satu.

**Chapter 8: Tanpa Mahkota**
- Party masuk ke ibu kota yang hampir kosong dan membebaskan Maelis. Ia tidak marah, dan itu lebih berat bagi Raiden.
- Bos terakhir: Kaisar Vane, yang memaksakan Rune Purba ke tangannya untuk menyulut meriam.
- Setelah Vane kalah, meriam sudah telanjur menyala. Ia hanya bisa dimatikan dari ruang isinya, dan yang masuk harus membawa segel.

### Sad Ending: Satu Mangkuk Lebih

1. Raiden mengunci pintu ruang isi dari dalam. Yumi memukul pintu itu dari luar.

   > **Yumi:** Buka! Kamu janji nggak pergi sendirian!
   > **Raiden:** Tolong jagain pintu rumahku. Suka macet.

2. Cahayanya padam. Soul Cannon tidak pernah menyala lagi. Raiden tidak keluar.
3. Setahun kemudian, pesta panen pertama di Ishwara. Orang-orang yang masih ada duduk melingkari api unggun. Pak Sardi menghitung mangkuk, dan jumlahnya kelebihan satu. Tidak ada yang mengoreksinya.
4. Soren berjaga menghadap jalan ke desa. Yumi memperbaiki pintu rumah Raiden, lalu membiarkannya terbuka.
5. Layar gelap. Terdengar satu suara dari dalam segel, dan kali ini suaranya Raiden: "Aku di sini."

Tidak ada yang menyalahkan pemain. Akhirnya sedih karena Raiden melindungi semua orang kecuali dirinya, persis seperti yang selalu dilarang teman-temannya.

**Tidak ada ending 99 di jalur ini.** Maelis memegang salah satu dari 99 Gema dan tidak bisa direkrut di sini, begitu juga Seraphine, Leoric, Samir, dan Evander sejak Chapter 6, jadi jumlahnya paling banyak 94. Prasasti Cakrawala tidak menjelaskannya, cukup terlihat dari tempat-tempat yang kosong.

## 5. Aturan teknis

- **Data pilihan:** dua `choices` di node terakhir `ch5_s8_09_south_stands`, masing-masing menuju node konfirmasinya. Flag jalur baru dinyalakan aksi pilihan "Yakin.", bersama `ch5_completed`.
- **Hanya satu jalur:** `trigger_condition` dialog pilihan memakai `blocked_by_flag` `ch5_completed`, jadi pilihan tidak pernah muncul dua kali dan kedua flag tidak pernah menyala bersamaan.
- **"Aku pikir-pikir dulu"** tidak menyalakan flag apa pun. War Battle tidak terulang karena kemenangannya punya flag sendiri; Maelis berdiri di alun-alun Ravenholt untuk memulai lagi dialognya.
- **Dialog Chapter 7 dan 8** memakai `required_flag` jalurnya. Adegan yang sama untuk kedua jalur ditulis sekali, dengan baris bersyarat (`condition`) untuk reaksi yang berbeda.
- **Tokoh kunci:** `story_party.json` punya fase terpisah untuk tiap jalur.
- **Rekrutan lain** Chapter 7 dan 8 tersedia di kedua jalur, kecuali Maelis. Seraphine dan Evander ditawan Vane di Utara pada Jalur Kursi Kosong, dan kedatangan mereka di Chapter 7 belum dirancang.
- **Simpanan:** sebelum bos terakhir ada titik simpan, dan kartu slot simpanan menampilkan nama jalurnya. Pemain yang ingin melihat ending lain memakai simpanan sebelum 5.8.9.

### Menghemat pekerjaan

Kedua jalur memakai peta, dungeon, dan monster Utara yang **sama**. Yang berbeda hanya:

| Berbeda | Dipakai bersama |
|---|---|
| Dialog utama, urutan kunjungan, dan suasana kota lewat flag (ramai atau kosong) | Semua kota dan dungeon Utara |
| Bos terakhir dan adegan ending | Rekrutan, toko, sampingan |
| Satu War Battle tambahan per jalur | Markas Aethel-Crown (tidak ada versi rusak) |

Perkiraannya, jalur kedua menambah sekitar sepertiga pekerjaan Chapter 7 dan 8, bukan dua kali lipat. Jalur Mahkota dibuat dan diuji lebih dulu.
