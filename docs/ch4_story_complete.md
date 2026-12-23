# Chapter 4: Fajar di Timur Aulantasia, Naskah Lengkap

Dokumen naskah pelaksanaan Chapter 4. Struktur, roster, angka bos, tempa, dan markas tetap mengikuti `docs/ch4_design.md`; dokumen ini melengkapinya dengan isi tiap story, objektif, syarat pemicu, hadiah, dungeon, War Battle, dan langkah rekrutmen. Chapter 1, cerita inti Chapter 2, dan story serta aturan markas Chapter 3 tidak diubah.

**Status.** Tahap 1 (story 4.1.1 sampai 4.1.6, dungeon Rantai Sungai Timur, War Battle arungan, sub-story Wren) Tahap 2 (4.2.1 sampai 4.2.6, Gudang Garam Bawah, War Battle pelabuhan, sub-story Nerys), Tahap 3 (4.3.1 sampai 4.3.6, Kolam Bulan Tenggelam, War Battle Howlfen, sub-story Ulva), Tahap 4 (4.4.1 sampai 4.4.6, Tambang Kelabu, War Battle lorong, sub-story Skrit), dan Tahap 5 (4.5.1 sampai 4.5.6, Tujuh Menara, War Battle Dawnspire, sub-story Aurel) sudah dibuat dan diuji. Adegan markas (bagian 10) masih rancangan dan opsional. Nama yang belum ada di data ditandai *(baru)*.

## 0. Aturan penulisan

- **Nomor objektif** `4.{tahap}.{nomor}` sama dengan ID dialog `ch4_s{tahap}_{nomor}_{nama}`. Teks objektif ditulis di `objectives` pada `eastern_map` di `maps.json` (kota Timur meminjamnya lewat `objectives_of`), maksimal sekitar 90 huruf: alasan, lalu arah.
- **Penjaga anti-ulang.** Setiap story punya `trigger_condition` dengan `blocked_by_flag` = flag selesainya sendiri. Dialog rekrut memakai `not_recruited`. Langkah sub-story memakai `blocked_by_flag` = flag langkah berikutnya. Jangan mengandalkan `StoryTrigger` sekali pakai; syaratnya selalu di data.
- **Pemicu.** `StoryTrigger` (area) atau `triggers_on_map_entered` untuk adegan yang bersambung saat peta dimuat; tepi area minimal 1,5 unit dari semua `spawns` peta itu. Story yang dimulai dengan berbicara memakai `dialogue_ids` NPC-nya. Adegan markas dipasang di `CastleEventHall.tscn` dan didaftarkan di `event_hall.dialogues` (`castle.json`).
- **Pertarungan dan War Battle** dimulai lewat aksi `start_battle` / `start_war_battle` dengan `on_win_dialogue`. Flag kemenangan memakai `victory_flag` encounter, bukan aksi di dialog kemenangan. Sesudahnya `SceneFlow` melepas kunci pindah map sendiri; dialog lanjutan tidak boleh memasang kunci baru.
- **Pemeran.** Tokoh yang sudah ada di tempat dipasang sebagai `NPC.tscn` dengan `required_flag`/`blocked_by_flag`; `DialogueActor` hanya untuk yang datang (dari pintu, gerbang, atau luar layar). Peta dengan dialog rombongan wajib punya `DialogueFacing`.
- **Gaya.** Santai ("aku/kamu", "nggak"). Pejabat Regent, Serikat Garam, dan prajurit Zepharion memakai "kau/tidak", begitu juga Kael dan Aldric. Kobold bicara cepat, kalimat pendek, suka menghitung. Lycanthrope pendek dan lugas.
- **Hadiah.** Potch dan item lewat `give_item` (popup otomatis); Key Item lewat `give_item` juga (`KeyItemPopup`). Total hadiah story sekitar 14.000 Potch, ditambah hadiah pertarungan dan peti, supaya senjata Lv 7 terjangkau sebelum tahap 4 (lihat bagian 8 `ch4_design.md`).

## 1. Peta alur dan rantai flag

| No. | ID dialog | Tempat | Syarat utama (`required_flag`) | Flag selesai |
|---|---|---|---|---|
| 4.1.1 | `ch4_s1_01_eastern_landing` | `EasternConvoy.tscn` | `ch3_completed` (lewat `change_scene`) | `ch4_started` |
| 4.1.2 | `ch4_s1_02_ford_toll` | `EastwatchFord.tscn` | `ch4_started` | `ch4_ford_arrived`, `ch4_stage1_intro_done` |
| 4.1.3 | `ch4_s1_03_plague_tents` | `HollowRoad.tscn` | `ch4_edda_joined` | `ch4_hollow_arrived`, `ch4_sub_wren_open` |
| 4.1.4 | `ch4_s1_04_hollow_council` | `OakhavenHollow.tscn` | `ch4_hollow_arrived` | `ch4_hollow_council_done` |
| 4.1.5 | `ch4_s1_05_chain_post` | Dungeon Rantai Sungai Timur | `ch4_hollow_council_done` | `ch4_ledger_found` |
| 4.1.6 | `ch4_s1_06_river_unchained` | `EastwatchFord.tscn` | `ch4_ledger_found` | `ch4_ford_cleared`, `ch4_hollow_cleared`, `ch4_river_east_open` |
| 4.2.1 | `ch4_s2_01_brineport_fog` | `Brineport.tscn` | `ch4_hollow_cleared` | `ch4_brineport_arrived`, `ch4_sub_nerys_open` |
| 4.2.2 | `ch4_s2_02_rusty_lantern` | `BrineportInn.tscn` | `ch4_brineport_arrived` | `ch4_inn_refugees_seen` *(baru)*; rekrut Marlow → `ch4_marlow_joined` |
| 4.2.3 | `ch4_s2_03_guild_hearing` | `BrineportGuildHall.tscn` *(baru)* | `ch4_marlow_joined` | `ch4_guild_heard` |
| 4.2.4 | `ch4_s2_04_false_manifest` | `BrineportCustoms.tscn` *(baru)* | `ch4_guild_heard` | `ch4_manifest_compared` |
| 4.2.5 | `ch4_s2_05_salt_vault` | Dungeon Gudang Garam Bawah | `ch4_manifest_compared` | `ch4_blood_moon_found` |
| 4.2.6 | `ch4_s2_06_harbor_blockade` | `Brineport.tscn`, dermaga | `ch4_blood_moon_found` | `ch4_brineport_sealed` |
| 4.3.1 | `ch4_s3_01_swamp_edge` | `Howlfen.tscn` | `ch4_brineport_sealed` | `ch4_howlfen_entered`, `ch4_sub_ulva_open` |
| 4.3.2 | `ch4_s3_02_stone_ring` | `Howlfen.tscn`, lingkar batu | `ch4_howlfen_entered` | `ch4_fenrik_beaten` (`victory_flag`) |
| 4.3.3 | `ch4_s3_03_fenrik_bottle` | `Howlfen.tscn`, lingkar batu | `ch4_fenrik_beaten` | rekrut Fenrik → `ch4_fenrik_joined` |
| 4.3.4 | `ch4_s3_04_moonmad_night` | `Howlfen.tscn`, kolam bulan | `ch4_fenrik_joined` | `ch4_howlfen_full_moon` |
| 4.3.5 | `ch4_s3_05_sunken_pool` | Dungeon Kolam Bulan Tenggelam | `ch4_howlfen_full_moon` | `ch4_moonmad_cured` |
| 4.3.6 | `ch4_s3_06_howlfen_siege` | `Howlfen.tscn`, tepi rawa | `ch4_moonmad_cured` | `ch4_howlfen_siege_won` |
| 4.4.1 | `ch4_s4_01_burrowdeep_gate` | `Burrowdeep.tscn` | `ch4_howlfen_siege_won` | `ch4_burrowdeep_arrived`, `ch4_sub_skrit_open` |
| 4.4.2 | `ch4_s4_02_gravel_market` | `Burrowdeep.tscn`, pasar kerikil | `ch4_burrowdeep_arrived` | rekrut Corvina → `ch4_corvina_joined` |
| 4.4.3 | `ch4_s4_03_burrow_moot` | `BurrowdeepMoot.tscn` *(baru)* | `ch4_corvina_joined` | `ch4_burrow_moot_done` |
| 4.4.4 | `ch4_s4_04_grey_mine` | Tambang Kelabu layar 1 | `ch4_burrow_moot_done` | `ch4_mine_entered` |
| 4.4.5 | `ch4_s4_05_cannon_seat` | Tambang Kelabu layar 7 | `ch4_mine_entered` | `ch4_cannon_damaged` |
| 4.4.6 | `ch4_s4_06_exodus_tunnels` | Tambang Kelabu layar 7 | `ch4_cannon_damaged` | `ch4_mine_sealed` |
| 4.5.1 | `ch4_s5_01_salt_terraces` | `SunscarTerrace.tscn` | `ch4_mine_sealed` | `ch4_sunscar_arrived`, `ch4_sub_aurel_open`; rekrut Amara → `ch4_amara_joined` |
| 4.5.2 | `ch4_s5_02_bastion_gate` | `DawnspireBastion.tscn` | `ch4_amara_joined` | `ch4_regent_order_seen` |
| 4.5.3 | `ch4_s5_03_aldric_choice` | `DawnspireBastion.tscn`, pos gerbang dalam | `ch4_regent_order_seen` | rekrut Aldric dan Percival → `ch4_aldric_joined`, `ch4_percival_joined` |
| 4.5.4 | `ch4_s5_04_six_cities` | `DawnspireCouncilHall.tscn` *(baru)* | `ch4_percival_joined` | `ch4_dawnspire_march` |
| 4.5.5 | `ch4_s5_05_seven_towers` | Dungeon Tujuh Menara | `ch4_dawnspire_march` | `ch4_regent_fallen` |
| 4.5.6 | `ch4_s5_06_dawn_over_east` | `DawnspireBastion.tscn` | `ch4_regent_fallen` | `ch4_completed` |

**Lokasi Peta Benua Timur** sudah memakai flag ini: Brineport `ch4_hollow_cleared`, Howlfen `ch4_brineport_sealed`, Burrowdeep `ch4_howlfen_siege_won`, Sunscar `ch4_mine_sealed`, Dawnspire `ch4_sunscar_arrived`. Jangan mengganti namanya; `tools/audit_ch4_story.py` akan menandai flag yang dibaca tetapi belum dinyalakan.

**Tokoh kunci per fase** (`story_party.json`; fase pertama yang terpenuhi dipakai, jadi urutkan dari yang paling khusus):

| Fase | `condition` | `members` | `guests` |
|---|---|---|---|
| `ch4_eastwatch` (sudah ada) | `ch4_started`, belum `ch4_river_east_open` | Raiden, Yumi | Cassian |
| `ch4_brineport` | `ch4_brineport_arrived`, belum `ch4_brineport_sealed` | Raiden, Lyra | Cassian |
| `ch4_howlfen_pack` | `ch4_fenrik_joined`, belum `ch4_howlfen_siege_won` | Raiden, Fenrik, Bramwell | - |
| `ch4_howlfen` | `ch4_howlfen_entered`, belum `ch4_fenrik_joined` | Raiden, Bramwell | - |
| `ch4_grey_mine` | `ch4_mine_entered`, belum `ch4_mine_sealed` | Raiden, Bramwell | Corvina |
| `ch4_dawnspire` | `ch4_dawnspire_march`, belum `ch4_completed` | Raiden, Aldric | Percival |

Guest paling banyak dua. Cassian bukan Guest wajib di luar fase di atas, jadi Corvina dan Percival tidak pernah berbarengan dengannya.

## 2. Tahap 1: Arungan dan Hutan

Objektif tahap: pengungsi yang tidak bisa bayar tarif "diperiksa wabah" lalu hilang. Raiden mengikuti jejak mereka dari arungan ke hutan.

### 4.1.1 Pakta di Geladak (`ch4_s1_01_eastern_landing`), sudah dibuat

- **Objektif:** -(adegan perjalanan, tanpa kendali pemain)
- **Pemicu:** `ch3_ev19_preparations` menjalankan `set_chapter` 4 dan `change_scene` ke `EasternConvoy.tscn`; `VoyageCutscene` memutar dialog ini.
- **Isi:** Cassian membacakan Pakta Besi Timur. Perahu dagang boleh sampai rantai di Eastwatch dengan membayar tarif. Toby di kemudi bila sudah direkrut.
- **Flag:** `ch4_started`, lalu pindah ke `EastwatchFord.tscn` spawn `river_dock_eastwatch`.
- **Hadiah:** -

### 4.1.2 Palang Tarif (`ch4_s1_02_ford_toll`), sudah dibuat

- **Objektif:** "Pos tarif menahan semua orang. Lihat apa yang terjadi di arungan."
- **Pemicu:** `OpeningTrigger` (`triggers_on_map_entered`). `trigger_condition`: `min_chapter` 4, `required_flag` `ch4_started`, `blocked_by_flag` `ch4_stage1_intro_done`.
- **Isi:** Ibu dengan bayi demam ditolak naik rakit dan disuruh ke tenda wabah. Cassian membaca laporan: tiga puluh dua diperiksa, tiga puluh dua dikirim ke tenda. Edda menendang palang tarif.
- **Flag:** `ch4_ford_arrived`, `ch4_stage1_intro_done`.
- **Lanjut:** Edda menunggu di dermaga rakit (`ch4_join_edda`, lihat bagian 8). Setelah bergabung, `RaftInspect` menyeberang ke Peta Benua Timur.
- **Hadiah:** Edda bergabung (Gema 15).

### 4.1.3 Tenda Putih (`ch4_s1_03_plague_tents`), sudah dibuat

- **Objektif:** "Ikuti jalan hutan sampai pinggir Oakhaven Hollow."
- **Pemicu:** `TentsTrigger` di `HollowRoad.tscn` (x -10,4). `trigger_condition`: `min_chapter` 4, `required_flag` `ch4_edda_joined`, `blocked_by_flag` `ch4_hollow_arrived`.
- **Isi:** Penjaga tenda menahan rombongan. Cassian membaca daftar nama yang dicoret "diangkut". Wren memanah tali palang dari dahan.
- **Adegan peta:** `HiddenArcherCutscene` dalam tiga babak lewat `enter_actions`: `l06` `ch4_wren_arrow_shot` (kamera bergeser ke palang, panah memutus tali di tiang utara dan tetap tertancap sampai dialog selesai, ujung palang jatuh, kamera bergetar), `l07` `ch4_wren_reveal` (Wren tampak di dahan pinus di atas jalan), dan `l09` `ch4_wren_leap` (ia melompat turun ke jalan; namanya di baris itu "Pemanah Muda"). Setelah dialog ia berjalan ke hutan utara dan hilang; di Hollow ia menunggu sebagai `RecruitableNPC`.
- **Flag:** `ch4_sub_wren_open`, `ch4_hollow_arrived`. Palang `Checkpoint` terbuka; sejak itu lokasi Hollow di peta langsung ke gerbang kota.
- **Hadiah:** -

### 4.1.4 Yang Dibayar untuk Diam (`ch4_s1_04_hollow_council`), sudah dibuat

- **Objektif:** "Tenda wabah dibayar Dewan. Cari tahu siapa yang menyuruh, di Hollow." (sudah ada di `maps.json`)
- **Pemicu:** berbicara dengan Tetua Hollow (`npc_ch4_hollow_elder` *(baru)*, `NPC.tscn` di jalan utama dekat ek tua, `dialogue_ids` `["ch4_s1_04_hollow_council"]`). `trigger_condition`: `required_flag` `ch4_hollow_arrived`, `blocked_by_flag` `ch4_hollow_council_done`. Setelah selesai, Tetua memakai ucapan biasa di `npcs.json`.
- **Pemeran:** Raiden, Yumi, Cassian (Guest), Tetua Hollow.
- **Dialog kunci:**
  > **Tetua Hollow:** Kalian mau tanya soal tenda itu? Aku tahu. Semua orang di sini tahu.
  > **Yumi:** Terus kenapa diam aja?
  > **Tetua Hollow:** Tiap bulan ada kantong perak dari Dawnspire. Tulisannya "untuk ketenangan Hollow". Jadi kami tenang.
  > **Raiden:** Orang-orang dari tenda itu dibawa ke mana?
  > **Tetua Hollow:** Ke hilir. Gerobaknya lewat jalan tebing, ke pos rantai di atas arungan. Pemeriksanya tidur di sana. Bukunya juga.
  > **Cassian:** Buku catatan pemeriksa. Kalau ada nama dan tujuan di situ, itu bukti pertama yang nggak bisa disangkal Regent.
  > **Tetua Hollow:** Ambil kantong ini. Perak Regent. Aku nggak mau tidur di atasnya lagi.
- **Aksi:** `give_item` `regent_silver_purse` *(baru, Key Item: "Kantong Perak Regent")*; `set_flag` `ch4_hollow_council_done`.
- **Pembuka dungeon:** celah pagar timur `EastwatchFord.tscn`: `ChainGate` (`FlagBarrier`, terbuka sejak `ch4_hollow_council_done`, dengan `ChainGateInspect` sebelum itu) dan `ChainPostExit` ke `ChainPost1.tscn` spawn `from_west`.
- **Objektif berikutnya:** "Buku pemeriksa disimpan di pos rantai. Naik lewat jalan tebing di Eastwatch."
- **Hadiah:** `hollow_root_salve` x3. Tidak ada aksi dialog yang memberi Potch, jadi Potch tahap ini datang dari bos, peti, dan `reward_potch` War Battle.

### 4.1.5 Pos Rantai (`ch4_s1_05_chain_post`), sudah dibuat

- **Objektif:** "Buku pemeriksa disimpan di pos rantai. Naik lewat jalan tebing di Eastwatch."
- **Dungeon:** Rantai Sungai Timur (bagian 7.1).
- **Pemicu:** `StoryTrigger` di ambang pos rantai, layar 4. `trigger_condition`: `required_flag` `ch4_hollow_council_done`, `blocked_by_flag` `ch4_ledger_found`.
- **Titik tanpa jalan kembali (Wren).** Node kedua adalah pilihan: "Masuk sekarang" / "Nanti dulu". Sebelum pilihan, baris bersyarat (`condition`: `required_flag` `ch4_sub_wren_open`, `blocked_by_flag` `ch4_sub_wren_done`):
  > **Yumi:** Raiden, Wren masih nunggu tali busur ayahnya. Kalau buku itu kita ambil sekarang, tenda di Hollow pasti dibongkar.
  "Nanti dulu" menutup dialog tanpa flag; pemain bisa kembali.
- **Dialog kunci (sebelum bos):**
  > **Kepala Pemeriksa:** Pemeriksaan sudah selesai. Kalian semua sakit. Penyakitnya bernama "ikut campur".
  > **Cassian:** Hati-hati sama kabutnya. Tiap tiga kali dia mengayun, satu baris kita bisa tertahan.
- **Pertarungan:** `start_battle` `battle_ch4_chain_post` (`boss_ch4_plague_inspector`, Lv 20, HP 3500, DEF 44), `on_win_dialogue` `ch4_s1_05b_ledger` *(baru)*. `victory_flag` `ch4_s1_boss_won`.
- **Dialog kemenangan (`ch4_s1_05b_ledger`):**
  > **Raiden:** Dua ratus delapan belas nama. Semuanya ditulis "dikirim ke Tambang Kelabu, lewat Brineport".
  > **Cassian:** Dan tiap halaman dicap Dewan. Ini cukup buat bikin Dewan ribut. Belum cukup buat jatuhin Regent.
  > **Yumi:** Rantainya masih melintang di sungai. Kalau pasukan Dewan tahu buku ini hilang, mereka pasti turun ke arungan.
- **Aksi:** `give_item` `inspector_ledger` *(baru, Key Item: "Buku Catatan Pemeriksa")*; `set_flag` `ch4_ledger_found` (mengunci sub-story Wren bila belum selesai, lewat `missables.json`).
- **Objektif berikutnya:** "Pasukan Dewan menuju arungan. Kembali ke Eastwatch dan tahan mereka."
- **Hadiah:** 5600 Potch (hadiah bos), peti layar 2-4 (bagian 7.1).

### 4.1.6 Sungai Tanpa Rantai (`ch4_s1_06_river_unchained`), sudah dibuat

- **Objektif:** "Pasukan Dewan menuju arungan. Kembali ke Eastwatch dan tahan mereka."
- **Pemicu:** `UnchainTrigger` (`triggers_on_map_entered`) di `EastwatchFord.tscn`; pemain kembali lewat jalan pintas layar 4 (spawn `from_chain_post`). `trigger_condition`: `required_flag` `ch4_ledger_found`, `blocked_by_flag` `ch4_ford_cleared`.
- **Pemeran:** Raiden, Yumi, Cassian, Edda (`DialogueActor` dari dermaga rakit, karena Edda bukan petarung dan tidak ada di party), penjaga pos tarif.
- **Dialog kunci:**
  > **Penjaga Pos Tarif:** Atas nama Regent, serahkan buku itu. Arungan ini tidak akan kau seberangi lagi.
  > **Edda:** Arungan ini punya yang nyeberang, bukan yang narik ongkos. Rakit-rakitku siap.
  > **Raiden:** Tahan di dua tepi. Jangan biarkan mereka sampai ke dermaga pengungsi.
- **War Battle:** `start_war_battle` `war_ch4_eastwatch_ford` (bagian 7.6), `on_win_dialogue` `ch4_s1_06b_chain_falls` *(baru)*, `return_spawn_id` `river_dock_eastwatch`.
- **Dialog kemenangan (`ch4_s1_06b_chain_falls`):**
  > **Edda:** Kuncinya karatan. Satu pukulan lagi... nah!
  > **Narator:** Rantai Zepharion jatuh ke sungai. Arusnya langsung terasa lebih deras.
  > **Cassian:** Perahu dari markas sekarang bisa sampai sini tanpa bayar. Pengungsi juga bisa pulang lewat jalan yang sama.
  > **Raiden:** Buku itu bilang "lewat Brineport". Kita ke pelabuhan.
- **Aksi:** `set_flag` `ch4_ford_cleared`, `ch4_hollow_cleared`, `ch4_river_east_open` (membuka perahu bebas sampai Eastwatch: tambah node `east_open` di `hq_river_ferry` dan dermaga `river_dock_eastwatch` di `docks`; fase `ch4_eastwatch` berakhir).
- **Objektif berikutnya:** "Arungan bebas. Ikuti jalan ke pelabuhan Brineport." (sudah ada)
- **Hadiah:** 1500 Potch (`reward_potch` War Battle), `mega_medicine` x3, `escape_talisman` x2. Markas: pilihan "Sungai Timur" di `hq_river_ferry` berlayar ke Eastwatch (node `east_open`).

## 3. Tahap 2: Garam dan Kabut

Objektif tahap: manifest Serikat Garam dipalsukan; peti "obat demam" untuk Howlfen ternyata ramuan Bulan Darah.

**Sudah dibuat.** Yang berbeda dari rancangan di bawah:
- Balai Serikat (`interiors/BrineportGuildHall.tscn`, 9 x 6, mewarisi `HouseInterior.tscn`) dimasuki lewat `DoorGuildHall` di gudang landmark Brineport (slot 5, spawn kembali `from_guild_hall`). Pedagang tidak duduk; bangkunya kosong.
- Kantor bea (`interiors/BrineportCustoms.tscn`) dimasuki dari pintu belakang balai (`field_ch4_customs_door`, sejak `ch4_guild_heard`), dan pintu turun ke gudang garam (`field_ch4_salt_vault_hatch`, sejak `ch4_manifest_compared`) ada di pojok kantor itu, bukan di gudang dermaga. Juru tulisnya `npc_ch4_brineport_customs_clerk`. Hadiah laci (300 Potch, `brine_fish_stew` x2) ada di peti kantor bea.
- Semua pemicu kota (`FogTrigger`, `BlockadeTrigger`, `LanternTrigger` di penginapan, `HearingTrigger` di balai) berjalan saat peta dimuat; syaratnya di `trigger_condition`. Node cerita kota ditulis di `story`, `interior_story`, dan `extra_interiors` data Brineport di `tools/build_ch4_towns.py`.
- 4.2.6 memakai pilihan "Mulai sekarang" / "Siapkan dulu" untuk semua pemain; baris peringatan Lyra hanya selama Nerys belum selesai. "Siapkan dulu" memunculkannya lagi saat pemain kembali ke Brineport. `victory_flag` War Battle-nya `ch4_harbor_war_won`; `ch4_brineport_sealed` dinyalakan `ch4_s2_06b_to_the_marsh`.
- Fase tokoh kunci `ch4_brineport` (Raiden dan Lyra, Guest Cassian) sudah ada di `story_party.json`.

### 4.2.1 Kabut Pelabuhan (`ch4_s2_01_brineport_fog`), sudah dibuat

- **Objektif:** "Arungan bebas. Ikuti jalan ke pelabuhan Brineport."
- **Pemicu:** `triggers_on_map_entered` di `Brineport.tscn` (masuk dari gerbang timur). `trigger_condition`: `required_flag` `ch4_hollow_cleared`, `blocked_by_flag` `ch4_brineport_arrived`.
- **Pemeran:** Raiden, Lyra, Cassian, penjaga Serikat (`npc_ch4_brineport_guild_guard`), Nerys (`NPC.tscn` di dermaga nelayan, sudah berdiri).
- **Dialog kunci:**
  > **Penjaga Serikat:** Senjata disegel di gerbang. Brineport kota dagang, bukan medan perang.
  > **Lyra:** Poster di tiang itu... "Awas manusia serigala dari rawa." Gambarnya kayak anjing kebanyakan makan.
  > **Cassian:** Ketakutan itu barang dagangan juga. Yang jual poster biasanya yang jual tombak.
  > **Nerys:** (dari dermaga) Hei, orang darat! Kalau mau tahu siapa yang bohong di kota ini, tanya ke perahu yang ditahan. Punyaku salah satunya.
- **Aksi:** `set_flag` `ch4_brineport_arrived`, `ch4_sub_nerys_open`.
- **Objektif berikutnya:** "Pengungsi tambang lewat pelabuhan ini. Cari tempat menginap yang aman."
- **Hadiah:** -

### 4.2.2 Lantai Bawah Jangkar Asin (`ch4_s2_02_rusty_lantern`), sudah dibuat

- **Objektif:** "Pengungsi tambang lewat pelabuhan ini. Cari tempat menginap yang aman."
- **Pemicu:** `triggers_on_map_entered` di `BrineportInn.tscn`. `trigger_condition`: `required_flag` `ch4_brineport_arrived`, `blocked_by_flag` `ch4_inn_refugees_seen`. Penjaga penginapan biasa tetap `npc_ch4_brineport_innkeeper`; Marlow pemiliknya.
- **Pemeran:** Raiden, Lyra, Cassian, Marlow (`RecruitableNPC` di belakang meja kedua, `required_flag` `ch4_inn_refugees_seen`).
- **Dialog kunci:**
  > **Marlow:** Kamarnya penuh. Penuh sekali. Coba penginapan lain... oh. Kalian yang buka rantai di arungan?
  > **Marlow:** Turun sini. Pelan. Lantai papan ketiga bunyi.
  > **Narator:** Di bawah lantai, sembilan orang berdesakan di antara karung garam. Bajunya masih berdebu batu.
  > **Pelarian Tambang:** Kami lari dari Tambang Kelabu. Di sana orang dihitung kayak karung. Yang sakit, dibawa ke "ruang meriam".
  > **Lyra:** Soul Cannon. Mereka nggak cuma nahan pengungsi. Mereka bakar.
- **Aksi:** `set_flag` `ch4_inn_refugees_seen`. Marlow lalu bisa diajak bicara: `ch4_join_marlow` (bagian 8).
- **Objektif berikutnya (sebelum Marlow bergabung):** "Marlow menyembunyikan pelarian tambang. Bicara dengannya."
- **Hadiah:** -

### 4.2.3 Sidang Serikat (`ch4_s2_03_guild_hearing`), sudah dibuat

- **Objektif:** "Serikat Garam mengadakan sidang soal Howlfen. Datangi balai Serikat."
- **Pemicu:** `StoryTrigger` di ambang `BrineportGuildHall.tscn` *(baru, interior 13 x 8 seperti kedai)*, pintunya di jalan utama Brineport. `trigger_condition`: `required_flag` `ch4_marlow_joined`, `blocked_by_flag` `ch4_guild_heard`.
- **Pemeran:** Raiden, Lyra, Cassian, Ondine Vass (`NPC.tscn` di kursi ketua), Percival Hale (`NPC.tscn` di mimbar), pedagang Serikat (warga duduk `seated`).
- **Dialog kunci:**
  > **Ondine Vass:** Tiga kapal kami diserang di muara rawa. Bekas cakarnya sebesar telapak tangan. Howlfen harus membayar.
  > **Percival:** Atas nama Regent Malvern Thorne: Dawnspire mendukung Serikat. Pasukan Garda Fajar akan dikirim ke rawa dalam tiga minggu.
  > **Cassian:** (pelan) Dia bacanya kayak orang yang nggak percaya sama tulisannya sendiri.
  > **Raiden:** Kapal-kapal itu bawa apa, Bu Vass?
  > **Ondine Vass:** Obat demam. Untuk rawa, ironisnya. Kau tidak berhak menanyai Serikat.
  > **Lyra:** Obat demam ke tempat yang mau diserang. Manifestnya pasti di kantor bea.
- **Aksi:** `set_flag` `ch4_guild_heard`.
- **Objektif berikutnya:** "Kapal Serikat katanya bawa obat demam. Periksa manifestnya di kantor bea."
- **Hadiah:** -

### 4.2.4 Manifest Kembar (`ch4_s2_04_false_manifest`), sudah dibuat

- **Objektif:** "Kapal Serikat katanya bawa obat demam. Periksa manifestnya di kantor bea."
- **Pemicu:** `Inspectable` lemari arsip di `BrineportCustoms.tscn` *(baru, interior 9 x 6)*, `dialogue_id` `ch4_s2_04_false_manifest`. `trigger_condition`: `required_flag` `ch4_guild_heard`, `blocked_by_flag` `ch4_manifest_compared`. Juru tulis garam (`npc_ch4_brineport_saltclerk`) berdiri di meja.
- **Dialog kunci:**
  > **Lyra:** Ada dua buku. Yang satu buat bea, yang satu disembunyiin di bawah laci. Klasik.
  > **Lyra:** Buku bea: "dua puluh peti obat demam, tujuan Howlfen". Buku laci: "dua puluh peti BD, tujuan muara rawa, bongkar malam".
  > **Juru Tulis Garam:** Aku cuma nyalin! Peti BD disimpan di gudang bawah. Kuncinya dipegang Ketua sendiri.
  > **Raiden:** Kita turun ke gudang.
- **Aksi:** `give_item` `salt_guild_manifest` *(baru, Key Item: "Manifest Ganda Serikat")*; `set_flag` `ch4_manifest_compared`. Membuka pintu `SaltVaultDoor` (`DoorPortal3D`, `required_flag` `ch4_manifest_compared`) di gudang dermaga.
- **Objektif berikutnya:** "Peti BD disimpan di gudang bawah Serikat. Turun lewat gudang dermaga."
- **Hadiah:** 300 Potch (laci juru tulis), `brine_fish_stew` x2.

### 4.2.5 Gudang Garam Bawah (`ch4_s2_05_salt_vault`), sudah dibuat

- **Objektif:** "Peti BD disimpan di gudang bawah Serikat. Turun lewat gudang dermaga."
- **Dungeon:** Gudang Garam Bawah (bagian 7.2).
- **Pemicu:** `StoryTrigger` di ruang peti, layar 5. `trigger_condition`: `required_flag` `ch4_manifest_compared`, `blocked_by_flag` `ch4_blood_moon_found`.
- **Dialog kunci (sebelum bos):**
  > **Ondine Vass:** Garam mengawetkan segalanya. Juga rahasia. Juga mayat.
  > **Lyra:** Ombaknya kena kita semua tiap dua giliran. Jaga HP di atas separuh.
- **Pertarungan:** `battle_ch4_salt_vault` (`boss_ch4_ondine_vass`, Lv 21, HP 3700, DEF 46), `on_win_dialogue` `ch4_s2_05b_blood_moon` *(baru)*. `victory_flag` `ch4_s2_boss_won`.
- **Dialog kemenangan:**
  > **Narator:** Peti-peti di belakang Ondine berisi botol merah gelap, tiap tutupnya dicap bulan.
  > **Bramwell (bila direkrut, baris bersyarat):** Aku kenal baunya. Ramuan begini bikin orang lupa diri.
  > **Ondine Vass:** Kau pikir aku yang menulis perintahnya? Kapal hitam itu datang dengan cap Regent. Serikat cuma mengangkut.
  > **Raiden:** Kalau ini sampai ke rawa, "serangan manusia serigala" bakal jadi beneran.
- **Aksi:** `give_item` `blood_moon_vial` *(baru, Key Item: "Botol Bulan Darah")*; `set_flag` `ch4_blood_moon_found`.
- **Objektif berikutnya:** "Kapal Serikat menutup pelabuhan. Tahan dermaga sampai perahu siap."
- **Hadiah:** 6000 Potch (bos), `tidewalker_boots` (peti ruang bos).

### 4.2.6 Blokade Pelabuhan (`ch4_s2_06_harbor_blockade`), sudah dibuat

- **Objektif:** "Kapal Serikat menutup pelabuhan. Tahan dermaga sampai perahu siap."
- **Pemicu:** `triggers_on_map_entered` di `Brineport.tscn` (kembali dari gudang, spawn `from_salt_vault` *(baru)*). `trigger_condition`: `required_flag` `ch4_blood_moon_found`, `blocked_by_flag` `ch4_brineport_sealed`.
- **Titik tanpa jalan kembali (Nerys).** Baris bersyarat (`required_flag` `ch4_sub_nerys_open`, `blocked_by_flag` `ch4_sub_nerys_done`), lalu pilihan "Mulai sekarang" / "Siapkan dulu":
  > **Lyra:** Perahu Nerys masih ditahan di gudang Serikat. Kalau blokade ini pecah, Serikat bakar semua perahu sitaan.
- **Dialog kunci:**
  > **Penjaga Serikat:** Pelabuhan ditutup atas perintah Ketua. Tidak ada yang berlayar ke rawa.
  > **Marlow:** Sembilan tamuku ikut. Mereka nggak mau ditinggal di kota yang jual mereka.
  > **Raiden:** Tahan jalur dermaga. Begitu perahu siap, kita semua ke rawa.
- **War Battle:** `war_ch4_brineport_harbor` (bagian 7.7), `on_win_dialogue` `ch4_s2_06b_to_the_marsh` *(baru)*.
- **Dialog kemenangan:**
  > **Vesper (bila direkrut, baris bersyarat):** Mistral nggak muat masuk rawa, tapi perahu kecilnya bisa. Naik!
  > **Raiden:** Kalau Serikat bohong soal serangan itu, klan rawa pasti udah siap perang. Kita yang harus sampai duluan.
- **Aksi:** `set_flag` `ch4_brineport_sealed` (mengunci Nerys bila belum selesai). `change_scene` ke `EasternMap.tscn` spawn `eastern_brineport`.
- **Objektif berikutnya:** "Serikat Garam menuduh klan rawa. Datangi Howlfen." (sudah ada)
- **Hadiah:** 1600 Potch, `brineport_sailcloth_vest`.

## 4. Tahap 3: Purnama di Rawa

Objektif tahap: serangan "manusia serigala" dibuat-buat; ramuan Bulan Darah membuat Lycanthrope mengamuk.

**Sudah dibuat.** Yang berbeda dari rancangan di bawah:
- Tata letak Howlfen (data `story` dan `west_exit` di `tools/build_ch4_towns.py`): lingkar batu di selatan desa (`RingTrigger` di mulutnya, Fenrik `RecruitableNPC` di tengahnya), pondok Ulva (`WoodcutterHut`) di barat laut, dan gerbang barat ke Kolam Bulan Tenggelam yang tertutup kabut (`WestFog`, `FlagBarrier`) sampai `ch4_howlfen_full_moon`. `MoonTrigger` (4.3.4) di jalan papan menuju gerbang itu. Penjaga klan berbicara sebagai `npc_ch4_howlfen_villager`.
- 4.3.2 punya pilihan "Lawan sekarang" / "Nanti dulu". Kalah duel kembali ke Howlfen tanpa Game Over; pemicunya aktif lagi setelah pemain keluar dari mulut lingkar.
- 4.3.3 langsung merekrut Fenrik (baris terakhir `ch4_join_fenrik` disalin ke dalamnya); `ch4_join_fenrik` tetap dipakai Fenrik di lingkar batu bila dialognya terputus.
- Daun Ulva: tiap kolam punya daun tenggelam (`UlvaLeaf{n}`, benar) dan daun mengapung (`UlvaLeafFloating{n}`, salah) berdampingan, urutan bebas. Dialog daun memakai kunci kondisi baru `required_flags` (semua flag di daftar menyala) untuk menyalakan `ch4_sub_ulva_active` di daun ketiga.
- Hadiah Rune `rune_hearth_vow` diganti barang dan Potch (peti tidak bisa memberi Rune, dan Rune itu sudah dijual di toko). Penawar Ulva tidak menambah unit `ulva_herbalists` di War Battle, karena sekutu belum bisa bersyarat.
- 4.3.6 memakai pilihan "Mulai sekarang" / "Siapkan dulu" seperti 4.2.6; `victory_flag` War Battle-nya `ch4_howlfen_war_won`, dan `ch4_howlfen_siege_won` dinyalakan `ch4_s3_06b_pack_oath`.
- Fase tokoh kunci `ch4_howlfen` dan `ch4_howlfen_pack` sudah ada di `story_party.json`.

### 4.3.1 Penjaga Rawa (`ch4_s3_01_swamp_edge`), sudah dibuat

- **Objektif:** "Serikat Garam menuduh klan rawa. Datangi Howlfen."
- **Pemicu:** `triggers_on_map_entered` di `Howlfen.tscn`. `trigger_condition`: `required_flag` `ch4_brineport_sealed`, `blocked_by_flag` `ch4_howlfen_entered`.
- **Pemeran:** Raiden, Bramwell, penjaga klan (`npc_ch4_howlfen_moonwatcher`, `DialogueActor` dari balik tiang), Induk Kawanan (`npc_ch4_howlfen_packmother`, sudah berdiri).
- **Dialog kunci:**
  > **Penjaga Klan:** Manusia. Bau garam. Pulang.
  > **Raiden:** Kami bawa botol yang mau dikirim ke rawa kalian. Lihat dulu, baru usir kami.
  > **Induk Kawanan:** Botol itu. Anak-anak kami minum yang seperti itu. Katanya obat demam. Tiga dari mereka sekarang tidur dirantai.
  > **Bramwell:** Jadi "serangan" ke kapal Serikat itu...
  > **Induk Kawanan:** Mereka sendiri yang lepasin anak-anak kami di muara. Fenrik di lingkar batu. Kalau kalian mau bicara, kalahkan dia dulu.
- **Aksi:** `set_flag` `ch4_howlfen_entered`, `ch4_sub_ulva_open`.
- **Objektif berikutnya:** "Klan nggak percaya manusia. Temui Fenrik di lingkar batu."
- **Hadiah:** -

### 4.3.2 Lingkar Batu (`ch4_s3_02_stone_ring`), sudah dibuat

- **Objektif:** "Klan nggak percaya manusia. Temui Fenrik di lingkar batu."
- **Pemicu:** `StoryTrigger` di mulut lingkar batu. `trigger_condition`: `required_flag` `ch4_howlfen_entered`, `blocked_by_flag` `ch4_fenrik_beaten`. Fenrik (`NPC.tscn`) berdiri di tengah sampai `ch4_fenrik_joined`.
- **Dialog kunci:**
  > **Fenrik:** Satu lawan satu. Kalau kau jatuh, kalian pergi. Kalau aku jatuh, aku dengar.
  > **Bramwell:** Cakarnya kencang tiap giliran ketiga. Tahan, jangan buru-buru.
- **Pertarungan:** `battle_ch4_fenrik_duel` (`enemy_ch4_fenrik_duel`, Lv 21, HP 3000, DEF 46, `"game_over": false`), `on_win_dialogue` `ch4_s3_03_fenrik_bottle`. `victory_flag` `ch4_fenrik_beaten`. Kalah atau kabur mengembalikan pemain ke depan lingkar batu tanpa Game Over; pemicunya baru aktif lagi setelah pemain keluar dari areanya.
- **Hadiah:** hadiah pertarungan saja.

### 4.3.3 Botol di Tangan Fenrik (`ch4_s3_03_fenrik_bottle`), sudah dibuat

- **Pemicu:** `on_win_dialogue` duel. `trigger_condition`: `required_flag` `ch4_fenrik_beaten`, `not_recruited` `char_ch4_fenrik`.
- **Dialog kunci:**
  > **Fenrik:** Kau menang. Aku dengar.
  > **Fenrik:** Ayahku minum botol ini paling banyak. Dia Alpha kami. Sekarang dia di kolam bulan, dan dia nggak kenal namaku lagi.
  > **Bramwell:** Ada penawarnya? Ramuan yang dibikin, biasanya ada lawannya.
  > **Fenrik:** Ulva tahu. Peramu di tepi rawa. Tapi purnama tinggal dua malam.
- **Aksi:** `next_node` ke isi `ch4_join_fenrik` (rekrut, lihat bagian 8), yang menyalakan `ch4_fenrik_joined`. Fase `ch4_howlfen_pack` aktif.
- **Objektif berikutnya:** "Purnama tinggal dua malam. Bersiap di kolam bulan bersama Fenrik."
- **Hadiah:** Fenrik bergabung (Gema 12).

### 4.3.4 Malam Purnama (`ch4_s3_04_moonmad_night`), sudah dibuat

- **Objektif:** "Purnama tinggal dua malam. Bersiap di kolam bulan bersama Fenrik."
- **Pemicu:** `StoryTrigger` di jalan papan menuju kolam bulan. `trigger_condition`: `required_flag` `ch4_fenrik_joined`, `blocked_by_flag` `ch4_howlfen_full_moon`.
- **Dialog kunci:**
  > **Narator:** Bulan naik penuh. Dari balik kabut terdengar tiga lolongan, lalu rantai putus.
  > **Fenrik:** Itu anak-anak kawanan. Jangan bunuh mereka. Pukul sampai tenang.
- **Pertarungan:** `battle_ch4_moonmad_pack` (`victory_flag` `ch4_moonmad_pack_calmed`), `on_win_dialogue` `ch4_s3_04b_pool_path` *(baru)*.
- **Dialog kemenangan:**
  > **Fenrik:** Mereka tidur. Ayahku nggak ada di antara mereka. Dia turun ke kolam yang tenggelam.
  > **Ulva (bila direkrut, baris bersyarat):** Penawarku cukup untuk satu Alpha. Siramkan waktu dia lemah.
- **Aksi:** `set_flag` `ch4_howlfen_full_moon` (`FullMoon` di `Howlfen.tscn` berganti ke cahaya purnama).
- **Objektif berikutnya:** "Alpha turun ke Kolam Bulan Tenggelam. Kejar dia sebelum bulan turun."
- **Hadiah:** 800 Potch, `mana_dew` x3.

### 4.3.5 Kolam Bulan Tenggelam (`ch4_s3_05_sunken_pool`), sudah dibuat

- **Objektif:** "Alpha turun ke Kolam Bulan Tenggelam. Kejar dia sebelum bulan turun."
- **Dungeon:** Kolam Bulan Tenggelam (bagian 7.3).
- **Pemicu:** `StoryTrigger` di layar 5. `trigger_condition`: `required_flag` `ch4_howlfen_full_moon`, `blocked_by_flag` `ch4_moonmad_cured`.
- **Dialog kunci (sebelum bos):**
  > **Fenrik:** Ayah. Ini aku.
  > **Narator:** Alpha mengangkat kepala, lalu melolong. Tidak ada yang dikenalinya.
  > **Bramwell:** Terkamannya nyedot darah. Lolongannya kena semua. Gantian, jangan diborong satu orang.
- **Pertarungan:** `battle_ch4_sunken_pool` (`boss_ch4_moonmad_alpha`, Lv 22, HP 4000, DEF 48), `on_win_dialogue` `ch4_s3_05b_cured` *(baru)*. `victory_flag` `ch4_s3_boss_won`.
- **Dialog kemenangan:** dua cabang dengan `condition`:
  - Ulva sudah direkrut (`recruited` `char_ch4_ulva`): penawar Ulva langsung bekerja.
    > **Fenrik:** Dia bilang namaku. Dia bilang namaku!
  - Belum: Fenrik memakai daun bulan mentah; Alpha sadar, tetapi lemah.
    > **Fenrik:** Dia bernapas. Itu cukup buat malam ini.
- **Aksi:** `set_flag` `ch4_moonmad_cured`.
- **Objektif berikutnya:** "Pasukan Brineport dan Dawnspire mendekat. Tahan tepi rawa bersama klan."
- **Hadiah:** 3000 Potch (bos), `rune_hearth_vow`.

### 4.3.6 Pengepungan Howlfen (`ch4_s3_06_howlfen_siege`), sudah dibuat

- **Objektif:** "Pasukan Brineport dan Dawnspire mendekat. Tahan tepi rawa bersama klan."
- **Pemicu:** `triggers_on_map_entered` di `Howlfen.tscn` (kembali dari dungeon). `trigger_condition`: `required_flag` `ch4_moonmad_cured`, `blocked_by_flag` `ch4_howlfen_siege_won`.
- **Titik tanpa jalan kembali (Ulva).** Baris bersyarat (`required_flag` `ch4_sub_ulva_open`, `blocked_by_flag` `ch4_sub_ulva_done`), lalu pilihan:
  > **Fenrik:** Ulva masih nyari daun di tiga kolam. Setelah perang ini, klan pindah ke utara. Pondoknya ikut tutup.
- **Dialog kunci:**
  > **Induk Kawanan:** Kalian sudah lihat siapa yang jual botol itu. Sekarang lihat siapa yang datang bawa tombak.
  > **Raiden:** Kami di sini. Rawa ini nggak jatuh malam ini.
- **War Battle:** `war_ch4_howlfen_siege` (bagian 7.8), `on_win_dialogue` `ch4_s3_06b_pack_oath` *(baru)*.
- **Dialog kemenangan:**
  > **Induk Kawanan:** Klan pindah ke utara sampai Regent jatuh. Tapi taring kami ikut kalian.
  > **Fenrik:** Pengungsi yang dikirim dari Brineport nggak berhenti di rawa. Mereka turun ke bawah tanah. Ke kota Kobold.
- **Aksi:** `set_flag` `ch4_howlfen_siege_won` (mengunci Ulva bila belum selesai).
- **Objektif berikutnya:** "Pengungsi ditahan di bawah tanah. Cari kota Kobold, Burrowdeep." (sudah ada)
- **Hadiah:** 1800 Potch, `steel_greaves`.

## 5. Tahap 4: Di Bawah Tanah

Objektif tahap: Kobold dipaksa menggali dudukan Soul Cannon; penampungan pengungsi adalah gudang bahan bakar meriam.

**Sudah dibuat.** Yang berbeda dari rancangan di bawah:
- Tata letak Burrowdeep (data `story`, `west_exit`, dan `extra_interiors` di `tools/build_ch4_towns.py`): balai musyawarah (`interiors/BurrowdeepMoot.tscn`, bangunan `VillageHall` di slot kosong deret utara), Corvina di depan kios selatan, Skrit di dekat kios timur, pintu lorong sembilan di mulut tambang tua (`MineEntrance`), dan gerbang lorong empat puluh di ujung barat (palang sampai `ch4_burrow_moot_done`, runtuhan sejak `ch4_cannon_damaged`).
- 4.4.2 memuat baris `ch4_join_corvina` (Lyra dan Cassian bila direkrut) dan langsung merekrut Corvina.
- 600 Potch dari 4.4.3 ada di peti balai musyawarah, karena dialog tidak bisa memberi Potch.
- Ren (`npc_ch3_ren`) ikut perahu konvoi diam-diam dan menunggu di meja mandor tepat di dalam pintu timur Tambang Kelabu layar 1, sudah terlihat sejak rombongan masuk (sebelum 4.4.4) sampai `ch4_mine_sealed`. Selama itu (`ch4_burrow_moot_done` sampai `ch4_mine_sealed`) ia tidak ada di Balairung markas.
- Mesin penggali berdiri di dudukan sebagai `NPC.tscn` (seperti Alpha), tanpa `HeavyEntranceCutscene`.
- 4.4.5b memindahkan rombongan ke Burrowdeep (spawn `from_mine`). 4.4.6 dimulai di gerbang barat (area `ExodusTrigger` memuat titik tibanya; Kepala Lorong menunggu di sana sebagai `ForemanExodus` dan bisa diajak bicara untuk memulainya), dengan pilihan "Mulai sekarang" / "Siapkan dulu" seperti 4.2.6 dan 4.3.6; selama itu lorong sembilan masih bisa dimasuki. Tidak ada `StoryTrigger` cadangan di layar 7.
- Hadiah 2200 Potch 4.4.6 adalah `reward_potch` War Battle-nya; `victory_flag`-nya `ch4_mine_war_won`, dan `ch4_mine_sealed` dinyalakan `ch4_s4_06b_sealed`.
- Fase tokoh kunci `ch4_grey_mine` (Raiden dan Bramwell, Guest Corvina) sudah ada di `story_party.json`.

### 4.4.1 Orang Tinggi di Gerbang (`ch4_s4_01_burrowdeep_gate`), sudah dibuat

- **Objektif:** "Pengungsi ditahan di bawah tanah. Cari kota Kobold, Burrowdeep."
- **Pemicu:** `triggers_on_map_entered` di `Burrowdeep.tscn`. `trigger_condition`: `required_flag` `ch4_howlfen_siege_won`, `blocked_by_flag` `ch4_burrowdeep_arrived`.
- **Pemeran:** Raiden, Fenrik dan Bramwell bila di party (fase berakhir; tidak wajib), penjaga kacamata (`GogglerGate`, `npc_ch4_burrowdeep_goggler`) dan Skrit (`SkritGate`), keduanya `DialogueActor` ber-`starts_on_stage` di depan gerbang timur: sudah berdiri sejak peta dimuat, menghadap rombongan, lalu berjalan pergi ke barat. Setelah itu Skrit menunggu di pasar (`NPC.tscn`).
- **Dialog kunci:**
  > **Penjaga Kacamata:** Orang tinggi. Satu, dua, tiga. Kepala kalian kena lentera. Tunduk. Bayar dua keping.
  > **Raiden:** Kami cari orang-orang dari Brineport. Dibawa ke tambang.
  > **Penjaga Kacamata:** Tambang Kelabu. Lorong empat puluh. Jangan sebut keras-keras. Mandor dengar.
  > **Skrit:** (dari lorong) Psst. Orang tinggi. Kalian bawa senjata? Bagus. Nanti aku perlu.
- **Aksi:** `set_flag` `ch4_burrowdeep_arrived`, `ch4_sub_skrit_open`.
- **Objektif berikutnya:** "Lorong ke Tambang Kelabu berlapis-lapis. Cari penunjuk jalan di pasar kerikil."
- **Hadiah:** `kobold_dark_goggles` (pemberian penjaga kacamata: "Mata orang tinggi gampang silau. Pakai.").

### 4.4.2 Pasar Kerikil (`ch4_s4_02_gravel_market`), sudah dibuat

- **Objektif:** "Lorong ke Tambang Kelabu berlapis-lapis. Cari penunjuk jalan di pasar kerikil."
- **Pemicu:** berbicara dengan Corvina (`RecruitableNPC` di kios baja lorong tiga, `dialogue_ids` `["ch4_s4_02_gravel_market"]`). `trigger_condition`: `required_flag` `ch4_burrowdeep_arrived`, `blocked_by_flag` `ch4_corvina_joined`.
- **Dialog kunci:**
  > **Corvina:** Peta lorong? Ada. Di kepala. Empat ratus dua belas belokan. Harga: mahal.
  > **Raiden:** Kami nggak punya banyak Potch.
  > **Corvina:** Nggak minta Potch. Minta toko. Kalian punya kastil? Kastil butuh baja. Aku jual baja. Aku ikut, kalian dapat peta.
- **Aksi:** isi `ch4_join_corvina` (rekrut, bagian 8), yang menyalakan `ch4_corvina_joined`. Equipment Shop markas menambah barang Burrowdeep.
- **Objektif berikutnya:** "Kobold yang menolak menggali ditahan. Datangi balai musyawarah."
- **Hadiah:** Corvina bergabung (Gema 52), toko perlengkapan markas bertambah.

### 4.4.3 Musyawarah Lorong (`ch4_s4_03_burrow_moot`), sudah dibuat

- **Objektif:** "Kobold yang menolak menggali ditahan. Datangi balai musyawarah."
- **Pemicu:** `StoryTrigger` di ambang `BurrowdeepMoot.tscn` *(baru, interior bundar)*. `trigger_condition`: `required_flag` `ch4_corvina_joined`, `blocked_by_flag` `ch4_burrow_moot_done`.
- **Pemeran:** Raiden, Corvina (Guest bila fase sudah aktif; di sini `DialogueActor`), kepala lorong (`npc_ch4_burrowdeep_foreman`), juru hitung (`npc_ch4_burrowdeep_tallyclerk`).
- **Dialog kunci:**
  > **Juru Hitung:** Tiga puluh Kobold menolak gali. Tiga puluh ditahan. Hitungan Regent rapi.
  > **Kepala Lorong:** Mereka bilang yang kami gali "dudukan pompa". Pompa nggak butuh baja setebal lengan.
  > **Corvina:** Itu dudukan meriam. Aku yang jual bautnya. Sekarang aku menyesal.
  > **Kepala Lorong:** Lorong empat puluh kami buka. Tapi kalau kalian masuk, kalian keluar bawa semua orang. Semua.
  > **Raiden:** Semua. Pakai nama.
- **Aksi:** `set_flag` `ch4_burrow_moot_done`. Membuka `MineGate` (`MapExit`, `required_flag` `ch4_burrow_moot_done`) di ujung barat Burrowdeep ke Tambang Kelabu layar 1.
- **Objektif berikutnya:** "Lorong empat puluh terbuka. Masuk ke Tambang Kelabu."
- **Hadiah:** 600 Potch, `tunnel_steel_shield`.

### 4.4.4 Dua Ribu Nama (`ch4_s4_04_grey_mine`), sudah dibuat

- **Objektif:** "Lorong empat puluh terbuka. Masuk ke Tambang Kelabu."
- **Pemicu:** `triggers_on_map_entered` di Tambang Kelabu layar 1. `trigger_condition`: `required_flag` `ch4_burrow_moot_done`, `blocked_by_flag` `ch4_mine_entered`.
- **Pemeran:** Raiden, Bramwell, Corvina (Guest, fase `ch4_grey_mine` mulai), Ren (`DialogueActor`, ikut dari markas lewat dialog), pengungsi (warga acak tambang).
- **Dialog kunci:**
  > **Narator:** Buku daftar di meja mandor setebal batu bata. Dua ribu nama, tiap baris diberi angka berat.
  > **Ren:** (membalik halaman) Teodor. Ilse. Marga. Itu... itu ibuku. Dia di sini. Dia masih di sini!
  > **Bramwell:** Angka di sebelah nama itu bukan umur. Itu jatah. Buat meriam.
  > **Raiden:** Nggak ada yang jadi jatah. Kita keluarin satu-satu.
- **Aksi:** `set_flag` `ch4_mine_entered`; `give_item` `grey_mine_register` *(baru, Key Item: "Buku Daftar Tambang")*.
- **Objektif berikutnya:** "Dudukan meriam ada di dasar tambang. Rusak sebelum dinyalakan."
- **Hadiah:** -

### 4.4.5 Dudukan Meriam (`ch4_s4_05_cannon_seat`), sudah dibuat

- **Objektif:** "Dudukan meriam ada di dasar tambang. Rusak sebelum dinyalakan."
- **Dungeon:** Tambang Kelabu layar 2-7 (bagian 7.4).
- **Pemicu:** `StoryTrigger` di layar 7. `trigger_condition`: `required_flag` `ch4_mine_entered`, `blocked_by_flag` `ch4_cannon_damaged`.
- **Masuknya bos:** `HeavyEntranceCutscene.gd` (`excavator_wake` *(baru)*), seperti `ConstructWake`.
- **Dialog kunci (sebelum bos):**
  > **Corvina:** Mesin penggali. Tabung intinya isi Rune. Pukul tabungnya, bukan kakinya.
- **Pertarungan:** `battle_ch4_cannon_seat` (`boss_ch4_soul_excavator`, Lv 23, HP 4400, DEF 50), `on_win_dialogue` `ch4_s4_05b_vane` *(baru)*. `victory_flag` `ch4_s4_boss_won`.
- **Dialog kemenangan (Vane muncul, tidak bertarung):**
  > **Vane:** Kau datang terlambat, Raiden. Meriamnya tidak perlu sempurna. Cukup menyala sekali.
  > **Narator:** Laras setengah jadi meraung. Cahayanya menembus atap tambang ke langit, lalu padam. Batu mulai runtuh.
  > **Vane:** Sampaikan salamku ke Dewan Enam Kota. Mereka akan sibuk.
  > **Bramwell:** Dia kabur lewat lorong selatan! Raiden, atapnya!
  > **Raiden:** Biarin dia. Pengungsi dulu.
- **Aksi:** `set_flag` `ch4_cannon_damaged`.
- **Objektif berikutnya:** "Tambang runtuh. Kawal pengungsi keluar lewat lorong."
- **Hadiah:** 7000 Potch (bos), `burrow_steel_plate`.

### 4.4.6 Lorong Keluar (`ch4_s4_06_exodus_tunnels`), sudah dibuat

- **Objektif:** "Tambang runtuh. Kawal pengungsi keluar lewat lorong."
- **Pemicu:** `next_node` langsung dari `ch4_s4_05b_vane` (tanpa kendali pemain di antaranya, jadi tidak ada pemicu area). Bila dialog itu terputus (memuat simpanan di layar 7), `StoryTrigger` cadangan di layar 7 memakai `trigger_condition`: `required_flag` `ch4_cannon_damaged`, `blocked_by_flag` `ch4_mine_sealed`.
- **Titik tanpa jalan kembali (Skrit).** Baris bersyarat (`required_flag` `ch4_sub_skrit_open`, `blocked_by_flag` `ch4_sub_skrit_done`), lalu pilihan. "Siapkan dulu" mengembalikan pemain ke Burrowdeep (spawn `from_mine` *(baru)*) supaya bisa ke lorong sembilan:
  > **Corvina:** Lentera ibunya Skrit masih di lorong sembilan. Habis ini Kobold nutup semua lorong ke bawah. Selamanya.
- **War Battle:** `war_ch4_grey_mine_exodus` (bagian 7.9), `on_win_dialogue` `ch4_s4_06b_sealed` *(baru)*, `return_spawn_id` `from_mine`.
- **Dialog kemenangan:**
  > **Kepala Lorong:** Semua keluar? Hitung. ...Seribu sembilan ratus delapan puluh tujuh. Sisanya sudah nggak bisa kami hitung.
  > **Ren:** Ibuku ada. Raiden, ibuku ada di barisan.
  > **Kepala Lorong:** Tutup lorongnya!
  > **Narator:** Kobold-kobold menarik penyangga. Lorong empat puluh runtuh ke dalam dirinya sendiri.
- **Aksi:** `set_flag` `ch4_mine_sealed` (mengunci Skrit bila belum selesai). Pengungsi tambang muncul di markas sebagai warga acak sejak flag ini (bagian 8 `ch4_design.md`).
- **Objektif berikutnya:** "Ke Sunscar Terrace, lewat jalan rawa atau kapal dari Brineport." (sudah ada)
- **Hadiah:** 2200 Potch, `bastion_elixir` x2. Markas: adegan kedatangan pengungsi (`ch4_hq_refugees_arrive`, bagian 10).

## 6. Tahap 5: Fajar di Dawnspire

Objektif tahap: lensa Sunscar dipakai memfokuskan Soul Cannon; Margravine diracun dan Regent memalsukan capnya.

**Sudah dibuat.** Yang berbeda dari rancangan di bawah:
- Tata letak Sunscar (`story` di `tools/build_ch4_towns.py`): `SunTrigger` saat peta dimuat, Amara cadangan (`ch4_join_amara`) di depan kuil, Aurel di tungku kaca di ujung barat jalan selatan (dekor `Furnace`, jauh dari pagar dermaga), dan tiga peti matahari di gudang garam timur dekat karung (yang asli di tengah, `SunCrate2`).
- Tata letak Dawnspire: di 4.5.2 Garda Bastion sudah berjaga di gerbang timur dan Aldric (`AldricGate`, `DialogueActor`) berjalan turun dari kota lalu pergi; sejak `ch4_regent_order_seen` ia berdiri sebagai `RecruitableNPC` di jalan sebelah timur benteng selatan (3.4, 14.0), karena tepat di depan benteng ia tertutup temboknya. Percival (`PercivalSneak`) menyelinap dari sisi benteng; balai Dewan adalah `interiors/DawnspireBastionCouncil.tscn` (`extra_interiors` `council`, bukan `DawnspireCouncilHall.tscn`) di bangunan `VillageHall` deret utara; gerbang barat dipalang sampai `ch4_dawnspire_march`, lalu menuju `SevenTowers1.tscn`.
- 4.5.1 langsung merekrut Amara; `ch4_join_amara` hanya cadangan bila adegan itu terputus.
- 4.5.3 merekrut Aldric lalu Percival di satu dialog, dengan baris bersyarat Cassian, Garrick, dan Lyra. `ch4_join_aldric` dan `ch4_join_percival` tetap di data, tetapi tidak dipakai.
- 4.5.4 dimulai saat balai Dewan dimuat. Saksi enam kota adalah baris bersyarat (`recruited`). Fenrik dan Amara punya `DialogueActor` sendiri karena bisa sedang di cadangan atau bar; saksi lain dimunculkan `PartyStage`. 1000 Potch kas Dewan ada di peti pojok balai, karena dialog tidak bisa memberi Potch. Regent berdiri di kursi ketua sampai `ch4_dawnspire_march`.
- Fase tokoh kunci `ch4_dawnspire` (`ch4_dawnspire_march` sampai `ch4_completed`): Raiden dan Aldric, Guest Percival.
- 4.5.5b memindahkan rombongan ke Dawnspire (spawn `from_towers`); 4.5.6 dimulai saat peta dimuat, dengan pilihan "Mulai sekarang" / "Siapkan dulu".
- **Penutup dengan layar akhir.** 4.5.6b menyalakan `ch4_completed` dan `ch4_end_shown`, lalu membuka `ChapterTransition.tscn`. "Lanjut Menjelajah" mengembalikan pemain ke Dawnspire dengan objektif "Vane lari ke selatan. Sungai Selatan masih tertutup kayu hanyut." Begitu Chapter 5 dibuat, ganti `trigger_chapter_end` di akhir `ch4_s5_06b_epilogue` dan `ch4_s5_06c_chapter_end` dengan perjalanannya.
- Hadiah 3000 Potch 4.5.6 adalah `reward_potch` War Battle-nya; `victory_flag`-nya `ch4_dawnspire_war_won`.

### 4.5.1 Teras Garam (`ch4_s5_01_salt_terraces`), sudah dibuat

- **Objektif:** "Ke Sunscar Terrace, lewat jalan rawa atau kapal dari Brineport."
- **Pemicu:** `triggers_on_map_entered` di `SunscarTerrace.tscn` (dari peta atau dermaga). `trigger_condition`: `required_flag` `ch4_mine_sealed`, `blocked_by_flag` `ch4_sunscar_arrived`.
- **Pemeran:** Raiden, Yumi (tokoh kunci fase `ch4_sunscar`, sejak `ch4_mine_sealed`), Amara dan pengasah lensa (`npc_ch4_sunscar_lensgrinder`), keduanya `DialogueActor` ber-`starts_on_stage` di gerbang timur dan di dermaga. Yang jauh dari pintu tempat pemain tiba dibuang (`entrance_radius`).
- **Dialog kunci:**
  > **Pengasah Lensa:** Lensa paling besar dikirim ke Dawnspire bulan lalu. "Untuk menara pengawas," katanya. Lensa segede pintu buat ngawasin apa?
  > **Yumi:** Buat nyalain meriam. Vane nembak ke langit di tambang. Dia lagi ngetes fokusnya.
  > **Amara:** Para tetua kuil ditahan di Dawnspire sejak lensa itu dikirim. Aku disuruh diam supaya mereka selamat. Aku capek diam.
- **Aksi:** `set_flag` `ch4_sunscar_arrived`, `ch4_sub_aurel_open`; lanjut ke isi `ch4_join_amara` (rekrut, bagian 8), yang menyalakan `ch4_amara_joined`.
- **Objektif berikutnya:** "Lensa dan para tetua dibawa ke Dawnspire. Datangi gerbang Bastion."
- **Hadiah:** Amara bergabung (Gema 13), `sunscar_glass_vial` x3.

### 4.5.2 Cap di Gerbang (`ch4_s5_02_bastion_gate`), sudah dibuat

- **Objektif:** "Lensa dan para tetua dibawa ke Dawnspire. Datangi gerbang Bastion."
- **Pemicu:** `triggers_on_map_entered` di `DawnspireBastion.tscn`. `trigger_condition`: `required_flag` `ch4_amara_joined`, `blocked_by_flag` `ch4_regent_order_seen`.
- **Pemeran:** Raiden, Amara, Aldric Venn (`DialogueActor` `AldricGate`), penjaga Bastion (`npc_ch4_dawnspire_bastion_guard`).
- **Dialog kunci:**
  > **Aldric:** Atas perintah Margravine, orang asing tidak masuk ke gerbang dalam. Ini capnya.
  > **Amara:** Cap Margravine? Margravine nggak pernah pakai tinta merah. Tinta kuil itu emas.
  > **Aldric:** ...Cap ini datang dari kamar Regent. Aku tidak pernah melihat Margravine sendiri sejak musim hujan.
  > **Raiden:** Terus siapa yang kamu jaga?
- **Aksi:** `set_flag` `ch4_regent_order_seen`.
- **Objektif berikutnya:** "Aldric meragukan cap Regent. Bicara dengannya di pos gerbang dalam."
- **Hadiah:** -

### 4.5.3 Pilihan Aldric (`ch4_s5_03_aldric_choice`), sudah dibuat

- **Objektif:** "Aldric meragukan cap Regent. Bicara dengannya di pos gerbang dalam."
- **Pemicu:** berbicara dengan Aldric (`RecruitableNPC`, `dialogue_ids` `["ch4_s5_03_aldric_choice"]`). `trigger_condition`: `required_flag` `ch4_regent_order_seen`, `not_recruited` `char_ch4_aldric`.
- **Dialog kunci:**
  > **Aldric:** Sumpahku pada Margravine, bukan pada cap. Kalau capnya palsu, sumpahku belum dilanggar. Aku ikut.
  > **Narator:** (setelah rekrut) Seorang pria berjubah juru bicara menyelinap dari pintu samping.
  > **Percival:** Aku membacakan maklumat Regent di Brineport. Aku tahu suaraku dipakai untuk bohong. Ini perjanjian asli Dewan Enam Kota. Regent menyimpannya di kamarku karena mengira aku penakut.
  > **Percival:** Aku memang penakut. Tapi aku nggak mau jadi penakut yang ikut bohong lagi.
- **Aksi:** isi `ch4_join_aldric` lalu `ch4_join_percival` (rekrut, bagian 8): `ch4_aldric_joined`, `ch4_percival_joined`. `give_item` `six_cities_charter` *(baru, Key Item: "Perjanjian Dewan Enam Kota")*.
- **Objektif berikutnya:** "Perjanjian asli ada di tangan. Bawa ke rapat Dewan Enam Kota."
- **Hadiah:** Aldric (Gema 14) dan Percival (Gema 55) bergabung.

### 4.5.4 Dewan Enam Kota (`ch4_s5_04_six_cities`), sudah dibuat

- **Objektif:** "Perjanjian asli ada di tangan. Bawa ke rapat Dewan Enam Kota."
- **Pemicu:** `StoryTrigger` di ambang `DawnspireCouncilHall.tscn` *(baru, interior 13 x 8 dengan enam kursi wakil)*. `trigger_condition`: `required_flag` `ch4_percival_joined`, `blocked_by_flag` `ch4_dawnspire_march`.
- **Titik tanpa jalan kembali (Aurel).** Baris bersyarat (`required_flag` `ch4_sub_aurel_open`, `blocked_by_flag` `ch4_sub_aurel_done`), lalu pilihan "Masuk ke rapat" / "Nanti dulu":
  > **Amara:** Aurel masih nyari cetakan lensanya. Begitu rapat ini mulai, Regent pasti nutup semua jalan ke Sunscar.
- **Pemeran:** Raiden, Percival, Regent Malvern Thorne (`NPC.tscn` di kursi ketua), wakil kota sebagai `DialogueActor` yang hanya masuk bila sudah direkrut: Edda, Marlow, Fenrik, Corvina, Amara.
- **Dialog kunci:**
  > **Regent Thorne:** Dewan tidak menerima orang asing dari Utara. Keluar.
  > **Percival:** Pasal satu perjanjian: setiap kota boleh membawa saksi. Ini saksi-saksinya.
  > **Edda:** Eastwatch. Tarifmu narik ibu-ibu ke tenda wabah.
  > **Marlow:** Brineport. Sembilan orang di bawah lantaiku bisa cerita soal tambangmu.
  > **Fenrik:** Howlfen. Botolmu bikin ayahku lupa namaku.
  > **Corvina:** Burrowdeep. Bautku buat meriammu. Kuitansinya kusimpan.
  > **Amara:** Sunscar. Lensa kami, tetua kami.
  > **Regent Thorne:** Cukup. Dawnspire dalam keadaan darurat. Dewan dibubarkan atas nama Margravine.
  > **Raiden:** Margravine yang mana? Yang kamu kunci di menara?
- **Aksi:** `set_flag` `ch4_dawnspire_march` (mengunci Aurel bila belum selesai). Fase `ch4_dawnspire` aktif (Raiden, Aldric, Guest Percival). Membuka `TowerGate` (`MapExit`, `required_flag` `ch4_dawnspire_march`) ke Tujuh Menara layar 1.
- **Objektif berikutnya:** "Regent kabur ke Tujuh Menara. Cari Margravine di puncaknya."
- **Hadiah:** 1000 Potch (dari kas Dewan, diserahkan Percival).

### 4.5.5 Tujuh Menara (`ch4_s5_05_seven_towers`), sudah dibuat

- **Objektif:** "Regent kabur ke Tujuh Menara. Cari Margravine di puncaknya."
- **Dungeon:** Tujuh Menara Dawnspire (bagian 7.5).
- **Pemicu:** `StoryTrigger` di kamar Margravine, layar 6. `trigger_condition`: `required_flag` `ch4_dawnspire_march`, `blocked_by_flag` `ch4_regent_fallen`.
- **Dialog kunci (sebelum bos):**
  > **Regent Thorne:** Lensa ini menangkap fajar dan memusatkannya. Vane hanya butuh satu. Aku menjual lima.
  > **Aldric:** Sihirnya pakai Rune palsu. Bertahan di baris belakang, serang dari jauh.
- **Pertarungan:** `battle_ch4_seven_towers` (`boss_ch4_regent_thorne`, Lv 24, HP 4800, DEF 52, `rune_ch4_false_dawn`, `spell_power_factor` 0.3), `on_win_dialogue` `ch4_s5_05b_margravine` *(baru)*. `victory_flag` `ch4_s5_boss_won`.
- **Dialog kemenangan:**
  > **Narator:** Di balik tirai, seorang perempuan tua duduk di kursi roda, pucat tapi bernapas.
  > **Margravine Isadora** *(NPC baru)*: Aldric. Kau masih memakai jubah yang kuberikan.
  > **Aldric:** Saya tidak pernah melepasnya, Margravine.
  > **Amara:** Racunnya pelan, bukan mematikan. Dia butuh tiga hari dan air kuil.
- **Aksi:** `set_flag` `ch4_regent_fallen`. Regent ditahan (hilang lewat `victory_flag`).
- **Objektif berikutnya:** "Sisa pasukan Zepharion menyerang Bastion. Pertahankan Dawnspire sampai fajar."
- **Hadiah:** 8000 Potch (bos), `margravine_circlet`, `dawnspire_guard_plate`.

### 4.5.6 Fajar di Timur (`ch4_s5_06_dawn_over_east`), sudah dibuat

- **Objektif:** "Sisa pasukan Zepharion menyerang Bastion. Pertahankan Dawnspire sampai fajar."
- **Pemicu:** `triggers_on_map_entered` di `DawnspireBastion.tscn` (keluar dari menara). `trigger_condition`: `required_flag` `ch4_regent_fallen`, `blocked_by_flag` `ch4_completed`.
- **War Battle:** `war_ch4_dawnspire_dawn` (bagian 7.10), `on_win_dialogue` `ch4_s5_06b_epilogue` *(baru)*.
- **Pemeran penutup:** Margravine Isadora, Ren, dan Yumi adalah `DialogueActor` ber-`starts_on_stage` di gerbang barat (spawn `from_towers`), tampil sejak `ch4_dawnspire_war_won` sampai `ch4_completed`; Margravine dan Ren lalu berjalan ke kota. Cassian dari `PartyStage`.
- **Dialog penutup (`ch4_s5_06b_epilogue`):**
  > **Margravine Isadora:** Dewan Enam Kota berkumpul lagi hari ini. Kursi ketujuh kami buka untuk Aethel-Crown.
  > **Cassian (bila direkrut):** Perjanjian Timur dan markas. Sungai Timur sekarang jalan dagang, bukan jalan rantai.
  > **Ren:** Seribu sembilan ratus delapan puluh tujuh. Tiap nama dapat tempat tidur di markas.
  > **Yumi:** Vane lari ke selatan. Sungai Selatan masih mampet kayu hanyut.
  > **Raiden:** Kita bersihin satu-satu. Pakai nama.
- **Aksi:** `set_flag` `ch4_completed`; `trigger_chapter_end` (`chapter_number` 4, `fade_seconds` 2.0). Bila Chapter 5 belum ada, pakai `ChapterTransition.tscn` sesuai bagian 5 `ch4_design.md`; begitu Chapter 5 dibuat, ganti dengan `set_chapter` 5 dan perjalanan langsung seperti akhir Chapter 3. `ch5_river_south_open` tetap mati.
- **Hadiah:** 3000 Potch, `bastion_tower_shield`, `dawn_silk_mantle`.

## 7. Dungeon dan War Battle

Tiap dungeon juga punya delapan layar cabang opsional; tabelnya di `docs/ch4_panduan_cerita.md`.

### 7.1 Rantai Sungai Timur (tahap 1)

Sudah dibuat: `tools/build_ch4_dungeons.py` (`ChainPost1-4.tscn`, `map_id` `eastern_chain_post_{n}`).

| Layar | Scene | Isi | Peti (`loot.json`) |
|---|---|---|---|
| 1 | `ChainPost1.tscn` | Jalan tebing dari Eastwatch, gerobak tenda terbalik | - |
| 2 | `ChainPost2.tscn` | Jalan tebing, palang dan gudang kecil | `ch4_chain_post_2`: `mega_medicine` x2 |
| 3 | `ChainPost3.tscn` | Gudang derek rantai, api unggun pemulih (bukan titik simpan) | `ch4_chain_post_3`: 500 Potch |
| 4 | `ChainPost4.tscn` | Pos rantai; Kepala Pemeriksa dan `PostGate` menghadang sampai `ch4_s1_boss_won`; jalan pintas timur ke Eastwatch sejak `ch4_ledger_found` | `ch4_chain_post_4`: `hollow_root_salve` x3 |

- Pertarungan acak `random_ch4_chain_post`, Lv 20-21, di layar 1 dan 2. Layar 3 dan 4 aman.
- Keluar setelah bos: `EastExit` layar 4 langsung ke `EastwatchFord.tscn` spawn `from_chain_post`, tempat 4.1.6 dipicu.

### 7.2 Gudang Garam Bawah (tahap 2), sudah dibuat

Sudah dibuat: `SaltVault1-5.tscn` (`map_id` `eastern_salt_vault_{n}`) di `tools/build_ch4_dungeons.py` (tema `vault`). Layar 1 kembali ke kantor bea (spawn `from_salt_vault`). Pintu air bukan `SlidingPropCutscene`: tuas `Sluice` di layar 2 menyalakan `ch4_vault_sluice_1`, yang menghapus air pasang (`Flood`, `FlagBarrier`) yang menutup jalan ke timur di layar 3. Pertarungan acak di layar 1-3. Layar 5: Ondine dan `VaultGate` menghadang sampai `ch4_s2_boss_won`; `EastExit` naik ke dermaga Brineport (spawn `from_salt_vault`) sejak `ch4_blood_moon_found`.

| Layar | Isi | Peti |
|---|---|---|
| 1 | Tangga gudang dermaga | - |
| 2 | Rak garam, kanal surut (`SlidingPropCutscene` pintu air, `moved_flag` `ch4_vault_sluice_1`) | `ch4_salt_vault_2`: `brine_fish_stew` x3 |
| 3 | Kanal pasang: jalan pintas terbuka sejak `ch4_vault_sluice_1` | `ch4_salt_vault_3`: 700 Potch |
| 4 | Ruang pompa, istirahat gratis sekali | - |
| 5 | Ruang peti Bulan Darah, bos | `ch4_salt_vault_5`: `tidewalker_boots` |

- Pertarungan acak `random_ch4_salt_vault` *(baru)*, Lv 21-22.

### 7.3 Kolam Bulan Tenggelam (tahap 3), sudah dibuat

Sudah dibuat: `SunkenPool1-5.tscn` (`map_id` `eastern_sunken_pool_{n}`, tema `pool` di `tools/build_ch4_dungeons.py`). Arah jalannya ke barat: layar 1 masuk dari timur (spawn `from_east`, kembali ke Howlfen `from_pool`). Tuas pintu air di layar 3 (`ch4_pool_drained`) menghapus air yang menutup jalan ke barat. Layar 4 api unggun pemulih, layar 5 Alpha (`boss_room()`), dan jalan setapak barat layar 5 naik ke Howlfen `from_pool` sejak `ch4_moonmad_cured`. Peti layar 5 berisi `mana_dew` x2, `mega_medicine` x2, dan 600 Potch.

| Layar | Isi | Peti |
|---|---|---|
| 1 | Jalan papan rawa, malam purnama | - |
| 2 | Kolam pertama, tiang roboh | `ch4_sunken_pool_2`: `mana_dew` x3 |
| 3 | Hutan bakau, jalan naik turun (air turun sejak `ch4_pool_drained` dari tuas di layar 3) | `ch4_sunken_pool_3`: 800 Potch |
| 4 | Lingkar batu tenggelam, api unggun klan (pemulih) | - |
| 5 | Kolam bulan, bos | `ch4_sunken_pool_5`: `rune_hearth_vow` |

- Pertarungan acak `random_ch4_east_marsh` (sudah ada), Lv 22. Cahaya malam memakai `ActorFill` (`light_cull_mask` 2).

### 7.4 Tambang Kelabu (tahap 4), sudah dibuat

Sudah dibuat: `GreyMine1-7.tscn` (`map_id` `eastern_grey_mine_{n}`, tema `mine` di `tools/build_ch4_dungeons.py`, bukan `build_grey_mine.gd`). Arah jalannya ke barat dari gerbang barat Burrowdeep; layar 7 buntu di barat. Isinya seperti tabel di bawah, dengan dua perubahan: layar 3 memakai papan merah di depan lorong runtuh (`field_ch4_grey_mine_sign`), dan di layar 5 lori bijih menutup rel sampai remnya dilepas (`ch4_mine_cart_moved`). Lorong sembilan (`BurrowdeepTunnelNine.tscn`, `eastern_burrowdeep_tunnel_nine`) memakai tema yang sama, satu layar, buntu di barat. Pertarungan acak `random_ch4_grey_mine` di layar 2, 3, 5, 6, dan lorong sembilan.

| Layar | Isi | Peti |
|---|---|---|
| 1 | Penampungan, meja mandor (4.4.4) | - |
| 2 | Rel lori, bilik tidur pengungsi | `ch4_grey_mine_2`: `mega_medicine` x3 |
| 3 | Lorong bercabang; Corvina menunjuk jalan (baris di `Inspectable` papan lorong) | `ch4_grey_mine_3`: 900 Potch |
| 4 | Mata air api unggun (istirahat, bukan titik simpan) | - |
| 5 | Jembatan jurang, lori berjalan menurut flag | `ch4_grey_mine_5`: `furnace_door_shield` |
| 6 | Gudang tabung Rune | `ch4_grey_mine_6`: `bastion_elixir` |
| 7 | Dudukan meriam, bos, lalu War Battle | - |

- Batuan dan relnya dibuat seperti Gua Pesisir: `tools/build_grey_mine.gd` *(baru)* turunan `build_sea_cavern.gd`, dari `tools/grey_mine_layout.json` *(baru)*.
- Pertarungan acak `random_ch4_grey_mine` *(baru)*, Lv 23 (`mon_ch4_kobold_tunneler` dan monster gua).

### 7.5 Tujuh Menara Dawnspire (tahap 5), sudah dibuat

Sudah dibuat: `SevenTowers1-6.tscn` (`map_id` `eastern_seven_towers_{n}`, tema `tower` di `tools/build_ch4_dungeons.py`), berjalan ke barat dari gerbang barat Dawnspire; layar 6 buntu di barat. Teka-teki cermin memakai `RuneStand` dan `Inspectable` `MirrorTurn{k}` (`field_ch4_tower_mirror_{layar}_{k}`), dengan prasasti (`field_ch4_tower_plaque_{layar}`) yang menyebut urutannya: layar 2 fajar, siang, senja; layar 4 ditambah malam. Cermin yang diputar di luar urutan mengembalikan semua flag cermin layar itu (`ch4_tower_{layar}_m{k}`), dan cermin terakhir menyalakan `ch4_tower_{layar}_lit`, yang membuka `LightGate` (`FlagBarrier`). Kapel layar 5 adalah `NPC.tscn` (`field_ch4_tower_chapel`, istirahat). Di layar 6 Regent menghadang, dan Margravine (`npc_ch4_margravine_isadora`, meminjam sheet `npc_sylvanveil_elder_second`) berdiri di sana sejak `ch4_s5_boss_won`.

| Layar | Isi | Peti |
|---|---|---|
| 1 | Aula menara, tangga melingkar | - |
| 2 | Ruang lensa pertama: teka-teki cahaya, tiga `Inspectable` cermin dengan flag bergantian (seperti Sinyal Lentera Chapter 3); salah urutan memutar `ch4_tower_mirror_wrong` | `ch4_seven_towers_2`: 1000 Potch |
| 3 | Jembatan antarmenara, angin | `ch4_seven_towers_3`: `dawn_silk_mantle` |
| 4 | Ruang lensa kedua (empat cermin) | - |
| 5 | Kapel kecil, istirahat gratis | `ch4_seven_towers_5`: `bastion_elixir` x2 |
| 6 | Kamar Margravine, bos | - |

- Pertarungan acak `random_ch4_seven_towers` *(baru)*, Lv 24.

### 7.6 `war_ch4_eastwatch_ford` (tahap 1), sudah dibuat

- **Hasil simulasi:** lihat catatan di 7.8. `terrain` baru: `~` arungan (gerak 2), `w` air dalam, `D` dermaga pengungsi (`is_goal`); warnanya lewat `tile_color`.

- **Arena:** `WarBattleArena.tscn`. Peta: dua tepi sungai dipisahkan petak arungan (`terrain` `ford` *(baru)*: gerak -1, bertahan -10%).
- **Menang:** bertahan 6 giliran (`hold_turns`). **Kalah:** pasukan Raiden habis, atau musuh menginjak petak dermaga pengungsi (`is_goal`).
- **Pasukan pemain:** party aktif lalu cadangan (`party_limit` 6), `fallback_units` `edda_rafts` (Infanteri) dan milisi, dengan sekutu tetap dua `edda_rafts` dan satu regu pemanah.
- **Musuh:** pasukan Dewan (Infanteri, Kavaleri) dan dua regu Pemanah di tebing.
- **Events:** giliran 3 dialog Edda ("Rakit kedua siap!") dan `spawn` `edda_rafts` kedua; giliran 5 dialog Cassian.
- `victory_flag`: `ch4_ford_cleared` (dinyalakan juga oleh dialog kemenangan; keduanya aman karena flag yang sama).

### 7.7 `war_ch4_brineport_harbor` (tahap 2), sudah dibuat

- **Hasil simulasi:** lihat catatan di 7.8. Bentuk mulut jalannya meniru Northwatch; serbuan sisi giliran 2 memakai pengawal Serikat, bukan Kavaleri (yang langsung menyerbu perahu). Medan baru `H` (tumpukan karung garam, tidak bisa dilewati); perahu pelarian memakai `D`. Unit Nerys di War Battle belum dibuat; ia ikut bila ada di party seperti petarung lain.

- **Arena:** `WarBattleArena.tscn`. Dermaga sempit, gudang terbakar (`ignite` giliran 4).
- **Menang:** bertahan 7 giliran. Petak `is_goal`: perahu pelarian.
- **Fallback:** `brineport_guild` (pembelot Serikat, Infanteri). Nerys (bila direkrut) ikut sebagai unit `nerys` dan si Camar memberi +1 gerak di petak dermaga.
- **Events:** giliran 2 dialog Marlow; giliran 6 dialog Vesper (bersyarat).

### 7.8 `war_ch4_howlfen_siege` (tahap 3), sudah dibuat

- Memakai `WarBattleArena.tscn` biasa. Medan baru `m` (rawa, gerak 2 untuk semua kelas, bukan hanya Kavaleri) dan `L` (rumah panjang klan, `is_goal`). Bentuk mulut jalannya meniru Northwatch. Giliran 4: Garda Fajar dan infanteri lewat rawa di kedua sisi; giliran 6: dialog Induk Kawanan dan satu infanteri.
- **Hasil simulasi War Battle Chapter 4** (21 Desember 2026, uji tanpa layar, sekutu hanya bergerak dan menyerang di empat baris depan tujuan musuh; cara uji ini memenangkan `war_ch3_northwatch` 8 dari 8 dengan sisa sekitar 425 pasukan):

  | War Battle | Menang | Sisa pasukan |
  |---|---|---|
  | `war_ch4_eastwatch_ford` | 8/8 | sekitar 525 |
  | `war_ch4_brineport_harbor` | 6/6 | sekitar 210 |
  | `war_ch4_howlfen_siege` | 6/6 | sekitar 230 |

  Sekutu yang hanya menunggu di petak awalnya kalah di semua War Battle, termasuk Northwatch, jadi angka ini mengandaikan pemain yang menghadang musuh di depan tujuan. Kavaleri (`ai` `rush`) yang muncul dekat tujuan hampir selalu lolos; jangan memunculkannya di jalur samping yang pendek.

- **Arena:** `WarBattleHowlfen.tscn` *(baru, turunan `WarBattleArena.tscn`)*. `terrain` `marsh` *(baru)*: Kavaleri gerak -2.
- **Menang:** bertahan 8 giliran.
- **Fallback:** `fenrik_clan` (Infanteri, Lycanthrope) dua unit; `ulva_herbalists` (penyembuh) hanya bila Ulva direkrut.
- **Events:** giliran 4 `spawn` pasukan Garda Fajar dari utara; giliran 6 dialog Induk Kawanan.

### 7.9 `war_ch4_grey_mine_exodus` (tahap 4), sudah dibuat

- Memakai `WarBattleArena.tscn` biasa (bukan `WarBattleGreyMine.tscn`). Medan baru `R` (dinding batu), `r` (reruntuhan), `b` (penyangga kayu), `c` (rel lori), dan `X` (mulut lorong, `is_goal`), semuanya diwarnai `tile_color`. Bentuk mulut lorongnya meniru Northwatch.
- Bertahan 9 giliran; `evacuated_by_turn` menghitung pengungsi sampai 1987. Giliran 3: dialog penyangga runtuh dan satu infanteri dari sisi kiri (`burn_landmark` tidak dipakai, karena hanya mengganti gambar landmark Sylvanveil). Giliran 7: dialog Kepala Lorong dan satu infanteri.
- Hasil simulasi (cara uji di 7.8): menang 8/8, sisa sekitar 425 pasukan. Dengan bala bantuan Garda Fajar di giliran 5 musuh sesekali lolos ke mulut lorong (6-7 dari 8), jadi bala bantuan itu dihapus.

- **Arena:** `WarBattleGreyMine.tscn` *(baru)*, lorong sempit.
- **Menang:** `evacuated_by_turn` 9: pengungsi sampai petak keluar dalam sembilan giliran.
- **Fallback:** `kobold_tunnelers` (Pasukan Berat, menutup lorong di belakang). Skrit (bila direkrut) ikut sebagai unit `skrit`.
- **Events:** giliran 3 `burn_landmark` penyangga runtuh (menutup satu jalur); giliran 7 dialog Kepala Lorong.

### 7.10 `war_ch4_dawnspire_dawn` (tahap 5), sudah dibuat

- Memakai `WarBattleArena.tscn` biasa (bukan `WarBattleDawnspire.tscn`), dengan bentuk mulut jalan seperti Tambang Kelabu. Medan baru `K` (gerbang dalam Bastion, `is_goal`). `party_limit` 8, sekutu tetap dua `dawnspire_guard`. Musuh awal tiga infanteri dan satu pemanah; giliran 3 dua infanteri dari sisi, giliran 5 dialog Margravine dari balkon, giliran 7 satu infanteri, giliran 9 dialog matahari terbit (tanpa perubahan cahaya arena).
- Unit 70 pasukan untuk kota yang rekrutan missable-nya terlewat belum dibuat; `fallback_units` memakai unit penuh.
- Hasil simulasi (cara uji di 7.8): menang 8/8, sisa sekitar 580 pasukan. Pasukan Berat musuh (unggul atas Infanteri, kelas Raiden) membuat komandan gugur di semua percobaan (0/8), begitu juga tambahan satu regu pemanah di giliran 5 (4/8), jadi keduanya tidak dipakai. Musuh di sini mengincar komandan, bukan gerbang.

- **Arena:** `WarBattleDawnspire.tscn` *(baru)*, halaman Bastion dan tiga gerbang.
- **Menang:** bertahan 9 giliran. `party_limit` 8.
- **Fallback (unit enam kota):** `edda_rafts`, `brineport_guild`, `fenrik_clan`, `kobold_tunnelers`, `dawnspire_guard`, dan pemanah Hollow. Kota yang rekrutan missable-nya terlewat mengirim unit dengan pasukan 70 alih-alih 100 (Wren: pemanah Hollow, Nerys: `brineport_guild`, Ulva: tanpa `ulva_herbalists`, Skrit: `kobold_tunnelers`, Aurel: `dawnspire_guard` tanpa lensa). Hukuman ringan, bukan penghalang.
- **Events:** giliran 5 dialog Margravine dari balkon; giliran 9 matahari terbit (cahaya arena berubah).

**Uji setiap War Battle** sesuai aturan CLAUDE.md: pemain yang menjaga mulut jalan hampir selalu menang. Ulangi setelah mengubah angka serangan musuh.

## 8. Rekrutmen

Semua rekrutan memakai `RecruitableNPC.gd` di tempatnya, kecuali yang direkrut di tengah story (dialog rekrut dipanggil lewat `next_node` atau `on_win_dialogue`). `RecruitableNPC` hilang sendiri setelah direkrut, dan `waiting_line` di `characters.json` diucapkan selama syaratnya belum terpenuhi. Semua dialog rekrut sudah ada di `dialogue.json` dan memakai `not_recruited` sebagai penjaga anti-ulang.

### 8.1 Tujuh rekrutan wajib

| Rekrutan | Dialog | Syarat (`trigger_condition`) | Tempat | Dipicu | Flag |
|---|---|---|---|---|---|
| Edda (spesialis, Boatworks) | `ch4_join_edda` | `ch4_ford_arrived`, `not_recruited` | Dermaga rakit Eastwatch | Berbicara (sudah dipasang) | `ch4_edda_joined` |
| Marlow (spesialis, **penjaga penginapan markas**) | `ch4_join_marlow` | `ch4_brineport_arrived`, `not_recruited`; NPC-nya baru muncul sejak `ch4_inn_refugees_seen` | Penginapan Jangkar Asin, meja kedua | Berbicara setelah 4.2.2 | `ch4_marlow_joined` |
| Fenrik (petarung) | `ch4_join_fenrik` | `ch4_fenrik_beaten`, `not_recruited` | Lingkar batu Howlfen | Dari 4.3.3 | `ch4_fenrik_joined` |
| Corvina (spesialis, **penjual perlengkapan markas**) | `ch4_join_corvina` | `ch4_burrowdeep_arrived`, `not_recruited` | Kios baja lorong tiga | Berbicara (4.4.2) | `ch4_corvina_joined` |
| Amara (petarung, penyembuh) | `ch4_join_amara` | `ch4_sunscar_arrived`, `not_recruited` | Kuil kolam garam | Dari 4.5.1 | `ch4_amara_joined` |
| Aldric (petarung) | `ch4_join_aldric` | `ch4_regent_order_seen`, `not_recruited` | Pos gerbang dalam Dawnspire | Berbicara (4.5.3) | `ch4_aldric_joined` |
| Percival (spesialis) | `ch4_join_percival` | `ch4_aldric_joined`, `not_recruited` | Pos gerbang dalam | Langsung setelah Aldric (4.5.3) | `ch4_percival_joined` |

- **Marlow** mengambil alih penginapan markas sejak bergabung: `field_ch4_marlow_inn` (Menginap, Save Game, Nanti Saja), `Residents` di `CastleBar.tscn`. Penjaga Bar tinggal mengganti anggota party. Penginapan Jangkar Asin tetap buka dengan `npc_ch4_brineport_innkeeper`.
- **Corvina** membuka Equipment Shop markas lewat `shop` fasilitasnya, di `CastleArmorShop.tscn`. Ia Guest wajib selama fase `ch4_grey_mine`, lalu kembali ke tokonya.
- **Petarung saat party penuh:** Fenrik, Amara, dan Aldric membuka `PartyRosterUI` sendiri. Naskah tidak mengandaikan mereka langsung bertarung, kecuali lewat `story_party.json` (Fenrik di `ch4_howlfen_pack`, Aldric di `ch4_dawnspire`).
- Tidak ada rekrutan wajib yang bisa terlewat: dialog rekrutnya dipanggil dari story atau NPC-nya tetap berdiri sampai direkrut, dan story berikutnya mensyaratkan flag rekrutnya.

### 8.2 Lima missable

Diatur `missables.json` (sudah ada): saat `locked_by_flag` menyala dan sub-story belum selesai, `close_flags` (`_open`, `_active`) dimatikan dan `locked_flag` dinyalakan, lalu `GameState.set_flag()` menolak flag selesainya. Jangan mengunci lewat aksi dialog. Tiap langkah memakai `blocked_by_flag` flag berikutnya supaya tidak terulang.

| Rekrutan | Dibuka | Langkah | Selesai | Batas (`locked_by_flag`) | Titik tanpa jalan kembali |
|---|---|---|---|---|---|
| Wren (Pemanah) | 4.1.3 `ch4_sub_wren_open` | 3 | `ch4_sub_wren_done` | `ch4_ledger_found` | Ambang pos rantai (4.1.5) |
| Nerys (Fighter) | 4.2.1 `ch4_sub_nerys_open` | 3 | `ch4_sub_nerys_done` | `ch4_brineport_sealed` | Mulai blokade (4.2.6) |
| Ulva (spesialis, Infirmary) | 4.3.1 `ch4_sub_ulva_open` | 3 | `ch4_sub_ulva_done` | `ch4_howlfen_siege_won` | Mulai pengepungan (4.3.6) |
| Skrit (Fighter cepat) | 4.4.1 `ch4_sub_skrit_open` | 3 | `ch4_sub_skrit_done` | `ch4_mine_sealed` | Lorong keluar (4.4.6) |
| Aurel (spesialis, Alchemy Lab) | 4.5.1 `ch4_sub_aurel_open` | 3 | `ch4_sub_aurel_done` | `ch4_dawnspire_march` | Masuk rapat Dewan (4.5.4) |

Setiap titik tanpa jalan kembali punya **baris peringatan** dari rekan party (`condition`: `required_flag` = `_open`, `blocked_by_flag` = `_done`) dan **pilihan konfirmasi** sebelum flag penguncinya menyala. Tempat yang ditinggalkan diberi `Inspectable` ber-`required_flag` `locked_flag`.

#### Wren, Busur Kayu Ek

1. **Bertemu (`ch4_sub_wren_01_treehouse`).** Wren (`RecruitableNPC`, `required_flag` `ch4_sub_wren_open`) di jalan utama Hollow (8,6, 5,6), dipasang lewat `story` kota di `tools/build_ch4_towns.py`. `trigger_condition`: `required_flag` `ch4_sub_wren_open`, `blocked_by_flag` `ch4_sub_wren_active`. Sampai langkah 2 selesai, ia mengulang `waiting_line`.
   > **Wren:** Tali busur Ayah disita di tenda pemeriksa, yang di gerbang timur desa. Tenda itu dijaga siang malam. Kalian kan pinter nyelinap?
2. **Menyelinap (`ch4_sub_wren_02_tent`).** Tenda pemeriksa cabang di dalam Hollow (dekor `Tent` di (24, -9) dekat gerbang timur; `HollowRoad` tidak dikunjungi lagi sejak 4.1.3). Dua patroli "petugas kesehatan" (`towns.eastern_hollow` di `patrols.json`, selama `ch4_sub_wren_open` dan belum `_active`, `defeated_flag` `ch4_sub_wren_patrol_{a,b}_beaten`, encounter `battle_ch4_hollow_patrol`) menjaga depannya. `Inspectable` peti tenda, `trigger_condition`: `required_flag` `ch4_sub_wren_open`, `blocked_by_flag` `ch4_sub_wren_active`. Ketahuan berarti pertarungan kecil, bukan gagal.
   - Aksi: `give_item` `wren_bowstring` *(baru, Key Item: "Tali Busur Ek")*, `set_flag` `ch4_sub_wren_active`.
3. **Kembali (`ch4_sub_wren_done`, sudah ada).** Berbicara dengan Wren. `trigger_condition`: `required_flag` `ch4_sub_wren_active`, `not_recruited` `char_ch4_wren`. Merekrut Wren dan menyalakan `ch4_sub_wren_done`.
- **Terlewat:** `WrenTreeEmpty` (`Inspectable`, `required_flag` `ch4_sub_wren_locked`) di tempat Wren berdiri. Patroli tenda hilang karena `ch4_sub_wren_open` dimatikan saat terkunci.

#### Nerys, Tombak Pasang Asin

1. **Bertemu (`ch4_sub_nerys_01_pier` *(baru)*).** Nerys di dermaga nelayan Brineport. `trigger_condition`: `required_flag` `ch4_sub_nerys_open`, `blocked_by_flag` `ch4_sub_nerys_dockhands_beaten`.
   > **Nerys:** Si Camar ditahan di gudang Serikat, alasannya "pajak belum lunas". Pajaknya aku bayar dua kali. Siang begini, gudangnya cuma dijaga kuli. Kuli bayaran.
2. **Gudang Serikat.** `Inspectable` pintu gudang perahu (`ch4_sub_nerys_02_shed` *(baru)*), `trigger_condition`: `required_flag` `ch4_sub_nerys_open`, `blocked_by_flag` `ch4_sub_nerys_dockhands_beaten`. Aksi `start_battle` `battle_ch4_guild_dockhands` (`victory_flag` `ch4_sub_nerys_dockhands_beaten`), `on_win_dialogue` `ch4_sub_nerys_03_gull` *(baru)*, yang menyalakan `ch4_sub_nerys_active`.
3. **Kembali (`ch4_sub_nerys_done`, sudah ada).** Berbicara dengan Nerys di samping si Camar. `trigger_condition`: `required_flag` `ch4_sub_nerys_active`, `not_recruited`.
- **Terlewat:** tambatan kosong, `Inspectable` "tali tambat si Camar dipotong" (`ch4_sub_nerys_locked`).

#### Ulva, Penghitung Bulan

1. **Bertemu (`ch4_sub_ulva_01_hut` *(baru)*).** Ulva di pondok jamu tepi rawa Howlfen. `trigger_condition`: `required_flag` `ch4_sub_ulva_open`, `blocked_by_flag` `ch4_sub_ulva_active`.
   > **Ulva:** Daun bulan. Tiga kolam. Ambil yang tenggelam. Yang mengapung sudah mati.
2. **Tiga kolam.** Tiap kolam punya dua `Inspectable` di titik yang sama: daun tenggelam (`required_flag` `ch4_sub_ulva_open`, `blocked_by_flag` `ch4_sub_ulva_leaf_{n}`) menyalakan `ch4_sub_ulva_leaf_{n}` *(baru)*; daun mengapung hanya baris "Yang ini mengapung. Ulva bilang jangan." Setelah ketiganya, dialog kolam terakhir memeriksa ketiga flag lewat baris bersyarat dan menyalakan `ch4_sub_ulva_active`.
3. **Kembali (`ch4_sub_ulva_done`, sudah ada).** `trigger_condition`: `required_flag` `ch4_sub_ulva_active`, `not_recruited`.
- **Bonus:** bila Ulva direkrut sebelum 4.3.5, Alpha langsung sadar (cabang dialog) dan `ulva_herbalists` ikut di 7.8 dan 7.10.
- **Terlewat:** pondok terkunci, `Inspectable` "pintu pondok dipalang dari luar; klan sudah pindah" (`ch4_sub_ulva_locked`).

#### Skrit, Cakar Lorong Gelap

1. **Bertemu (`ch4_sub_skrit_01_market` *(baru)*).** Skrit di lorong pasar kerikil. `trigger_condition`: `required_flag` `ch4_sub_skrit_open`, `blocked_by_flag` `ch4_sub_skrit_tunnel_cleared`.
   > **Skrit:** Lorong sembilan. Lentera Ibu jatuh di sana. Tiga belas belokan. Ada yang gigit di belokan sebelas. Kalian yang gigit balik, ya?
2. **Lorong sembilan.** `MapExit` dari Burrowdeep ke `BurrowdeepTunnelNine.tscn` *(baru, satu layar)*, `required_flag` `ch4_sub_skrit_open`, `blocked_by_flag` `ch4_mine_sealed`. `StoryTrigger` di ujung lorong: `start_battle` `battle_ch4_tunnel_crawlers` (`victory_flag` `ch4_sub_skrit_tunnel_cleared`), `on_win_dialogue` `ch4_sub_skrit_02_lantern` *(baru)*: `give_item` `skrit_mother_lantern` *(baru, Key Item: "Lentera Ibu Skrit")*, `set_flag` `ch4_sub_skrit_active`.
3. **Kembali (`ch4_sub_skrit_done`, sudah ada).** `trigger_condition`: `required_flag` `ch4_sub_skrit_active`, `not_recruited`.
- **Terlewat:** lorong sembilan ditutup; `Inspectable` di mulutnya "lentera padam di balik reruntuhan" (`ch4_sub_skrit_locked`).

#### Aurel, Kaca Matahari

1. **Bertemu (`ch4_sub_aurel_01_furnace` *(baru)*).** Aurel di tungku kaca Sunscar. `trigger_condition`: `required_flag` `ch4_sub_aurel_open`, `blocked_by_flag` `ch4_sub_aurel_active`.
   > **Aurel:** Cetakan lensa induk dibawa ke gudang garam di teras bawah. Petinya bertanda matahari, tapi ada tiga peti bertanda matahari. Yang asli dingin di tangan, karena kacanya tebal.
2. **Gudang garam.** Tiga `Inspectable` peti; hanya satu (`ch4_sub_aurel_02_crate` *(baru)*) menyalakan `ch4_sub_aurel_active` dan memberi `aurel_lens_mold` *(baru, Key Item: "Cetakan Lensa Induk")*. Dua lainnya baris "Petinya hangat. Isinya cuma garam." Tanpa pertarungan.
3. **Kembali (`ch4_sub_aurel_done`, sudah ada).** `trigger_condition`: `required_flag` `ch4_sub_aurel_active`, `not_recruited`.
- **Terlewat:** tungku kaca dingin, `Inspectable` "abu di tungku sudah dingin; Aurel pergi" (`ch4_sub_aurel_locked`).

### 8.3 Cerita kota (opsional), sudah dibuat

Dialog dan flag-nya berawalan `ch4_town_{ford,hollow,brineport,howlfen,burrowdeep,sunscar,dawnspire}_`: `_started`, flag tiap langkah, lalu `_done`. Naskahnya di `dialogue.json`.

| Kota | Cerita | Terbuka sejak | Pemberi cerita | Langkah |
|---|---|---|---|---|
| Eastwatch Ford | Gema di Balik Bendungan | `ch4_ford_cleared` | Warga Arungan | Baca papan di gerobak timur, tarik tali atas lalu tali tengah di bendungan tepi sungai, bawa arsip pulang |
| Oakhaven Hollow | Benih Lumbung Musim Hujan | `ch4_hollow_cleared` dan `ch4_marlow_joined` | Tetua Hollow | Tiga karung benih, urutan bebas; yang di batang tumbang dijaga dua orang-orangan sawah |
| Brineport | Lentera Kapal Tanpa Bendera | `ch4_brineport_sealed` | Buruh Dermaga | Lentera barat dermaga, tanda "dua pendek, satu panjang" di peti timur, lawan penyelundup |
| Howlfen | Lagu Kabut untuk Anak-Anak Klan | `ch4_howlfen_siege_won` | Tetua Fenris | Sentuh batu kabut (barat), bulan (tengah), air (timur); salah urut mengulang |
| Burrowdeep | Cetak Biru Rel Terdalam | `ch4_mine_sealed` | Skitter | Tiga potong gambar, urutan bebas; yang di kios timur dijaga dua mandor bayaran |
| Sunscar Terrace | Cermin Suar di Puncak Angin | `ch4_amara_joined` | Pekerja Kolam Garam | Dua patokan, lalu putar lensa di kincir ke tenggara, miring dua garis |
| Dawnspire Bastion | Nama-Nama di Dinding Fajar | `ch4_completed` | Pelayan Bastion | Tiga daftar nama, urutan bebas, lalu piagam di dinding pelataran tenggara |

- Pertarungannya `battle_ch4_town_{hollow_scarecrows,brineport_smugglers,burrowdeep_foremen}`.
- Key Item: `ford_ration_archive`, `nakhoda_false_seal`, `burrow_drill_blueprint` (ketiganya diserahkan di akhir), dan `dawn_accord_charter` (disimpan pemain).

## 9. Hadiah progres

| Tahap | Potch story | Bos | Item kunci | Perlengkapan dan Rune | Markas |
|---|---|---|---|---|---|
| 1 | 1500 (War Battle) | 5600 | Kantong Perak Regent, Buku Catatan Pemeriksa | - | Perahu bebas ke Eastwatch (`ch4_river_east_open`) |
| 2 | 1900 | 6000 | Manifest Ganda Serikat, Botol Bulan Darah | `tidewalker_boots`, `brineport_sailcloth_vest` | Marlow menjaga penginapan |
| 3 | 2600 | 3000 | - | `rune_hearth_vow`, `steel_greaves` | - |
| 4 | 2800 | 7000 | Buku Daftar Tambang | `tunnel_steel_shield`, `burrow_steel_plate`, `kobold_dark_goggles` | Corvina menjual perlengkapan; pengungsi tambang tinggal di markas |
| 5 | 4000 | 8000 | Perjanjian Dewan Enam Kota | `margravine_circlet`, `dawnspire_guard_plate`, `bastion_tower_shield`, `dawn_silk_mantle` | Kursi Aethel-Crown di Dewan |

- Total Potch story sekitar 13.200 dan bos 29.600 (angka `potch` bos di `monsters.json`, belum termasuk pengiringnya dan bonus 15% tiap musuh tambahan), ditambah peti dungeon sekitar 3.900 dan hadiah pertarungan acak. Potch bos sengaja dibiarkan setinggi ini (keputusan 21 Desember 2026), jadi menempa ke Lv 7-8 tidak butuh farming.
- Item yang belum ada di `items_equip.json` (Key Item *(baru)* di atas) wajib ditambahkan dengan `category` `key` sebelum dialognya dimasukkan; `GameState.add_item()` mengembalikan `false` bila ID-nya tidak ada.

## 10. Adegan markas Chapter 4

Dipasang di `CastleEventHall.tscn` dan didaftarkan di `event_hall.dialogues` (`castle.json`):

| Dialog *(baru)* | Syarat | Isi | Flag |
|---|---|---|---|
| `ch4_hq_east_report` | `ch4_river_east_open`, belum `ch4_hq_east_report_done` | Cassian melapor ke markas: Sungai Timur terbuka, buku pemeriksa jadi bukti | `ch4_hq_east_report_done` |
| `ch4_hq_refugees_arrive` | `ch4_mine_sealed`, belum `ch4_hq_refugees_done` | Pengungsi tambang tiba lewat dermaga; Ren dan ibunya; Marlow membuka penginapan untuk mereka (bila direkrut) | `ch4_hq_refugees_done` |
| `ch4_hq_before_dawnspire` | `ch4_sunscar_arrived`, belum `ch4_hq_dawnspire_plan_done` | Rapat di meja peta sebelum Dawnspire (juga lewat `MapTable`) | `ch4_hq_dawnspire_plan_done` |

Ketiganya opsional dan tidak menjadi syarat story utama, jadi tidak ada dead-end bila pemain tidak pulang ke markas.

## 11. Daftar yang perlu dibuat

1. **Dialog** `dialogue.json`: story 4.1.4 sampai 4.5.6 beserta dialog lanjutan `*b_*`, langkah sub-story `ch4_sub_*_0{n}_*`, `Inspectable` tempat yang ditinggalkan, dan tiga adegan markas.
2. **Flag baru:** `ch4_inn_refugees_seen`, `ch4_sub_ulva_leaf_{1,2,3}`, `ch4_sub_wren_patrol_beaten`, `ch4_vault_sluice_1`, `ch4_pool_drained`, `ch4_hq_*_done`. Semua berawalan `ch4_` supaya tidak muncul di Chapter 1-3.
3. **Key Item** *(baru)*: `regent_silver_purse`, `inspector_ledger`, `salt_guild_manifest`, `blood_moon_vial`, `grey_mine_register`, `six_cities_charter`, `wren_bowstring`, `skrit_mother_lantern`, `aurel_lens_mold`.
4. **NPC** *(baru)*: `npc_ch4_hollow_elder` (Tetua Hollow), `npc_ch4_margravine_isadora`, dan penempatan rekrutan sebagai `RecruitableNPC` di tiap kota.
5. **Scene** *(baru)*: lima dungeon (4 + 5 + 5 + 7 + 6 layar), `BrineportGuildHall`, `BrineportCustoms`, `BurrowdeepMoot`, `BurrowdeepTunnelNine`, `DawnspireCouncilHall`, dan arena `WarBattleHowlfen`, `WarBattleGreyMine`, `WarBattleDawnspire`. Kota dibuat ulang lewat `tools/build_ch4_towns.py`, jadi pintu dan pemicu baru ditambahkan di skrip itu, bukan di scene.
6. **Data:** `objectives` baru di `eastern_map`, `story_party.json` (lima fase baru), `war_battles.json` (lima War Battle), `terrain` `ford` dan `marsh` di `war_rules.json`, unit `edda_rafts`, `loot.json` (peti dungeon), `patrols.json` (patroli tenda Hollow), encounter acak dungeon, dan `docks` `river_dock_eastwatch` untuk perahu bebas.
7. **Uji:** jalankan `python tools/audit_ch4_story.py` sampai tidak ada flag `ch4_` yang dibaca tetapi tidak dinyalakan; uji alur tiap tahap headless tanpa menulis slot simpanan; ulangi simulasi bos dan War Battle setelah mengubah angka.
