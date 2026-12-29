# Membuat gambar lewat OpenRouter

`tools/openrouter_nanobanana3.py` membuat gambar aset dengan Nano Banana 3 (`google/gemini-nano-banana-3`) lewat OpenRouter. Skrip ini hanya menulis berkas gambar; scene dan logika game tidak disentuh. Jalankan semua perintah dari folder proyek.

## 1. Persiapan (sekali saja)

1. `pip install -U requests pillow`
2. Buat berkas `.env` di folder proyek, berisi satu baris:

   ```text
   OPENROUTER_API_KEY=sk-or-v1-...
   ```

   Environment variable `OPENROUTER_API_KEY` didahulukan bila ada. `.env` sudah tercatat di `.gitignore`. Jangan menulis kuncinya di skrip atau berkas lain yang masuk git.
3. Periksa kunci dan nama model, tanpa biaya:

   ```powershell
   python tools/openrouter_nanobanana3.py --check
   ```

## 2. Satu gambar

```powershell
# Uji coba
python tools/openrouter_nanobanana3.py --prompt "16-bit HD-2D JRPG pixel art wooden treasure chest, closed, flat #00FF00 background" --output assets/references/ch3/test_chest.png --aspect-ratio 1:1

# Dengan gambar referensi lokal
python tools/openrouter_nanobanana3.py --prompt "Same horse and pixel art style, but with a black coat" --ref-image assets/references/horse_reference.jpeg --output assets/references/ch3/horse_black.jpeg --aspect-ratio 4:3
```

`--ref-image` boleh diulang. Gambar yang sudah ada tidak ditimpa tanpa `--force`.

## 3. Batch Chapter 3

```powershell
python tools/openrouter_nanobanana3.py --batch --dry-run                                  # daftar dan perkiraan biaya
python tools/openrouter_nanobanana3.py --batch --only char_ch3_stonehand                  # satu karakter dulu
python tools/openrouter_nanobanana3.py --batch --group character --sheet overworld_sheet  # arah depan semua karakter
python tools/openrouter_nanobanana3.py --batch                                            # semua yang belum ada
```

| `--group` | Isi | Disimpan di |
|---|---|---|
| `character` | 13 karakter, dari `tools/nano_banana_ch3.json` | `assets/sprites/ch3/` |
| `npc` | 16 NPC `npc_ch3_*`, dari `tools/openrouter_ch3.json` | `assets/sprites/ch3/` |
| `horse` | 4 acuan kuda, dari `tools/openrouter_ch3.json` | `assets/references/ch3/` |

- Gambar dibuat berurutan: semua arah depan dulu, lalu arah lain dan battle sheet yang menirunya, lalu kuda. Periksa arah depannya sebelum melanjutkan.
- Yang sudah ada dilewati, jadi perintah yang sama aman diulang setelah gagal atau saldo habis. `--skip-existing` menuliskan aturan bawaan ini; `--force` menimpanya.
- Ada jeda 2 detik antarpermintaan; ubah lewat `--delay`.
- Satu gambar 1K memakan sekitar $0,042 (Desember 2026), sedikit di atas perkiraan skrip karena token prompt juga ditagih. OpenRouter menolak permintaan gambar bila saldo akun di bawah $1,00. Biaya sebenarnya dicetak di akhir.
- Kuda hanya menjadi acuan bentuk untuk `tools/build_horse_sprites.py`; game tidak memuatnya.

Setelah kelima arah seorang tokoh lengkap, jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py` (arah yang belum ada dipinjam dari arah terdekat), lalu buka Godot. Pemeriksaan gambarnya ada di [ch3_manual_asset_prompts.md](ch3_manual_asset_prompts.md#11-memasang-ke-godot-4).

## 4. Batch Chapter 4

Konfigurasinya `tools/openrouter_ch4.json` (karakter di `tools/nano_banana_ch4.json`). Hasil mentah di `assets/sprites/ch4/`, acuan ras dan kuda di `assets/references/ch4/`, potret di `assets/portraits/ch4/`.

```powershell
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --dry-run
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --group race --only race_kobold race_lycanthrope
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --group character npc --sheet overworld_sheet
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json
```

| `--group` | Isi |
|---|---|
| `character` | 12 rekrutan `char_ch4_*`: lima arah overworld, battle sheet untuk petarung |
| `npc` | Warga dasar Kobold dan Lycanthrope (bahan pewarnaan ulang) |
| `race` | Acuan bentuk ras (`before`: dibuat paling awal dan dilampirkan ke sheet tokoh rasnya) dan dua musuh ras |
| `boss` | Battle sheet lima bos |
| `portrait` | Potret lima emosi: semua `neutral` dulu (meniru sheet arah depan), lalu emosi lain yang meniru `neutral` |
| `horse` | Dua acuan kuda Timur (paling akhir) |

- Urutannya: acuan ras, sheet arah depan, arah lain dan battle sheet, musuh ras dan bos, potret, kuda.
- Potret berlatar abu-abu terang `#DFE1E5`, bukan hijau, karena ditampilkan apa adanya (sama seperti Chapter 3). Simpan sebagai `.jpg`.
- Tanpa kunci, skrip berhenti dengan pesan galat lalu mencetak semua prompt beserta referensinya, supaya bisa dijalankan manual.
- NPC general tidak dibuat dengan AI: `python tools/recolor_ch4_npcs.py` mewarnai ulang sheet NPC yang ada per kota. Daftar dan status semuanya di `docs/ch4_asset_manifest.md` (`python tools/build_ch4_asset_manifest.py`).

Setelah gambar mentah lengkap: `python tools/build_sprite_sheets.py --only char_ch4_ boss_ch4_ mon_ch4_ npc_ch4_` (sheet lama tidak ditulis ulang), `python tools/recolor_ch4_npcs.py`, `python tools/build_placeholder_sprites.py`, `python tools/build_sprite_faces.py`, lalu buka Godot.

## 5. NPC Chapter 5

`tools/openrouter_ch5_npcs.py` membaca prompt langsung dari [chapter5_npcs_prompts.md](chapter5_npcs_prompts.md). Yang bertanda ★ dibuat lebih dulu, yang sudah ada dilewati, dan hasilnya di `assets/sprites/ch5/`.

```powershell
python tools/openrouter_ch5_npcs.py --dry-run
python tools/openrouter_ch5_npcs.py --star                                                # arah depan 39 NPC cerita
python tools/openrouter_ch5_npcs.py                                                       # arah depan semuanya
python tools/openrouter_ch5_npcs.py --star --directions frontleft left backleft back      # arah lain
```

## 6. Chapter 6

`tools/openrouter_ch6.py` membaca empat berkas: [NPC](chapter6_npcs_prompts.md), [rekrutan](chapter6_characters_prompts.md), [monster](chapter6_monsters_prompts.md), dan [bos](chapter6_bosses_prompts.md). Gambar acuan dibuat lebih dulu, yang sudah ada dilewati, dan skrip bertanya sebelum memakai saldo. Hasilnya di `assets/sprites/ch6/` dan `assets/portraits/ch6/`.

```powershell
python tools/openrouter_ch6.py --dry-run                                  # semua, tanpa biaya
python tools/openrouter_ch6.py --only char_ch6_samir                      # satu tokoh lengkap
python tools/openrouter_ch6.py --group npcs --star --kind map             # arah depan NPC cerita
python tools/openrouter_ch6.py --group monsters bosses                    # monster dan bos
```

`--kind` memilih jenis gambarnya: `map` (arah depan), `directions` (empat arah lain), `battle`, atau `portrait`. Setelah gambarnya jadi, ikuti bagian **Memasang ke game** di berkas promptnya; `tools/link_ch6_art.py` mengarahkan data game ke gambar baru.

## 7. Bila gagal

| Pesan | Penyebab |
|---|---|
| `menolak (401)` | Kunci salah atau sudah dihapus |
| `menolak (402)` | Saldo akun di bawah $1,00, atau batas kunci habis |
| `menolak (404)`, atau `Model ... tidak ada` | Nama model berubah. Skrip menampilkan nama yang mirip; pakai lewat `--model` |
| `menolak (429)` | Terlalu cepat. Skrip sudah mencoba ulang tiga kali; tunggu sebentar |
| `Model tidak mengembalikan gambar` | Prompt ditolak, atau modelnya bukan model gambar |

Prompt dan gambar referensi dikirim ke OpenRouter dan Google. Permintaan membawa nama game di `X-Title`, dan aplikasinya ditandai `hidden` supaya tidak tampil di daftar publik OpenRouter. Alamat di `HTTP-Referer` bisa diganti lewat `OPENROUTER_APP_URL`.
