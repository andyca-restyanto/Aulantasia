# Membuat gambar dengan Google Nano Banana

`tools/nano_banana.py` membuat dan menyunting gambar aset lewat Gemini Interactions API dengan model `gemini-nano-banana-3`. Skrip ini hanya menulis berkas gambar; scene dan logika game tidak disentuh. Kunci OpenRouter bisa dipakai lewat [openrouter.md](openrouter.md). Belum punya API key? Pakai prompt siap salin di [ch3_manual_asset_prompts.md](ch3_manual_asset_prompts.md).

## 1. Persiapan (sekali saja)

1. Pasang paket Python:

   ```powershell
   pip install -U google-genai pillow
   ```

2. Buat kunci di [Google AI Studio](https://aistudio.google.com/apikey). Model ini tidak punya kuota gratis, jadi penagihan akunnya harus aktif.
3. Isi `GEMINI_API_KEY`. Jangan menulis kuncinya di berkas proyek.

   ```powershell
   $env:GEMINI_API_KEY = "kunci-anda"                                             # jendela ini saja
   [Environment]::SetEnvironmentVariable("GEMINI_API_KEY", "kunci-anda", "User")  # permanen; buka terminal baru
   ```

Jalankan semua perintah di bawah dari folder proyek.

## 2. Satu gambar: `generate`

```powershell
# Dari teks, latar transparan
python tools/nano_banana.py generate "pixel art wooden treasure chest, closed" -o assets/textures/prop_chest.png --background transparent

# Menyunting gambar lokal
python tools/nano_banana.py generate "Same horse, but with a black coat" -r assets/references/horse_reference.jpeg -o assets/references/horse_black.png --aspect 4:3 --size 2K
```

| Opsi | Isi |
|---|---|
| `-o` | Berkas hasil: `.png`, `.jpeg`, atau `.jpg`. Jenisnya mengikuti akhiran ini |
| `-r` | Gambar referensi lokal. Boleh diulang sampai 14 gambar, total 14 MB |
| `--aspect` | `1:1`, `4:3`, `16:9`, dan lainnya. Bawaannya mengikuti referensi, atau 1:1 |
| `--size` | `1K` (bawaan), `2K`, `4K`, `8K` |
| `--background` | `auto` (bawaan), `transparent` (wajib `.png`), `opaque` |
| `--thinking` | `minimal`, `medium` (bawaan), `high` untuk susunan yang rumit |
| `--prompt-file` | Membaca prompt dari berkas teks |
| `--force` | Menimpa hasil yang sudah ada |
| `--dry-run` | Memeriksa setelan tanpa mengirim apa pun |

## 3. 13 karakter Chapter 3: `batch`

```powershell
python tools/nano_banana.py batch --dry-run                          # daftar gambar dan perkiraan biaya
python tools/nano_banana.py batch --only char_ch3_sera               # coba satu karakter dulu
python tools/nano_banana.py batch                                    # sisanya
python tools/nano_banana.py batch --only char_ch3_sera --sheet overworld_left --force   # ulangi satu gambar
```

Konfigurasinya `tools/nano_banana_ch3.json`: prompt tiap sheet (`sheets`), gaya bersama (`texts`), dan ciri tiap karakter (`characters`). Hasilnya gambar mentah di `assets/sprites/ch3/`:

| Berkas | Isi |
|---|---|
| `{id}_overworld_sheet.jpeg` | Arah depan: diam, jalan, lari (4 x 3 sel) |
| `{id}_overworld_{frontleft,left,backleft,back}.jpeg` | Empat arah lain, meniru arah depannya |
| `{id}_battle_sheet.jpeg` | Pose bertarung, hanya untuk karakter yang punya `weapon` |

- Arah depan selalu dibuat lebih dulu karena menjadi referensi sheet lainnya. Periksa hasilnya sebelum membuat arah lain: `--sheet overworld_sheet`.
- Gambar yang sudah ada di `ch3/` atau `assets/sprites/` dilewati, jadi perintah yang sama aman diulang setelah ada yang gagal. Thalion, Bramwell, dan Elara sudah lengkap, dan Talia hanya kurang battle sheet. `--force` menggambar ulang mereka.
- Perkiraan biaya memakai `price_per_image_usd` ($0,0336 per gambar 1K, Desember 2026) dan belum termasuk biaya teks dan referensi. Cek [harga terbaru](https://ai.google.dev/gemini-api/docs/pricing).
- Skrip bertanya dulu sebelum mulai; `--yes` melewatinya. `--jobs` mengatur jumlah permintaan bersamaan.

## 4. Memasang hasilnya ke game

```powershell
python tools/build_sprite_sheets.py
```

Skrip itu membuang latar hijau, meratakan telapak kaki, lalu menulis `{id}_overworld_sheet.png` dan `{id}_battle_sheet.png` ke `assets/sprites/`, yaitu path yang sudah tertulis di `characters.json`. Sheet peta baru dibuat bila kelima arahnya ada. Setelah itu buka Godot supaya gambarnya diimpor.

Gambar mentah sengaja berupa `.jpeg` berlatar #00FF00, bukan PNG transparan: alur di atas membutuhkannya, dan `.jpeg` tidak ikut diekspor.

## 5. Bila gagal

| Pesan | Penyebab |
|---|---|
| `GEMINI_API_KEY belum diisi` | Variabelnya belum ada di terminal ini |
| `Permintaan gagal (400)` | Setelan atau kunci ditolak; baca pesannya |
| `Permintaan gagal (429)` | Kuota atau batas kecepatan; tunggu, atau pakai `--jobs 1` |
| `Model tidak mengembalikan gambar` | Prompt ditolak model; ubah kalimatnya |
| `Gambar referensi tidak ditemukan` | Path salah, atau arah depan karakter itu belum dibuat |

Prompt dan gambar referensi dikirim ke Google. Skrip memakai `store: false` supaya tidak disimpan sebagai riwayat interaksi. Semua hasil membawa watermark SynthID yang tidak terlihat.
