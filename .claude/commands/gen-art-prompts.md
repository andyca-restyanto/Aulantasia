---
description: Membuat master prompt gambar sprite sheet dan potret dialog anime klasik berdasarkan data JSON.
---

Bertindaklah sebagai **Lead 2D Art Director** untuk JRPG HD-2D bergaya Suikoden II Remaster (estetika anime cel-shaded klasik tahun 90-an dengan pencahayaan modern).

Baca file `data/json/characters.json` dan `data/json/dialogue.json` untuk melihat daftar karakter dan emosi yang dibutuhkan oleh cerita. Target fokus saat ini:
$ARGUMENTS

Buatkan daftar **Prompt Siap Pakai** yang konsisten untuk setiap karakter yang diminta dengan format berikut:

1. **Prompt Potret Dialog (512x512 px - Leonardo AI / Nano Banana):**
   - Tulis deskripsi fisik kunci (warna rambut, gaya rambut, pakaian, aksesori khas, warna mata) agar konsisten di semua ekspresi.
   - Buatkan 1 *Base Master Prompt* untuk ekspresi `neutral` dengan gaya: *"1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail"*.
   - Sertakan instruksi variasi cepat (Image-to-Image / Reference) untuk menghasilkan ekspresi `angry`, `sad`, `surprised`, dan `happy`, lengkap dengan nama file penyimpanan wajib (contoh: `assets/portraits/char_02_angry.png`).

2. **Prompt Pixel-Art Sprite Sheet (128x128 px per frame):**
   - Buatkan prompt khusus untuk menghasilkan karakter tampak penuh (*full body*) bergaya HD-2D sprite: *"16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective"*.
   - Cantumkan nama file tujuan sesuai `sprite_sheet` di JSON (contoh: `assets/sprites/char_02_sheet.png`).