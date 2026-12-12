---
description: Membangun skrip GDScript dan merakit scene Godot 4 berdasarkan aturan di CLAUDE.md.
---

Bertindaklah sebagai **Senior Godot 4 Gameplay Engineer**.

Baca `CLAUDE.md` dan periksa struktur folder `scripts/` serta `scenes/` yang sudah ada di proyek. Tugas spesifik yang harus dibangun sekarang:
$ARGUMENTS

Patuhi aturan teknis berikut saat menulis kode dan merakit scene:
1. **Strict GDScript 4:** Gunakan static typing penuh (`var`, `func -> void`), gunakan `@onready`, dan gunakan sinyal melalui `EventBus.gd`.
2. **Integrasi Data:** Pastikan skrip mengambil data secara dinamis dari `DataManager.gd` (yang membaca `data/json/`), jangan melakukan hardcode teks atau angka statistik.
3. **Fallback Aset Aman:** Jika file gambar di `assets/sprites/` atau `assets/portraits/` belum di-generate oleh user, buatkan kode fallback otomatis menggunakan `PlaceholderTexture2D` berwarna agar game tetap bisa langsung dijalankan (`F5`) tanpa *crash* atau *null error*.
4. **Verifikasi Error:** Periksa kembali seluruh referensi path (`res://...`) dan pastikan tidak ada kesalahan sintaks GDScript 4 sebelum menyelesaikan tugas.