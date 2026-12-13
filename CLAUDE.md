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
  - **Resonansi Cakrawala (Firmament Resonance):** Menggantikan sistem Unite Attack biasa. Karakter dengan gelar Gema yang selaras dapat memicu serangan kombinasi khusus dan memperkuat segel Sovereign Crest Rune milik Raiden.
    - Pasangan yang selaras didefinisikan di `unites.json` (`members`) dan dijalankan `UniteSystem.gd`. Nama teknis `unite` dipertahankan di kode dan data; teks untuk pemain memakai "Resonansi".
    - Semua anggota harus ada di party aktif, masih hidup, dan giliran rekannya di ronde itu ikut terpakai.
    - Pembukaan segel Sovereign Crest Rune mengikuti jumlah Gema yang terkumpul (lihat tabel di atas).
  - **Simpan hanya di penginapan:** Pemain menyimpan lewat GuestLedger atau setelah menginap (`InnUI.gd`). Memuat hanya bisa di `TitleScreen`; PartyMenu (menu jeda) dan layar akhir chapter hanya punya tombol "Return to Title". Tarif dan penjaganya ada di `inn` pada `shops.json`.
  - **Awal permainan:** Game dibuka di `scenes/ui/TitleScreen.tscn` (`run/main_scene`); tombol New Game memanggil `GameState.reset_new_game()` lalu memulai di `scenes/world/RaidenHouseInterior.tscn`. Urutan prolog: rumah Raiden, pos jaga Soren, latihan tanding, titipan Tetua Desa (`oakhaven_errand_started`, membuka gerbang timur Ishwara), World Map, kunjungan pertama ke Oakhaven (`oakhaven_first_visit_done`), pesta panen, lalu `IshwaraGate.tscn`. Suasana pendudukan di Oakhaven baru muncul setelah `kael_joined`. Perubahan cahaya map (siang ke malam, malam ke pagi) mengikuti flag cerita lewat `LightTransition.gd`.
  - **Kontrol:** Tombol bawaan ada di Input Map (`project.godot`). `ControlSettings.gd` menerapkan perubahan pemain dari `user://controls.cfg`, dan `ControlSettingsUI.tscn` (dibuka dari TitleScreen dan PartyMenu) mengubahnya. Daftar aksi dan nama tombol ada di `controls.json`; `menu_action` adalah aksi `ui_*` yang ikut berubah. Petunjuk tombol di teks memakai `{button}`, jangan menulis nama tombolnya langsung.
  - **Volume:** Volume tiap bus audio (`volumes` di `audio.json`) diatur di menu Settings yang sama dan disimpan `AudioManager.gd` di `user://audio.cfg`.
  - **Gaya dialog:** Percakapan sehari-hari yang santai ("aku/kamu", "nggak", "kok", "sih"), kalimat pendek, tidak puitis. Pejabat Zepharion memakai "kau/tidak". Kael tetap memakai "tidak".
  - **Warga tanpa nama:** `AmbientCitizenSpawner.gd` (di `FieldBase.tscn`) membuat warga dari `towns` di `ambient_npcs.json` menurut `map_id`. Dengan `position` mereka berdiri mengobrol, dengan `waypoints` mereka berjalan bolak-balik dan bisa ditembus pemain. Ucapannya (`barks`, yang pertama terpenuhi dipakai) tampil di `BarkBubble.tscn`. Jauhkan jalurnya minimal 1,5 unit dari pintu dan NPC cerita agar tidak merebut tombol interaksi. Jangan memakai sprite penjaga toko atau tokoh bernama dari kota yang sama, supaya tidak terlihat kembar.
  - **Toko desa:** Tiap desa punya `item_shop`, `armor_shop`, `rune_shop`, dan `inn` di `shops.json`. Penjaganya dipasang lewat `town_id` dan `facility_id` (`FacilityNPC.gd`), dan toko dibuka dengan `EventBus.shop_requested`. Fasilitas Ishwara hanya ada di `IshwaraPeaceful.tscn`.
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
- **Tekstur lingkungan:** Pixel-art 256x256 px yang berulang tiap 4 unit (`tex_{nama}.png`), dengan normal map `tex_{nama}_n.png`.
- **Arena pertarungan:** `floor_texture` dan `backdrop` di `encounters.json` menentukan lantai dan latar (`scenes/battle/backdrops/`) sesuai lokasi.
- **Dialogue Portraits:** 512x512 px ilustrasi anime cel-shaded dengan dukungan variasi emosi (`neutral`, `angry`, `sad`, `surprised`, `happy`).

## 3. Directory Structure
```text
res://
├── assets/
│   ├── environment/    # HD2DEnvironment.tres (pencahayaan dasar semua peta)
│   ├── audio/          # BGM (format: bgm_{track}.ogg, daftar di audio.json) & SFX (.wav)
│   ├── portraits/      # Potret dialog karakter (format: {char_id}_{emotion}.png)
│   ├── sprites/        # Sprite sheet karakter & musuh (format: {char_id}_sheet.png)
│   └── textures/       # Tekstur lantai, dinding, dan environment HD-2D
├── data/
│   └── json/           # Database murni game (characters.json, runes.json, dialogue.json, items_equip.json, unites.json, dll.)
├── scenes/
│   ├── battle/         # BattleArena.tscn, BattleUnit.tscn, FloatingText.tscn, effects/ (efek aksi), backdrops/ (latar arena)
│   ├── castle/         # CastleHQ.tscn & ruangan fasilitas
│   ├── ui/             # TitleScreen.tscn, TitleDiorama.tscn (latar 2.5D layar judul), ConfirmPanel.tscn, ControlSettingsUI.tscn (menu Settings, beserta .gd-nya), DialogueBox.tscn, PartyMenu.tscn, FirmamentTabletUI.tscn, BattleHUD.tscn
│   └── world/          # Peta field (mewarisi FieldBase.tscn), NPC.tscn, ItemPickup.tscn, HouseInterior.tscn, ShopInterior.tscn, dan InnInterior.tscn (template rumah, toko, dan penginapan; turunannya di interiors/), dan props/
└── scripts/
    ├── autoload/       # Singleton: GameState.gd, DataManager.gd, AudioManager.gd, EventBus.gd, SceneFlow.gd (pindah scene & pertarungan), ControlSettings.gd (tombol)
    ├── battle/         # TurnManager.gd, DamageCalculator.gd, UniteSystem.gd (Resonansi Cakrawala), UniteCinematic.gd & ResonanceBeam.gd (animasi Resonansi), BattleEffect.gd, BattleBackdrop.gd, FloatingText.gd
    └── world/          # PlayerController3D.gd, NPCInteractable.gd, StoryTrigger.gd, DialogueActor.gd, MapExit.gd, EncounterManager.gd, WorldMapController.gd, LocationPortal3D.gd, FlagVisibility.gd, NPCSpawner.gd, AmbientCitizenNPC.gd, AmbientCitizenSpawner.gd, DoorPortal3D.gd, RandomLootChest.gd, FacilityNPC.gd, ShopkeeperNPC.gd, InnkeeperNPC.gd, GuestLedger.gd, HD2DWorldEnvironment.gd, BlobShadow.gd, OcclusionFader.gd (benda yang menutupi pemain jadi tembus pandang)