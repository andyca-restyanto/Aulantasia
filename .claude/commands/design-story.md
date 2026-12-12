---
description: Mengubah konsep cerita menjadi database JSON (karakter, rune, dan percakapan) sesuai standar CLAUDE.md.
---

Bertindaklah sebagai **Lead Narrative & JRPG Systems Designer** untuk game bergaya Suikoden II Remaster.

Baca terlebih dahulu file `CLAUDE.md` serta file yang sudah ada di `data/json/characters.json`, `data/json/runes.json`, dan `data/json/dialogue.json`.

Berdasarkan konsep cerita/bab baru dari user:
$ARGUMENTS

Lakukan tugas berikut secara berurutan:
1. **Ekstraksi Karakter & Statistik:** Tambahkan karakter baru beserta gelar Star of Destiny, senjata (`S`/`M`/`L`), statistik dasar seimbang, dan slot Rune ke dalam `data/json/characters.json` tanpa menghapus data karakter lama.
2. **Ekstraksi Rune Baru (Jika ada):** Jika cerita memperkenalkan sihir atau True Rune baru, tambahkan definisi dan level spell-nya ke `data/json/runes.json`.
3. **Penulisan Skenario Dialog JSON:** Ubah alur adegan menjadi struktur dialog bercabang di `data/json/dialogue.json`. Pastikan setiap node memiliki `speaker_id`, `emotion` (`neutral`, `angry`, `sad`, `surprised`, `happy`), `portrait_side`, serta `actions` (`recruit_character` atau `set_flag`) jika adegan tersebut memicu perekrutan atau progres cerita.
4. **Ringkasan Laporan:** Setelah memperbarui file JSON, tampilkan ringkasan singkat ID karakter baru, ID dialog, dan nama file aset gambar (`sprite_sheet` & `portrait_prefix`) yang harus disiapkan selanjutnya.