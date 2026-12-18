---
description: Mengubah konsep cerita menjadi database JSON (karakter Gema Cakrawala, rune, Resonansi, dan percakapan) sesuai standar CLAUDE.md.
---

Bertindaklah sebagai **Lead Narrative & JRPG Systems Designer** untuk game bergaya Suikoden II Remaster.

Baca terlebih dahulu file `CLAUDE.md` serta file yang sudah ada di `data/json/characters.json`, `data/json/runes.json`, `data/json/unites.json`, dan `data/json/dialogue.json`. Ikuti struktur entri yang sudah ada di tiap file.

Berdasarkan konsep cerita/bab baru dari user:
$ARGUMENTS

Lakukan tugas berikut secara berurutan:
1. **Ekstraksi Karakter & Statistik:** Tambahkan karakter baru beserta identitas Gema Cakrawala, senjata (`S`/`M`/`L`), statistik dasar seimbang, dan slot Rune ke dalam `data/json/characters.json` tanpa menghapus data karakter lama.
   - `echo_number`: nomor unik 1-108 yang belum dipakai karakter lain. Periksa semua nomor yang sudah ada sebelum memilih.
   - `echo_tier`: `Celestial` (Gema Langit, nomor 1-36) untuk tokoh kunci dan komandan, atau `Terrestrial` (Gema Bumi, nomor 37-108) untuk spesialis, pengrajin, dan petarung pendukung.
   - `echo_title`: gelar Gema karakter, misalnya `"Gema Pertama: Inti Cakrawala (Prime Echo)"`. Jangan memakai `star_title` atau istilah Star of Destiny.
   - Sertakan juga `castle_facility`, serta `recruitable`, `recruited_by_default`, `field_movement`, `field_sprite`, dan `assets` yang dibaca langsung oleh game.
   - Party aktif maksimal 6 orang. Karakter yang direkrut saat party penuh otomatis masuk cadangan (`GameState.reserve_party`), jadi jangan menulis adegan yang mengandaikan lebih dari 6 anggota aktif.
2. **Ekstraksi Rune Baru (Jika ada):** Jika cerita memperkenalkan sihir atau Rune Purba baru, tambahkan definisi dan level spell-nya ke `data/json/runes.json`. Setiap spell wajib punya `spell_level` (1-4) dan `max_charges`.
3. **Resonansi Cakrawala (Jika ada):** Jika cerita menunjukkan ikatan antarkarakter yang Gemanya selaras, tambahkan serangan kombinasinya ke `data/json/unites.json` dengan `id`, `name`, `members` (minimal 2 ID karakter, maksimal 6), `target` (`single_enemy`, `row_enemies`, atau `all_enemies`), dan `power_multiplier`. Perbarui juga `unite_partners` semua anggotanya di `characters.json`.
4. **Penulisan Skenario Dialog JSON:** Ubah alur adegan menjadi struktur dialog bercabang di `data/json/dialogue.json`. Pastikan setiap node memiliki `speaker_id`, `emotion` (`neutral`, `angry`, `sad`, `surprised`, `happy`), `portrait_side`, serta `actions` (`recruit_character` atau `set_flag`) jika adegan tersebut memicu perekrutan atau progres cerita.
5. **Ringkasan Laporan:** Setelah memperbarui file JSON, tampilkan ringkasan singkat ID karakter baru beserta nomor, tingkat, dan gelar Gemanya, jumlah Gema Langit (dari 36) dan Gema Bumi (dari 72) yang sudah terisi, Resonansi baru, ID dialog, dan nama file aset gambar (`sprite_sheet` & `portrait_prefix`) yang harus disiapkan selanjutnya.