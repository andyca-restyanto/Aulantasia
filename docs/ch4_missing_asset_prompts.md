# Prompt aset Chapter 4 yang belum ada

Semua gambar Chapter 4 yang dipesan lewat `tools/openrouter_ch4.json` sudah ada: sprite overworld, battle sheet, 60 potret, dua acuan ras, dan dua acuan kuda. Status lengkapnya di [ch4_asset_manifest.md](ch4_asset_manifest.md).

Gambar yang masih dibutuhkan tetapi belum punya prompt (lihat bagian 10 `docs/ch4_design.md`):

- Tabung inti Mesin Penggali Soul (pendamping bos tahap 4).
- Sheet `_wolf` untuk transformasi Fenrik dan Ulva.

Untuk membuat ulang satu gambar, hapus berkasnya lalu jalankan:

```powershell
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --yes
python tools/build_ch4_asset_manifest.py
```
