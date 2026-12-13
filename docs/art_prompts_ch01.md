# Prompt Aset Gambar: Chapter 1

Prompt siap pakai untuk Leonardo AI atau Nano Banana. Prompt ditulis dalam bahasa Inggris karena hasilnya lebih konsisten.

## Cara pakai

**Potret (512x512)**
1. Jalankan *Base Master Prompt* dan pilih satu hasil terbaik sebagai `neutral`.
2. Pakai gambar itu sebagai referensi (Image-to-Image atau Character Reference) untuk empat ekspresi lain. Mulai dari kekuatan referensi sekitar 0.75-0.85.
3. Hapus latar abu-abu menjadi transparan, perkecil ke 512x512, lalu simpan sebagai PNG.

**Sprite sheet musuh dan warga (512x1024, frame 128x128)**

Sheet lama semua karakter juga memakai format ini. Game membacanya dengan susunan tetap **4 kolom x 8 baris**:

| Baris | Arah hadap di layar | | Kolom | Pose |
|---|---|---|---|---|
| 1 | Bawah (depan) | | 1 | Diam |
| 2 | Kiri bawah | | 2 | Kaki kiri maju |
| 3 | Kiri | | 3 | Pose lewat (mirip diam) |
| 4 | Kiri atas | | 4 | Kaki kanan maju |
| 5 | Atas (belakang) | | | |
| 6 | Kanan atas | | | |
| 7 | Kanan | | | |
| 8 | Kanan bawah | | | |

1. AI jarang menghasilkan grid 32 frame yang rapi sekaligus. Kalau meleset, buat satu baris per arah memakai potret atau baris pertama sebagai referensi, lalu susun manual.
2. Hapus warna hijau `#00FF00` menjadi transparan **sebelum** diperkecil, supaya tepinya tidak kehijauan.
3. Perkecil dengan metode *Nearest Neighbor* hingga tepat 512x1024. Ukuran lain memunculkan peringatan di game.
4. Telapak kaki harus menyentuh tepi bawah frame, kalau tidak karakter tampak melayang.

**Prioritas bila ingin cepat:** pertarungan hanya memakai baris 8 untuk musuh. Jadi musuh cukup punya baris itu dulu, asalkan ukuran sheet tetap 512x1024.

**Sprite sheet karakter playable (frame 128x128)**

Raiden, Yumi, Soren, Kael, Mira, Vesper, dan Darian memakai dua sheet terpisah. Setiap gambar dari AI berisi **4 kolom x 3 baris**.

> **Cara memasang.** Simpan gambar asli dari AI (latar hijau, 4 kolom x 3 baris) sebagai `.jpeg` di `assets/sprites/`, lalu jalankan `python tools/build_sprite_sheets.py`. Skrip itu membuat PNG transparan yang dibaca game.
>
> - Battle: `{id}_battle_sheet.jpeg`. Urutan frame-nya diatur di `battle_sprite` pada `characters.json`.
> - Overworld arah depan: `{id}_overworld_sheet.jpeg`. Arah lain: `{id}_overworld_{arah}.jpeg` dengan `frontleft`, `left`, `backleft`, `back`. Arah kanan dicerminkan oleh game, jadi tidak perlu digambar.
> - Warga memakai cara yang sama dengan ID-nya, misalnya `npc_farmer_overworld_sheet.jpeg` dan `npc_farmer_overworld_left.jpeg`.
> - PNG overworld baru dibuat setelah semua arah ada. Sampai saat itu peta memakai `{id}_sheet.png`, jadi jangan hapus file lama.

| Baris | Overworld (tanpa senjata) | Battle (bersenjata) |
|---|---|---|
| 1 | Idle: bernapas | Kuda-kuda siap tempur |
| 2 | Walk | Serangan 1-4: ancang-ancang |
| 3 | Run: badan condong, langkah lebar, lengan mengayun | Serangan 5-8: ayunan, kena, gerak lanjutan, kembali siap |

- **Overworld** butuh 5 arah, satu gambar per arah: depan, kiri depan, kiri, kiri belakang, belakang. Skrip menyusunnya menjadi satu file 512x1920.
- **Battle** butuh satu arah saja, yaitu kiri atas, karena party selalu menghadap ke sana. Perkecil langsung ke 512x384.
- Kilatan tebasan, anak panah, dan pisau yang terbang sudah dibuat game, jadi tidak digambar di sheet.
- Minta rasio gambar 4:3. Aturan latar hijau, *Nearest Neighbor*, dan telapak kaki di atas berlaku juga di sini.
- Periksa baris Run sebelum dipakai: tangan yang maju harus berlawanan dengan kaki yang maju. Kalau dua kolom tampak sama, minta ulang baris itu saja.

**Negative prompt** (bila tersedia):
```text
photorealistic, 3d render, modern gacha style, blurry, jpeg artifacts, extra fingers, extra limbs, deformed hands, watermark, signature, text, logo, cropped head, multiple characters
```
Untuk sprite sheet, hapus `multiple characters` dan tambahkan `anti-aliased edges, gradient background, drop shadow, inconsistent scale`. Untuk overworld, tambahkan juga `weapon, sword, staff, bow, quiver, spear, hammer, scabbard, holding objects, arms stiff while running`.

---

# Karakter

## Arah lain untuk overworld

Berlaku untuk semua karakter playable. Lampirkan dua gambar: hasil arah depan yang sudah dipilih (tubuh tanpa senjata) dan `{id}_sheet.png` lama (bentuk karakter dari arah itu).

**Kiri depan** (urutan 2)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Same character as the reference images: identical face, hair, outfit, colors, body proportions and pixel density. Completely unarmed: no weapon, no scabbard, no quiver, both hands empty, arms free at the sides of the body. All 12 cells face the same direction: three-quarter front view, facing toward the lower-left corner of the image. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Same figure height as the reference sheet, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

**Kiri** (urutan 3)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Same character as the reference images: identical face, hair, outfit, colors, body proportions and pixel density. Completely unarmed: no weapon, no scabbard, no quiver, both hands empty, arms free at the sides of the body. All 12 cells face the same direction: pure side profile, facing toward the left edge of the image. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Same figure height as the reference sheet, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

**Kiri belakang** (urutan 4)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Same character as the reference images: identical face, hair, outfit, colors, body proportions and pixel density. Completely unarmed: no weapon, no scabbard, no quiver, both hands empty, arms free at the sides of the body. All 12 cells face the same direction: three-quarter back view, facing away toward the upper-left corner of the image, face mostly hidden. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Same figure height as the reference sheet, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

**Belakang** (urutan 5)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Same character as the reference images: identical face, hair, outfit, colors, body proportions and pixel density. Completely unarmed: no weapon, no scabbard, no quiver, both hands empty, arms free at the sides of the body. All 12 cells face the same direction: back view, facing straight away from the viewer, face not visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Same figure height as the reference sheet, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Raiden (`hero_01`)

Gema Langit #1, 18 tahun, protagonis

- Rambut: cokelat tua, pendek berlapis dan acak-acakan, poni jatuh ke kiri
- Mata: biru langit
- Pakaian: tunik biru kobalt berkerah tinggi, rompi kulit cokelat, syal putih gading
- Aksesori khas: ikat kepala biru tipis dan sarung tangan kulit tanpa jari
- Catatan cerita: **tanpa lambang Rune**, karena baru didapat di Gua Pesisir

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/hero_01_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. 18-year-old young man, messy layered short dark brown hair with bangs falling to the left, sky blue eyes, thin blue headband, high-collared cobalt blue tunic, brown leather vest, ivory scarf, fingerless leather gloves, bare unmarked hands, earnest determined look. Expression: calm, resolute gaze, lips closed. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/hero_01_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: brows drawn down hard, teeth clenched, eyes burning with resolve. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/hero_01_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: eyes lowered, brows raised inward, lips pressed together with guilt. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/hero_01_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes wide open, pupils small, mouth slightly open. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/hero_01_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: warm open smile, softened eyes. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/hero_01_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya.

File akhir: `assets/sprites/hero_01_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: 18-year-old young man with messy layered dark brown hair, thin blue headband, cobalt blue tunic, brown leather vest, ivory scarf, fingerless leather gloves, dark trousers, brown boots, no glowing mark or emblem on his hands. Completely unarmed: no swords, no scabbards; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 83 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. His scarf ends and headband tails stream behind him while running. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/hero_01_sheet.png` sebagai referensi.

File akhir: `assets/sprites/hero_01_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: 18-year-old young man with messy layered dark brown hair, thin blue headband, cobalt blue tunic, brown leather vest, ivory scarf, fingerless leather gloves, dark trousers, brown boots, no glowing mark or emblem on his hands. Weapon: two matching short steel swords, one in each hand; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 76 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: feet wide, knees bent, left blade held forward as guard, right blade drawn back low at the hip; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 step in with the left blade still guarding, 2 torso twisting back to the right, 3 both blades pulled back behind the right shoulder, 4 deep coiled pose on the back leg, the moment before release. Row 3, attack strike and recovery: 1 explosive lunge with the right blade slashing diagonally across, 2 right blade at full extension and the left blade starting its own slash, 3 left blade at full extension, both arms crossed over in the follow-through, 4 pulling both blades back into the guard. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Yumi (`char_02`)

Gema Langit #2, 17 tahun, penyihir angin

- Rambut: pirang madu, panjang sepunggung, kepang samping di bahu kanan
- Mata: hijau toska
- Pakaian: jubah pendek warna toska dan putih, kerah bersulam motif angin
- Aksesori khas: jepit rambut berbentuk sayap perak di sisi kiri

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_02_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. 17-year-old girl, long honey-blonde hair in a side braid over her right shoulder, turquoise eyes, silver wing-shaped hairpin on the left side, modest teal and white short travel robe with wind-pattern embroidery on the collar, gentle but stubborn look. Expression: attentive gentle gaze, small closed mouth. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_02_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: puffed cheeks, sharp scolding eyes, brows knitted, mouth open mid-reprimand. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_02_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: glistening eyes looking down, trembling lips. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_02_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes wide, one hand near her mouth, brows raised high. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_02_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: bright cheerful smile, eyes half closed, light blush. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_02_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya. Saat menghadap kanan gambarnya dicerminkan, jadi jepit rambut dan kepangnya tampak pindah sisi.

File akhir: `assets/sprites/char_02_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: 17-year-old girl with a long honey-blonde side braid over her right shoulder, silver wing-shaped hairpin on the left side of her head, teal and white knee-length travel robe, white leggings, brown ankle boots. Completely unarmed: no staff; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 80 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. She runs lightly with quick steps, arms still pumping; her braid and robe hem trail behind. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_02_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_02_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: 17-year-old girl with a long honey-blonde side braid over her right shoulder, silver wing-shaped hairpin on the left side of her head, teal and white knee-length travel robe, white leggings, brown ankle boots. Weapon: a tall simple oak staff as long as her body; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 73 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: staff held diagonally across the body with both hands, knees softly bent, weight on the back foot; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 both hands sliding down to grip the lower half of the staff, 2 staff tip swinging back past the right shoulder, 3 staff drawn fully back, hips turned away, 4 front foot lifting, whole body wound up. Row 3, attack strike and recovery: 1 front foot stamping down as the staff sweeps forward in a wide arc, 2 staff at full extension toward the target with both arms straight, 3 follow-through with the staff past her left side and the robe swirling, 4 spinning the staff back into the guard. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Soren (`char_03`)

Gema Langit #3, 20 tahun, pengintai perbatasan

- Rambut: hitam kebiruan, sebahu, diikat rendah, poni menutupi mata kanan
- Mata: abu-abu keperakan
- Pakaian: mantel bertudung cokelat zaitun tua, pelindung dada kulit gelap
- Aksesori khas: syal abu-abu usang dan bekas luka tipis di pipi kiri

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_03_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. 20-year-old young man, blue-black shoulder-length hair tied low with bangs covering his right eye, silver-gray eyes, dark olive-brown hooded cloak with the hood down, dark leather chest guard, worn gray scarf, thin scar on his left cheek, guarded aloof look. Expression: cool half-lidded stare, unreadable mouth. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_03_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: narrowed cold eyes, jaw set tight, faint snarl. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_03_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: gaze turned aside, shadow over his eyes, mouth slack. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_03_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: visible eye widened, brows lifted slightly, lips parted. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_03_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: faint crooked smirk, relaxed eyes. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_03_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya. Saat menghadap kanan gambarnya dicerminkan, jadi poni yang menutupi mata kanannya tampak pindah sisi.

File akhir: `assets/sprites/char_03_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: lean 20-year-old young man with blue-black hair tied low and bangs covering his right eye, dark olive-brown hooded cloak with the hood down, worn gray scarf, dark leather chest guard, dark trousers, soft boots. Completely unarmed: no bow, no quiver, no arrows; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 82 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. He runs low and quiet like a scout; the cloak lifts behind him without hiding the arms. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_03_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_03_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: lean 20-year-old young man with blue-black hair tied low and bangs covering his right eye, dark olive-brown hooded cloak with the hood down, worn gray scarf, dark leather chest guard, dark trousers, soft boots. Weapon: a short recurve bow in his left hand, a leather quiver of arrows on his back; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 75 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: side-on archer stance, bow held low in front, right hand resting near the string, knees bent; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 right hand reaching over the shoulder for an arrow, 2 arrow nocked on the string, 3 bow raised toward the target with the string half drawn, 4 string fully drawn to the cheek, back tense. Row 3, attack strike and recovery: 1 the release: string snapping forward, right hand flying back, no arrow on the bow, 2 bow arm kicking forward in recoil with the cloak blown back, 3 follow-through with the right arm extended behind, 4 lowering the bow back into the stance. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

**Versi lawan.** Soren menjadi lawan saat latihan tanding di prolog, jadi ia juga perlu menghadap kanan bawah.

File akhir: `assets/sprites/char_03_battle_enemy_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: lean 20-year-old young man with blue-black hair tied low and bangs covering his right eye, dark olive-brown hooded cloak with the hood down, worn gray scarf, dark leather chest guard, dark trousers, soft boots. Weapon: a short recurve bow in his left hand, a leather quiver of arrows on his back; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter front view, facing and attacking toward the lower-right of the image, face and chest visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 75 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: side-on archer stance, bow held low in front, right hand resting near the string, knees bent; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 right hand reaching over the shoulder for an arrow, 2 arrow nocked on the string, 3 bow raised toward the target with the string half drawn, 4 string fully drawn to the cheek, back tense. Row 3, attack strike and recovery: 1 the release: string snapping forward, right hand flying back, no arrow on the bow, 2 bow arm kicking forward in recoil with the cloak blown back, 3 follow-through with the right arm extended behind, 4 lowering the bow back into the stance. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Kael (`char_04`)

Gema Bumi #1, pembelot Zepharion

- Rambut: pirang abu-abu, potongan cepak militer
- Mata: cokelat kemerahan
- Pakaian: zirah dada baja Zepharion yang lambangnya sudah digores hilang, kain ungu kusam sobek di bahu
- Aksesori khas: janggut tipis dan perban di leher

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_04_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. Man in his late twenties, ash-blond cropped military haircut, light stubble, reddish-brown eyes, steel gray breastplate with the emblem scratched off, torn faded purple cloth on one shoulder, bandage around his neck, weary honorable look. Expression: steady disciplined gaze, firm mouth. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_04_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: shouting, brows slammed down, neck muscles tense. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_04_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: eyes lowered in remorse, brows knitted upward, jaw tight. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_04_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes opened wide in disbelief, mouth half open. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_04_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: restrained honest smile, tension gone from his brow. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_04_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya. Saat menghadap kanan gambarnya dicerminkan, jadi kain di satu bahunya tampak pindah sisi.

File akhir: `assets/sprites/char_04_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: broad-shouldered soldier in his late twenties with ash-blond cropped hair and light stubble, bandage around his neck, steel gray breastplate with a scratched-off emblem, torn faded purple cloth on one shoulder, gray trousers, steel greaves. Completely unarmed: no halberd; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 85 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. He runs heavily in armor with powerful ground-pushing strides; the shoulder cloth flaps behind him. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_04_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_04_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: broad-shouldered soldier in his late twenties with ash-blond cropped hair and light stubble, bandage around his neck, steel gray breastplate with a scratched-off emblem, torn faded purple cloth on one shoulder, gray trousers, steel greaves. Weapon: an iron halberd slightly longer than his body, with a single axe blade and a top spike; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 78 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: disciplined wide stance, halberd gripped in both hands and leveled at waist height, spike pointing at the target; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 pulling the halberd back along his side, 2 rotating the axe blade outward behind the hip, 3 torso fully twisted with the halberd low behind him, 4 front foot lifting and shoulders loaded. Row 3, attack strike and recovery: 1 heavy step forward with the halberd sweeping around at chest height, 2 axe blade at full extension toward the target with both arms straight, 3 follow-through with the halberd past the opposite side, 4 hauling the weapon back to waist-height guard. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Mira (`char_05`)

Gema Bumi #2, penyembuh Oakhaven

- Rambut: merah muda lembut, bob sebahu bergelombang
- Mata: ungu muda
- Pakaian: gaun tabib krem, celemek putih, selendang merah muda
- Aksesori khas: anting tetes embun biru dan tas obat kecil dengan daun perak

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_05_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. Woman in her early twenties, soft pink wavy shoulder-length bob hair, light violet eyes, cream healer dress with a white apron, rose-pink shawl, blue dewdrop earrings, small medicine pouch with a silver leaf on the strap, kind tired look. Expression: kind attentive gaze, soft closed mouth. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_05_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: stern protective glare, brows lowered, lips tight. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_05_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: worried teary eyes, brows raised inward, weak smile fading. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_05_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes wide with hope, hands clasped near her chest. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_05_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: radiant relieved smile, eyes curved, light blush. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_05_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya.

File akhir: `assets/sprites/char_05_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman in her early twenties with a soft pink wavy shoulder-length bob, blue dewdrop earrings, cream healer dress to the calves, white apron, rose-pink shawl, small medicine pouch with a silver leaf at her hip, brown boots. Completely unarmed: no knives, only the medicine pouch at her hip; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 80 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. She runs with urgent energy; the skirt swings but the stride stays wide enough to show both boots. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_05_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_05_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman in her early twenties with a soft pink wavy shoulder-length bob, blue dewdrop earrings, cream healer dress to the calves, white apron, rose-pink shawl, small medicine pouch with a silver leaf at her hip, brown boots. Weapon: three slim silver throwing knives held between the fingers of her right hand; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 73 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: light side-on stance, left hand open in front for aim, right hand with the knives held back beside her shoulder; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 left hand pointing toward the target, 2 right arm drawing back, 3 right hand far behind her head with the knives visible, 4 weight fully on the back foot with the front foot lifted. Row 3, attack strike and recovery: 1 stepping in as the right arm whips forward overhand, 2 the release: right arm fully extended toward the target, hand open and empty, 3 follow-through with the right arm crossing her body and the shawl flaring, 4 returning to the stance with three fresh knives drawn from the pouch. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Vesper (`char_06`)

Gema Langit #4, nahkoda kabut

- Rambut: putih keperakan, panjang bergelombang, satu kepang kecil berhias manik
- Mata: kuning amber
- Pakaian: mantel nahkoda biru laut tua berkancing kuningan, kemeja putih terbuka di kerah
- Aksesori khas: topi tricorne gelap berbulu abu-abu dan anting cincin emas

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_06_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. Woman in her late twenties, long wavy silver-white hair with one small beaded braid, amber eyes, dark tricorne hat with a gray feather, deep sea-teal captain coat with brass buttons, white shirt with an open collar, gold hoop earring, sly confident look. Expression: amused appraising look, one brow raised. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_06_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: eyes sharp and cold, smile gone, teeth showing. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_06_sad.png` (cadangan, belum dipakai dialog Chapter 1)
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: distant gaze toward the horizon, hat brim shading her eyes. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_06_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: brows shot up, eyes wide, caught off guard mid-smirk. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_06_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: wide roguish grin, one eye winking. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_06_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya.

File akhir: `assets/sprites/char_06_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman ship captain in her late twenties with long wavy silver-white hair and one small beaded braid, dark tricorne hat with a gray feather, deep sea-teal long captain coat with brass buttons, white shirt, dark trousers, tall black boots. Completely unarmed: no cutlass, no scabbard; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 84 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. She runs with long confident strides; the coat tails and hair stream behind her and the hat stays on. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_06_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_06_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman ship captain in her late twenties with long wavy silver-white hair and one small beaded braid, dark tricorne hat with a gray feather, deep sea-teal long captain coat with brass buttons, white shirt, dark trousers, tall black boots. Weapon: a curved steel cutlass with a brass guard in her right hand; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 77 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: side-on fencing stance, cutlass pointed at the target, left hand tucked behind her back; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 drawing the cutlass back toward her shoulder, 2 blade curling over the shoulder, 3 cutlass fully cocked behind her head with the coat twisting, 4 low crouch on the back leg before the lunge. Row 3, attack strike and recovery: 1 long fencing lunge with the cutlass slashing down diagonally, 2 blade at full extension toward the target with the front knee deeply bent, 3 follow-through with the cutlass low across her body and the coat flaring, 4 springing back into the fencing stance. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

## Darian (`char_07`)

Gema Bumi #3, pandai besi Brindle

- Rambut: merah tembaga, disisir ke belakang, janggut lebat pendek
- Mata: cokelat tua
- Pakaian: celemek kulit tebal di atas kemeja oranye bata dengan lengan tergulung
- Aksesori khas: kacamata tempa di dahi dan bekas luka bakar di lengan

### Potret: Base Master Prompt (`neutral`)
Simpan ke `assets/portraits/char_07_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. Burly man in his late thirties, swept-back copper red hair, short thick beard, dark brown eyes, forge goggles pushed up on his forehead, brick-orange shirt with rolled sleeves, heavy leather blacksmith apron, soot on one cheek, gruff look. Expression: gruff level stare, closed mouth under the beard. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

### Potret: variasi ekspresi
Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_07_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: roaring, brows crushed together, veins at the temple. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_07_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: heavy eyelids, gaze on his own hands, shoulders sunk. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_07_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes round, brows lifted under the goggles, mouth open. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_07_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: booming laugh, teeth showing, eyes squeezed with joy. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Overworld sprite sheet (tanpa senjata)
Lampirkan `assets/sprites/char_07_sheet.png` sebagai referensi wajah dan pakaian. Simpan hasilnya sebagai baris arah depan, lalu lanjutkan dengan [prompt arah lain](#arah-lain-untuk-overworld).
Buat 4 arah lainnya.

File akhir: `assets/sprites/char_07_overworld_sheet.png` (512x1920)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: burly man in his late thirties with swept-back copper red hair, short thick beard, forge goggles on his forehead, brick-orange shirt with rolled sleeves, burn scars on his forearms, heavy brown leather apron, dark trousers, iron-toed boots. Completely unarmed: no hammer, no tools; both hands empty, arms free at the sides of the body. All 12 cells face the same direction: front, facing straight toward the viewer. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Figure about 85 percent of the cell height, centered horizontally, supporting foot on the bottom edge of the cell. Row 1, idle breathing loop: 1 relaxed neutral stance, 2 inhale with chest and shoulders slightly raised, 3 neutral stance, 4 exhale with shoulders slightly lowered; both arms hang loosely at the sides in all four cells. Row 2, walk cycle, upright torso, medium steps, relaxed arm swing opposite to the legs: 1 left foot forward and right arm forward, 2 passing pose with the right foot lifted beside the left leg, 3 right foot forward and left arm forward, 4 passing pose with the left foot lifted beside the right leg. Row 3, run cycle, clearly different from the walk: torso leaning forward about 15 degrees, wide strides, elbows bent about 90 degrees, arms pumping actively and always opposite to the legs: 1 left leg reaching far forward, right leg stretched far behind on its toes, right fist swung up in front of the chest, left elbow driven back; 2 body over the planted left foot, right knee driving up and forward, arms crossing past the ribs; 3 exact opposite of cell 1: right leg reaching far forward, left leg stretched far behind, left fist in front, right elbow driven back; 4 exact opposite of cell 2: body over the planted right foot, left knee driving up. He runs like a heavy man: big stomping strides, broad shoulders rolling, thick arms pumping hard. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

### Battle sprite sheet (bersenjata)
Lampirkan `assets/sprites/char_07_sheet.png` sebagai referensi.

File akhir: `assets/sprites/char_07_battle_sheet.png` (512x384)
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: burly man in his late thirties with swept-back copper red hair, short thick beard, forge goggles on his forehead, brick-orange shirt with rolled sleeves, burn scars on his forearms, heavy brown leather apron, dark trousers, iron-toed boots. Weapon: a large two-handed war hammer with a square iron head; the same weapon with the same size and shape in all 12 cells. All 12 cells face the same direction: three-quarter back view, facing and attacking toward the upper-left of the image, back and one side of the face visible. Strict sprite sheet grid: 4 columns x 3 rows, 12 equal square cells, 4:3 image, one full body per cell, the same character, scale and proportions in every cell, nothing crossing cell borders. Crouched fighting figure about 78 percent of the cell height, with empty room above and beside it so the whole weapon stays inside the cell; at least one foot on the bottom edge of the cell. Row 1, ready battle stance loop: wide heavy stance, hammer held in both hands across the waist, head of the hammer low at his right side; 1 stance, 2 weight sinking with knees bending slightly deeper, 3 stance, 4 weight rising slightly. Row 2, attack wind-up: 1 dragging the hammer head back, 2 hoisting the hammer up beside the right shoulder, 3 hammer raised behind his head with the back arched, 4 front foot lifting with the hammer at its highest point, still inside the cell. Row 3, attack strike and recovery: 1 stomping forward with the hammer crashing down in front of him, 2 impact: hammer head on the ground toward the target, knees deeply bent, arms straight, 3 body sagging over the handle in the follow-through, 4 heaving the hammer back to waist height. Rows 2 and 3 read as one continuous eight-frame attack with the whole body behind it. No drop shadow, no motion trails, no text, no grid lines, no pure chroma green on the character.
```

---

# Musuh

## Prajurit Zepharion

`enemy_imperial_soldier`, tombak infanteri (M)

Seragam ungu tua, zirah dada baja polos, helm tertutup tanpa wajah terlihat. Dibuat anonim karena tampil berulang dalam satu pertarungan.

Simpan ke `assets/sprites/enemy_imperial_soldier_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: generic infantry soldier of the Zepharion army, closed steel helmet hiding the face, dark purple tabard over a plain steel breastplate, gray trousers, steel greaves, infantry spear held upright close to the body, disciplined stance. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Kapten Garrison Zepharion

`enemy_zepharion_captain`, pedang komando (M), boss Brindle

Zirah hitam bergaris merah tua, jubah merah tua, helm terbuka berjambul merah, wajah keras berkumis. Siluet lebih lebar dari prajurit.

Simpan ke `assets/sprites/enemy_zepharion_captain_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: imposing garrison captain of the Zepharion army, open-faced black helmet with a crimson plume, stern mustached face, black plate armor with crimson trim, long crimson cape, gold rank chain, ornate command longsword held point-down in front, wider silhouette than a common soldier. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Inkuisitor Malakor

`enemy_inquisitor_malakor`, **belum ada di `enemies.json`**

Tinggi kurus, jubah upacara hitam dan ungu kehitaman, topeng setengah wajah dari perak, rambut putih lurus, mata ungu menyala, tongkat berkepala segel retak.

Simpan ke `assets/sprites/enemy_inquisitor_malakor_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: tall gaunt inquisitor, straight long white hair, silver half mask covering the left side of the face, glowing violet eye, black and deep purple ceremonial robe with silver sigils, high stiff collar, long black staff topped with a cracked silver seal held close to the body, menacing still posture. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```
