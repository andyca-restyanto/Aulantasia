extends Node
## Bus sinyal global untuk komunikasi lintas sistem yang saling berjauhan.
##
## Tidak menyimpan state. Pengirim memanggil `EventBus.<sinyal>.emit(...)`,
## penerima menyambung di `_ready()`.

## Dipancarkan setelah sebuah map selesai disiapkan.
@warning_ignore("unused_signal")
signal map_entered(map_id: String, display_name: String)

## Nama area di dalam peta yang baru dimasuki pemain (lihat ExplorationDirector).
@warning_ignore("unused_signal")
signal area_banner_requested(title: String, subtitle: String)

## Kualitas gambar atau Depth of Field berubah (lihat GraphicsSettings).
@warning_ignore("unused_signal")
signal graphics_changed

## Dipancarkan setiap physics frame saat pemain berpindah tempat di field.
@warning_ignore("unused_signal")
signal player_moved(world_position: Vector3)

## Dipancarkan saat nilai flag cerita berubah di GameState.
@warning_ignore("unused_signal")
signal flag_changed(flag_name: String, value: bool)

## Dipancarkan saat karakter baru bergabung, atau saat Guest berubah menjadi Aliansi.
## `recruit_type` = `GameState.RECRUIT_ALLIANCE` atau `GameState.RECRUIT_GUEST`.
@warning_ignore("unused_signal")
signal character_recruited(character_id: String, recruit_type: String)

## Dipancarkan setiap kali seorang karakter naik satu level atau lebih.
@warning_ignore("unused_signal")
signal character_leveled_up(character_id: String, level: int)

## Dipancarkan saat rune di sebuah slot karakter berubah; `rune_id` kosong = dilepas.
@warning_ignore("unused_signal")
signal rune_equipped(character_id: String, slot_name: String, rune_id: String)

## Dipancarkan saat susunan 6 slot party atau `GameState.guest_party` berubah.
@warning_ignore("unused_signal")
signal party_changed(party_slots: Array[String])

## Dipancarkan saat cadangan melebihi `GameState.get_reserve_limit()` dan kelebihannya dipindah ke
## bar markas. Ambil daftar yang belum diberitahukan lewat `GameState.take_reserve_overflow()`.
@warning_ignore("unused_signal")
signal reserve_overflowed(character_ids: Array[String])

## Tokoh kunci fase cerita masuk party yang penuh dan menggeser `displaced_id` (ke cadangan, atau ke
## bar bila cadangan penuh). PartyRosterUI meminta pemain memilih siapa yang keluar setelah dialog.
@warning_ignore("unused_signal")
signal story_member_required(member_id: String, displaced_id: String)

## Minta DialogueBox memulai dialog (mis. dari NPC); diabaikan jika `trigger_condition` belum terpenuhi.
@warning_ignore("unused_signal")
signal dialogue_requested(dialogue_id: String)

## Minta DialogueBox menampilkan ucapan satu baris warga (`text` di `npcs.json`).
@warning_ignore("unused_signal")
signal npc_line_requested(npc_id: String, text: String)

## Dipancarkan saat dialog mulai tampil; kontrol pemain dikunci sampai `dialogue_finished`.
@warning_ignore("unused_signal")
signal dialogue_started(dialogue_id: String)

## Dipancarkan setiap kali sebuah node dialog tampil; dipakai untuk menggerakkan pemeran di field.
@warning_ignore("unused_signal")
signal dialogue_node_shown(dialogue_id: String, node_id: String)

## Dipancarkan setelah dialog ditutup dan semua aksinya dijalankan.
@warning_ignore("unused_signal")
signal dialogue_finished(dialogue_id: String)

## Dipancarkan NPC atau pemeran tepat sebelum ia menghilang dari peta, supaya CastDepartures bisa
## mengantarnya pergi. `is_walking` = ia sudah berjalan ke `exit_offset`-nya.
@warning_ignore("unused_signal")
signal cast_departure_requested(member: Node3D, is_walking: bool)

## Minta pindah ke scene lain; ditangani SceneFlow setelah dialog yang berjalan selesai.
## `spawn_id` = kunci `spawns` map tujuan di `maps.json`, atau `""` untuk `player_spawn`.
@warning_ignore("unused_signal")
signal scene_change_requested(scene_path: String, spawn_id: String)

## Minta perpindahan scene berikutnya memudar ke hitam dulu selama `seconds`, lalu memudar masuk
## dengan lama yang sama. Dipancarkan sebelum `scene_change_requested`.
@warning_ignore("unused_signal")
signal scene_fade_requested(seconds: float)

## Dipancarkan saat objek yang bisa dipakai pemain berganti; `""` = tidak ada.
@warning_ignore("unused_signal")
signal interaction_prompt_changed(prompt: String)

## Minta FieldHUD menampilkan teks `notices` dari `field_text.json`, diisi dengan `values`.
@warning_ignore("unused_signal")
signal field_notice_requested(notice_key: String, values: Dictionary)

## Minta memulai pertarungan; ditangani SceneFlow setelah dialog yang berjalan selesai.
@warning_ignore("unused_signal")
signal battle_requested(request: BattleRequest)

## Dipancarkan saat cerita menutup sebuah chapter, sebelum pindah ke scene berikutnya.
@warning_ignore("unused_signal")
signal chapter_ended(chapter_number: int)

## Minta FirmamentTabletUI dibuka (Key Item "Prasasti Cakrawala" di InventoryUI).
@warning_ignore("unused_signal")
signal firmament_tablet_requested

## Dipancarkan setelah FirmamentTabletUI ditutup.
@warning_ignore("unused_signal")
signal firmament_tablet_closed

## Minta MonsterBookUI dibuka (aksi dialog `open_monster_book`, buku Linnea di markas).
@warning_ignore("unused_signal")
signal monster_book_requested

## Minta WaystoneUI dibuka (aksi dialog `open_waystone_travel`, Nahla di markas).
@warning_ignore("unused_signal")
signal waystone_travel_requested

## Minta SquadUI dibuka (aksi dialog `open_squads`, meja peta Balairung selama cerita pembagian tim).
@warning_ignore("unused_signal")
signal squads_requested

## Minta daftar lantai kastil dibuka di WaystoneUI (aksi dialog `open_castle_lift`, lift Gimble di markas).
@warning_ignore("unused_signal")
signal castle_lift_requested

## Minta daftar tukar perlengkapan set dibuka di WaystoneUI (aksi dialog `open_barter`, Rikkit di markas).
@warning_ignore("unused_signal")
signal barter_requested

## Memindahkan besi pemberat (aksi dialog `move_weights`), didengar CounterweightLifts. `place` adalah
## `rack` atau nama node lift. `amount` positif = taruh, negatif = ambil, 0 = ambil semuanya.
@warning_ignore("unused_signal")
signal weights_move_requested(place: String, amount: int)

## Minta BlacksmithUI dibuka (aksi dialog `open_blacksmith`).
@warning_ignore("unused_signal")
signal blacksmith_requested

## Minta ShopUI dibuka dengan dagangan `facility_id` milik `town_id` di `shops.json`.
@warning_ignore("unused_signal")
signal shop_requested(town_id: String, facility_id: String)

## Minta daftar anggota di bar markas dibuka (aksi dialog `open_party_bar`); ditangani PartyRosterUI.
@warning_ignore("unused_signal")
signal party_bar_requested

## Minta menginap (aksi dialog `stay_at_inn`); ditangani InnkeeperNPC di penginapan itu.
@warning_ignore("unused_signal")
signal inn_stay_requested

## Minta daftar slot simpan ditampilkan; ditangani InnUI, yang hanya ada di titik simpan.
@warning_ignore("unused_signal")
signal save_requested

## Dipancarkan saat perlengkapan di sebuah slot karakter berubah; `item_id` kosong = dilepas.
@warning_ignore("unused_signal")
signal gear_equipped(character_id: String, slot_name: String, item_id: String)

## Dipancarkan setelah senjata seorang karakter naik level tempa.
@warning_ignore("unused_signal")
signal weapon_forged(character_id: String, weapon_level: int)

## Dipancarkan saat jumlah uang party berubah.
@warning_ignore("unused_signal")
signal potch_changed(amount: int)

## Dipancarkan setelah semua unit ditempatkan di BattleArena.
@warning_ignore("unused_signal")
signal battle_started(encounter_id: String)

## Dipancarkan saat giliran sebuah unit dimulai (atau diulang bila perintahnya tidak valid).
@warning_ignore("unused_signal")
signal battle_turn_started(unit: BattleUnit)

## Dipancarkan BattleHUD setelah pemain memilih perintah lengkap dengan targetnya.
@warning_ignore("unused_signal")
signal battle_command_selected(action: BattleAction)

## Dipancarkan setelah efek sebuah aksi diterapkan.
@warning_ignore("unused_signal")
signal battle_action_resolved(action: BattleAction, results: Array[DamageCalculator.HitResult])

## Dipancarkan TurnManager saat animasi Resonansi Cakrawala dimulai, sebelum damage-nya kena.
@warning_ignore("unused_signal")
signal battle_unite_started(action: BattleAction)

## Dipancarkan setelah party mencoba kabur; bila berhasil, `battle_finished(false)` menyusul.
@warning_ignore("unused_signal")
signal battle_flee_attempted(actor: BattleUnit, is_success: bool)

## Minta BattleArena menurunkan satu musuh lagi (skill ber-`effect_type` `summon`) ke slot kosong.
@warning_ignore("unused_signal")
signal battle_summon_requested(enemy_id: String)

## Dipancarkan saat kemampuan khusus monster bekerja. `message_key` = kunci di `messages` pada
## `battle_text.json`, `values` = isi teksnya.
@warning_ignore("unused_signal")
signal battle_effect_triggered(message_key: String, values: Dictionary)

## Dipancarkan saat HP atau spell charge sebuah unit berubah.
@warning_ignore("unused_signal")
signal battle_unit_changed(unit: BattleUnit)

## Dipancarkan saat salah satu pihak habis.
@warning_ignore("unused_signal")
signal battle_finished(is_victory: bool)

## Dipancarkan aksi dialog `start_war_battle`; dijalankan SceneFlow.
@warning_ignore("unused_signal")
signal war_battle_requested(request: WarBattleRequest)

## Dipancarkan WarBattleArena setelah medannya siap.
@warning_ignore("unused_signal")
signal war_battle_started(war_battle_id: String)

## Dipancarkan WarBattleArena begitu menang, saat pesannya mulai tampil.
@warning_ignore("unused_signal")
signal war_battle_won(war_battle_id: String)

## Pemain memilih mengulang War Battle yang baru saja kalah.
@warning_ignore("unused_signal")
signal war_battle_retry_requested()

## Dipancarkan setelah War Battle selesai. `false` = kalah dan pemain memilih kembali ke judul.
@warning_ignore("unused_signal")
signal war_battle_finished(is_victory: bool)

## Dipancarkan SceneFlow setelah pesan kalah selesai tampil; GameOverUI membuka layarnya.
@warning_ignore("unused_signal")
signal game_over_requested()

## Dipancarkan saat jumlah sebuah item di inventori berubah.
@warning_ignore("unused_signal")
signal item_count_changed(item_id: String, count: int)

## Dipancarkan ControlSettings setelah tombol di InputMap berubah.
@warning_ignore("unused_signal")
signal controls_changed

## Minta BarkBubble menampilkan ucapan singkat di atas kepala `speaker` selama `seconds`.
@warning_ignore("unused_signal")
signal bark_requested(speaker: Node3D, text: String, seconds: float)

## Dipancarkan aksi dialog `wake_up_from_bed`; dijalankan BedSleeper di map.
@warning_ignore("unused_signal")
signal wake_up_requested

## Dipancarkan aksi dialog `play_cutscene`; dijalankan FieldCutscene di peta yang ID-nya sama.
@warning_ignore("unused_signal")
signal cutscene_requested(cutscene_id: String)

## Dipancarkan scene setelah adegan sebuah aksi dialog selesai. DialogueBox menunggunya sebelum
## lanjut jika aksi itu memakai `pause_dialogue: true`; `action_type` = `type` aksinya.
@warning_ignore("unused_signal")
signal cutscene_action_completed(action_type: String)

## Dipancarkan setiap kali pemain memperoleh item berkategori `key`.
@warning_ignore("unused_signal")
signal key_item_obtained(item_id: String)

## Dipancarkan saat dialog memberi item biasa: ID item -> jumlahnya. Key Item tidak termasuk.
@warning_ignore("unused_signal")
signal gift_received(items: Dictionary[String, int])
