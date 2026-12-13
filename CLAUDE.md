# Project Architecture & Rules: Suikoden-Style HD-2D JRPG (Godot 4)

## 1. Project Overview
- **Engine:** Godot 4.x (Forward+ Renderer untuk mendukung efek HD-2D: Depth of Field, Dynamic Shadows, Volumetric Fog, dan Bloom).
- **Genre:** Classic Turn-Based JRPG (2.5D / HD-2D Isometric ala Suikoden II Remaster).
- **Core Mechanics:** 
  - **Party aktif & cadangan:** Pertarungan turn-based dengan maksimal 6 anggota aktif (3 Front Row, 3 Back Row) dan Weapon Range (`S`, `M`, `L`). Karakter ke-7 dan seterusnya otomatis menjadi cadangan (`GameState.reserve_party`) dan bisa ditukar ke slot aktif lewat `GameState.set_party_slot()`.
  - **True Rune & Magic Slot System** (Head, Right Hand, Left Hand) dengan sistem Spell Charges (Level 1-4 MP).
  - **Sovereign Crest Rune (True Rune milik Raiden, `hero_01`):** Raiden memulai game **tanpa Rune**. Ia mendapatkan Sovereign Crest Rune di tengah Chapter 1 lewat event dramatis di Gua Pesisir. Adegan sebelum event itu tidak boleh menampilkan Raiden memiliki lambang atau memakai kekuatannya. Level spell terbuka menurut jumlah Gema Cakrawala yang terkumpul:

    | Spell Level | Syarat terbuka |
    |---|---|
    | 1 - Cakrawala Radiance | Langsung aktif setelah event Gua Pesisir; satu-satunya yang aktif di Chapter 1 |
    | 2 | 25 Gema Cakrawala |
    | 3 | 60 Gema Cakrawala |
    | 4 | 108 Gema Cakrawala |

    Syaratnya tercatat di `unlock_condition` tiap spell (`runes.json`). `GameState.gd` memeriksanya setiap kali flag, jumlah Gema, atau rune berubah. Rune dipasang lewat aksi dialog `equip_rune` di `ev05b_rune_awakening` (event Gua Pesisir).
  - **108 Gema Cakrawala (The 108 Echoes of the Firmament):** Sistem perekrutan 108 karakter sekaligus penggerak perkembangan Castle HQ. Setiap karakter memegang satu nomor Gema yang unik di `characters.json`:

    | Tingkat | `echo_tier` | `echo_number` | Peran |
    |---|---|---|---|
    | 36 Gema Langit | `Celestial` | 1-36 | Tokoh kunci dan komandan |
    | 72 Gema Bumi | `Terrestrial` | 37-108 | Spesialis, pengrajin, dan petarung pendukung |

    Gelarnya disimpan di `echo_title`. Istilah lama (108 Stars, Star of Destiny, `star_title`) tidak dipakai lagi.
  - **Aliansi dan Guest:** `GameState.recruit_character(id, tipe)` menerima `"alliance"` (bawaan, anggota tetap) atau `"guest"`. Di dialog: aksi `recruit_character` dengan `recruit_type` opsional, dan `remove_guest` untuk melepas Guest saat ia berpisah. `RecruitBanner.tscn` (di `FieldBase.tscn`) selalu menampilkan pemberitahuannya; jangan membuat sendiri.
    - Guest disimpan di `GameState.guest_party` (maksimal 2), terpisah dari `active_party` dan `reserve_party`. Guest ketiga ditolak, jadi lepas salah satunya dulu di cerita.
    - Guest tidak pernah masuk arena, tidak mendapat EXP, dan tidak bisa ditukar ke barisan tempur. Perlengkapan, Rune, dan senjatanya hanya bisa dilihat. Ia tetap tampil dan berbicara di dialog.
    - Guest tidak dihitung sebagai Gema, baik di `recruited_echoes`, Prasasti, syarat spell, maupun ringkasan simpanan. Merekrutnya lagi sebagai `alliance` menjadikannya anggota tetap dengan level menyusul rata-rata party.
  - **Tampilan party di peta:** Saat menjelajah hanya Raiden (`GameState.get_protagonist_id()`) yang tampil, apa pun susunan party-nya; jangan membuat pengikut. Anggota party aktif dan Guest baru muncul selama dialog yang memuat barisnya: `PartyStage.gd` (di `FieldBase.tscn`) memunculkan mereka di sekitar Raiden lalu menghapusnya saat dialog selesai. Yang sudah menjadi `DialogueActor` dialog itu atau `NPCInteractable` yang sedang tampil dilewati, jadi adegan dengan posisi khusus cukup memasang `DialogueActor` sendiri.
  - **Prasasti Cakrawala:** Daftar 108 Gema (`FirmamentTabletUI`) hanya dibuka lewat Key Item `firmament_tablet` di tas, bukan dari menu jeda. Tetua Desa (penjaga arsip) memberikannya lewat dialog `hq_firmament_tablet` setelah flag `castle_hq_obtained` menyala. Adegan mendapatkan markas belum dibuat; adegan itu harus menyalakan flag tersebut dan menempatkan Tetua Desa di markas.
  - **Tas:** Tombol Item di PartyMenu membuka `InventoryUI.tscn` dengan tab Item, Rune, Equipment, dan Key Item. Item `heal` dan `restore_charges` yang `usable_in`-nya berisi `field` bisa dipakai di sini. Key Item bisa digunakan bila punya `use_action`. Rune dan Equipment hanya ditampilkan.
  - **Resonansi Cakrawala (Firmament Resonance):** Menggantikan sistem Unite Attack biasa. Karakter dengan gelar Gema yang selaras dapat memicu serangan kombinasi khusus dan memperkuat segel Sovereign Crest Rune milik Raiden.
    - Pasangan yang selaras didefinisikan di `unites.json` (`members`) dan dijalankan `UniteSystem.gd`. Nama teknis `unite` dipertahankan di kode dan data; teks untuk pemain memakai "Resonansi".
    - Semua anggota harus ada di party aktif, masih hidup, dan giliran rekannya di ronde itu ikut terpakai.
    - Pembukaan segel Sovereign Crest Rune mengikuti jumlah Gema yang terkumpul (lihat tabel di atas).
  - **Simpan hanya di penginapan:** Pemain menyimpan lewat GuestLedger, pilihan Save Game dari penjaga penginapan, atau setelah menginap (`InnUI.gd`). Dialog penjaga penginapan selalu punya tiga pilihan: "Menginap" (aksi `stay_at_inn`), "Save Game" (aksi `open_save`), dan "Nanti Saja". Memuat hanya bisa di `TitleScreen`; PartyMenu (menu jeda) dan layar akhir chapter hanya punya tombol "Return to Title". Tarif dan penjaganya ada di `inn` pada `shops.json`.
  - **Awal permainan:** Game dibuka di `scenes/ui/TitleScreen.tscn` (`run/main_scene`); tombol New Game memanggil `GameState.reset_new_game()` lalu memulai di `scenes/world/RaidenHouseInterior.tscn`. Urutan prolog: rumah Raiden, pos jaga Soren, latihan tanding, titipan Tetua Desa (`oakhaven_errand_started`, membuka gerbang timur Ishwara), World Map, kunjungan pertama ke Oakhaven (`oakhaven_first_visit_done`), menyerahkan `oakhaven_medicine` ke Tetua Desa (`ev00c_harvest_banquet`, menyalakan `harvest_banquet_started`), pesta dan serangan di api unggun (`ev00d_banquet_alarm`), lalu `IshwaraGate.tscn`. Suasana pendudukan di Oakhaven baru muncul setelah `kael_joined`. Perubahan cahaya map (siang ke malam, malam ke pagi) mengikuti flag cerita lewat `LightTransition.gd`.
  - **Kontrol:** Tombol bawaan ada di Input Map (`project.godot`). `ControlSettings.gd` menerapkan perubahan pemain dari `user://controls.cfg`, dan `ControlSettingsUI.tscn` (dibuka dari TitleScreen dan PartyMenu) mengubahnya. Daftar aksi dan nama tombol ada di `controls.json`; `menu_action` adalah aksi `ui_*` yang ikut berubah. Petunjuk tombol di teks memakai `{button}`, jangan menulis nama tombolnya langsung.
  - **Volume:** Volume tiap bus audio (`volumes` di `audio.json`) diatur di menu Settings yang sama dan disimpan `AudioManager.gd` di `user://audio.cfg`.
  - **Aksi dialog khusus:** `temp_remove_party` mengeluarkan anggota dari party tanpa menghapus level dan perlengkapannya, misalnya saat ia tampil sebagai NPC; `return_party` mengembalikannya dan wajib dijalankan sebelum pertarungan yang membutuhkannya. `wake_up_from_bed` menjalankan animasi bangun tidur (`BedSleeper.gd`: duduk, bergeser ke tepi, melompat turun). Sprite yang berbaring dimiringkan sekitar -45 derajat, bukan rata, agar tidak tampak pipih; selimutnya mesh `Blanket3D` di kasur. Aksi dengan `pause_dialogue: true` menyembunyikan dialog sampai scene memancarkan `EventBus.cutscene_action_completed(type)`; setiap aksi yang dipakai seperti ini wajib memancarkannya, juga saat adegannya tidak bisa diputar. Pilihan dialog (`choices`) juga boleh punya `actions`. NPC cerita muncul lewat flag (`required_flag`), bukan lewat aksi.
  - **Key Item:** Item berkategori `key` di `items_equip.json` selalu memunculkan `KeyItemPopup.tscn` (di `FieldBase.tscn` dan `BattleArena.tscn`) lewat `GameState.add_item()`, baik dari dialog (`give_item`), peti, maupun hadiah pertarungan. Jangan memunculkan pemberitahuan sendiri.
  - **Rumus damage serangan biasa:** `max(1, int((PWR + senjata) x 0.95 - DEF x 0.85))`, lalu kritikal 1,5x dari hasil itu. Angkanya ada di `battle_rules.json`. Sihir dan Resonansi memakai pengalinya sendiri, tanpa faktor 0.95.
  - **Jangkauan senjata:** `S` hanya dari baris depan ke baris depan, `M` dari mana pun ke baris depan, `L` bebas. Penyerang `S` di baris belakang baru boleh menyerang bila baris depannya terisi dan semuanya sudah KO; baris depan yang kosong sejak awal tidak dihitung. Sebagai target, baris belakang bisa dikenai begitu tidak ada yang berdiri di depannya. Resonansi dan sihir tidak terikat jangkauan.
  - **Tampilan serangan:** Tiap senjata di `characters.json` dan `monsters.json` wajib punya `attack_style`, yaitu kunci `weapon_styles` di `battle_effects.json` (`type` `slash` atau `projectile`, dengan gambar `fx_swing_*.png` 4 frame atau `fx_*.png` menghadap kanan). Ini hanya tampilan dan tidak memengaruhi jangkauan.
  - **Auto Battle dan Kabur:** Aturannya ada di `auto_battle` dan `flee` pada `battle_rules.json`. Auto Battle mati lagi di tiap pertarungan baru. Kabur nonaktif melawan monster `is_boss` dan di encounter dengan `can_flee: false`; pakai ini untuk pertarungan cerita yang tidak bisa dipicu ulang. Kabur menyimpan HP dan charge terakhir, sedangkan kalah mengembalikannya.
  - **Kekuatan monster:** Statistik di `monsters.json` berlaku di `base_level`; `scaling_per_level` mengubahnya per level, termasuk `base_attack` senjatanya. Boss bisa punya `shield` (DEF tambahan), `rune_ids`, `skills`, dan `ai` (`special_interval` + `special_actions`, dipakai bergantian tiap sekian giliran). Musuh tidak punya spell charge. Pengali spell di `runes.json` dibuat untuk MGC party, jadi boss ber-MGC tinggi wajib memakai `spell_power_factor` (Malakor 0.3); nilai kecil saja sudah mengubah peluang menang drastis.
  - **Gaya dialog:** Percakapan sehari-hari yang santai ("aku/kamu", "nggak", "kok", "sih"), kalimat pendek, tidak puitis. Hindari kata kaku seperti "panji", "garnisun", "titah", "artefak", "legiun"; pakai "bendera", "pos jaga", "perintah", "benda kuno", "pasukan". Pejabat Zepharion memakai "kau/tidak". Kael tetap memakai "tidak".
  - **Warga tanpa nama:** `AmbientCitizenSpawner.gd` (di `FieldBase.tscn`) membuat warga dari `towns` di `ambient_npcs.json` menurut `map_id`. Dengan `position` mereka berdiri mengobrol, dengan `waypoints` mereka berjalan bolak-balik dan bisa ditembus pemain. Ucapannya (`barks`, yang pertama terpenuhi dipakai) tampil di `BarkBubble.tscn`. Jauhkan jalurnya minimal 1,5 unit dari pintu dan NPC cerita agar tidak merebut tombol interaksi. Jangan memakai sprite penjaga toko atau tokoh bernama dari kota yang sama, supaya tidak terlihat kembar.
  - **Toko desa:** Tiap desa punya `item_shop`, `armor_shop`, `rune_shop`, dan `inn` di `shops.json`. Penjaganya dipasang lewat `town_id` dan `facility_id` (`FacilityNPC.gd`), dan toko dibuka dengan `EventBus.shop_requested`. Fasilitas Ishwara hanya ada di `IshwaraPeaceful.tscn`.
  - **Masa pencekaman:** Setelah manifest dicuri (`oakhaven_dock_cleared`) di Oakhaven dan setelah `north_fallen` di Brindle, kota menjadi mendung (`LockdownLight`), warga di luar rumah hilang (`blocked_by_flag` di `npcs.json` dan `ambient_npcs.json`), dan patroli Zepharion muncul. Warga baru di kedua kota wajib memakai `blocked_by_flag` yang sama.
  - **Patroli:** `PatrolSpawner.gd` (di `FieldBase.tscn`) membuat `ZepharionPatrol.tscn` dari `towns` di `patrols.json` menurut `map_id`. Yang melihat pemain memunculkan "!", mengejar, lalu memulai `encounter_id`. Menang menyalakan `defeated_flag` sehingga patroli itu tidak muncul lagi. Setelah kabur atau kalah ada jeda aman (`grace_seconds`). Patroli tidak melihat menembus bangunan dan tidak bergerak selama dialog.
  - **Adegan di tengah dialog:** Aksi `play_cutscene` (`cutscene_id`, `pause_dialogue: true`) menjalankan turunan `FieldCutscene.gd` di peta yang ID-nya sama; cukup isi `_play()`. Pemeran memakai `DialogueActor` (`enter()`, `run_to()`, `collapse()`), pemain memakai `PlayerController3D.run_to()`.
  - **Berlayar:** `ShipExit` di Oakhaven menuju `SailingCutscene.tscn`, yang lalu pindah ke `SeaCavernPath.tscn`. Adegan ini bisa dilewati pemain. Gua Pesisir dan Brindle terhubung dua arah lewat `SeaCavernDoor` (spawn `from_brindle` dan `from_sea_cavern`).
  - **World Map:** `WorldMap.tscn` (`WorldMapController.gd`) menghubungkan Ishwara, Jalur Hutan Utara, Oakhaven, dan Brindle lewat `LocationPortal3D`. Semua datanya ada di `world_map` pada `maps.json`:
    - `locations`: nama, tujuan menurut flag (`destinations`, yang pertama terpenuhi dipakai), dan `locked_notice`.
    - `random_encounters.zones`: wilayah monster (utara/pesisir). Langkah di `safe_paths` (jalan setapak) tidak memicu pertarungan.
    - Posisi terakhir pemain disimpan di `GameState.world_location_id` dan `world_position`, dan ikut tersimpan di save.
    - `MapExit` kota menuju World Map memakai `spawn_id` = ID lokasinya.

## 2. Visual & Resolution Standards
- **Base Viewport:** 1920x1080 (Stretch Mode: `canvas_items`, Aspect: `expand`).
- **World Space:** 3D Environment (`Node3D`) menggunakan kamera perspektif (`Camera3D`, FOV 35, sudut kemiringan -35 derajat) dengan `Sprite3D` untuk karakter dan objek 2D.
- **Character Sprites:** Pixel-art HD 128x128 px (`Texture Filter: Nearest` pada material `Sprite3D`, `Billboard: Disabled` atau `Y-Billboard`, `Alpha Cut: Discard`).
- **Lingkungan HD-2D:** Semua peta dan arena memakai `HD2DWorldEnvironment.gd`, yang menyalin `assets/environment/HD2DEnvironment.tres` (ACES, bloom, SSAO, kabut volumetrik) lalu memberi warna suasana sendiri. Depth of Field dan jarak kamera diatur `FieldCameraRig.gd`.
- **Sprite karakter:** Selain aturan di atas, `Shaded`, `Cast Shadow: On`, dan `layers = 2` (agar tidak terkena bayangannya sendiri), dengan `BlobShadow.tscn` (Decal) di telapak kaki.
- **Sheet petarung dan peta:** `assets.battle_sheet` (4x3 frame, hanya menghadap lawan) dimainkan `BattleSprite3D.gd` menurut `battle_sprite`: `stance`, `windup`, `strike` (mengayun, kena, gerak lanjutan), `recover`, dan `drawn_direction` (-1 bila gambarnya menghadap kiri, 1 bila kanan). `assets.overworld_sprite` (tanpa senjata, 512x1920: lima arah dari depan ke kiri sampai belakang, tiap arah diam, jalan, lari) dimainkan `CharacterSprite3D.gd` di semua peta bila filenya ada; bila belum, peta memakai `sprite_sheet`. Arah kanan dicerminkan dengan `flip_h`, irama larinya `field_sprite.run_anim_scale` kali irama jalan. Di arena tokoh selalu bersenjata. Kedua PNG dibuat dari gambar AI oleh `tools/build_sprite_sheets.py`; jangan menyuntingnya langsung.
- **Tekstur lingkungan:** Pixel-art 256x256 px yang berulang tiap 4 unit (`tex_{nama}.png`), dengan normal map `tex_{nama}_n.png`.
- **Geometri bangunan:** Dinding, atap, pintu, dan balok tidak boleh punya muka yang sebidang; beri jarak minimal 0,03 unit atau sambungkan ujungnya supaya tidak berkedip. Mesh yang diperkecil jauh (skala di bawah 0,5) jangan memakai material triplanar dunia (`mat_*.tres`, ketajaman 50): hasilnya bisa NaN dan tampil hitam menyala. Dua bangunan berdampingan tidak boleh beratap saling menembus. `Camera3D` memakai `near = 0.25`.
- **Kapal:** Mesh `Ship.tscn` (`assets/meshes/ship_*.res`) dibuat oleh `tools/build_ship.gd`; ubah bentuknya di sana, bukan di scene. Materialnya memakai UV, jadi kapal boleh bergerak dan diperkecil.
- **Kamera mundur:** `CameraZone.gd` menjauhkan kamera selama pemain di areanya, untuk benda besar seperti kapal di dermaga.
- **Arena pertarungan:** `floor_texture` dan `backdrop` di `encounters.json` menentukan lantai dan latar (`scenes/battle/backdrops/`) sesuai lokasi.
- **Dialogue Portraits:** 512x512 px ilustrasi anime cel-shaded dengan dukungan variasi emosi (`neutral`, `angry`, `sad`, `surprised`, `happy`).

## 3. Directory Structure
```text
res://
├── assets/
│   ├── environment/    # HD2DEnvironment.tres (pencahayaan dasar semua peta)
│   ├── audio/          # BGM (format: bgm_{track}.ogg, daftar di audio.json) & SFX (.wav)
│   ├── meshes/         # Mesh hasil tools/ (kapal)
│   ├── portraits/      # Potret dialog karakter (format: {char_id}_{emotion}.png)
│   ├── sprites/        # Sprite sheet karakter & musuh (format: {char_id}_sheet.png)
│   └── textures/       # Tekstur lantai, dinding, dan environment HD-2D
├── data/
│   └── json/           # Database murni game (characters.json, runes.json, dialogue.json, items_equip.json, unites.json, dll.)
├── scenes/
│   ├── battle/         # BattleArena.tscn, BattleUnit.tscn, FloatingText.tscn, effects/ (efek aksi), backdrops/ (latar arena)
│   ├── castle/         # CastleHQ.tscn & ruangan fasilitas
│   ├── ui/             # TitleScreen.tscn, TitleDiorama.tscn (latar 2.5D layar judul), ConfirmPanel.tscn, ControlSettingsUI.tscn (menu Settings, beserta .gd-nya), DialogueBox.tscn, PartyMenu.tscn, InventoryUI.tscn (tas), RecruitBanner.tscn, FirmamentTabletUI.tscn, BattleHUD.tscn
│   └── world/          # Peta field (mewarisi FieldBase.tscn), NPC.tscn, ItemPickup.tscn, ZepharionPatrol.tscn, SailingCutscene.tscn, HouseInterior.tscn, ShopInterior.tscn, dan InnInterior.tscn (template rumah, toko, dan penginapan; turunannya di interiors/), dan props/
└── scripts/
    ├── autoload/       # Singleton: GameState.gd, DataManager.gd, AudioManager.gd, EventBus.gd, SceneFlow.gd (pindah scene & pertarungan), ControlSettings.gd (tombol)
    ├── battle/         # TurnManager.gd, DamageCalculator.gd, UniteSystem.gd (Resonansi Cakrawala), UniteCinematic.gd & ResonanceBeam.gd (animasi Resonansi), BattleSprite3D.gd (sprite petarung), AutoBattleAI.gd, WeaponStyle.gd, WeaponSlash.gd & WeaponProjectile.gd (efek senjata), BattleEffect.gd, BattleBackdrop.gd, FloatingText.gd
    └── world/          # PlayerController3D.gd, PartyStage.gd (anggota party saat dialog), NPCInteractable.gd, StoryTrigger.gd, DialogueActor.gd, MapExit.gd, EncounterManager.gd, WorldMapController.gd, LocationPortal3D.gd, FlagVisibility.gd, NPCSpawner.gd, AmbientCitizenNPC.gd, AmbientCitizenSpawner.gd, PatrolSpawner.gd, ZepharionPatrol.gd, FieldCutscene.gd (beserta ArrowVolleyCutscene.gd, ActorEntranceCutscene.gd, HutHideCutscene.gd), SailingCutscene.gd, CameraZone.gd, DoorPortal3D.gd, BedSleeper.gd, RandomLootChest.gd, FacilityNPC.gd, ShopkeeperNPC.gd, InnkeeperNPC.gd, GuestLedger.gd, HD2DWorldEnvironment.gd, BlobShadow.gd, OcclusionFader.gd (benda yang menutupi pemain jadi tembus pandang)