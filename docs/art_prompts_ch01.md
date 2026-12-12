# Prompt Aset Gambar: Chapter 1

Prompt siap pakai untuk Leonardo AI atau Nano Banana. Prompt ditulis dalam bahasa Inggris karena hasilnya lebih konsisten.

## Cara pakai

**Potret (512x512)**
1. Jalankan *Base Master Prompt* dan pilih satu hasil terbaik sebagai `neutral`.
2. Pakai gambar itu sebagai referensi (Image-to-Image atau Character Reference) untuk empat ekspresi lain. Mulai dari kekuatan referensi sekitar 0.75-0.85.
3. Hapus latar abu-abu menjadi transparan, perkecil ke 512x512, lalu simpan sebagai PNG.

**Sprite sheet (512x1024, frame 128x128)**

Game membaca sheet dengan susunan tetap **4 kolom x 8 baris**:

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

**Prioritas bila ingin cepat:** pertarungan hanya memakai kolom 1, yaitu baris 4 untuk party dan baris 8 untuk musuh. Jadi musuh cukup punya pose diam di baris 8 dulu, asalkan ukuran sheet tetap 512x1024.

**Negative prompt** (bila tersedia):
```text
photorealistic, 3d render, modern gacha style, blurry, jpeg artifacts, extra fingers, extra limbs, deformed hands, watermark, signature, text, logo, cropped head, multiple characters
```
Untuk sprite sheet, hapus `multiple characters` dan tambahkan `anti-aliased edges, gradient background, drop shadow, inconsistent scale`.

---

# Karakter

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

### Sprite sheet
Simpan ke `assets/sprites/hero_01_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: young man with messy dark brown hair, blue headband, cobalt blue tunic, brown leather vest, ivory scarf, dark trousers, brown boots, two short swords (twin blades) held low, one in each hand. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

### Sprite sheet
Simpan ke `assets/sprites/char_02_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: girl with a long honey-blonde side braid, silver wing hairpin, teal and white knee-length travel robe, white leggings, brown ankle boots, holding a tall simple oak staff upright close to her body. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

**`surprised`** → `assets/portraits/char_03_surprised.png` (cadangan, belum dipakai dialog Chapter 1)
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: visible eye widened, brows lifted slightly, lips parted. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_03_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, outfit, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: faint crooked smirk, relaxed eyes. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

### Sprite sheet
Simpan ke `assets/sprites/char_03_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: lean young man with blue-black tied hair, dark olive-brown hooded cloak with the hood down, gray scarf, dark leather chest guard, dark trousers, soft boots, quiver on his back, short bow held in his left hand close to his body. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

### Sprite sheet
Simpan ke `assets/sprites/char_04_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: broad-shouldered soldier with ash-blond cropped hair, steel gray breastplate with a scratched-off emblem, torn faded purple shoulder cloth, gray trousers, steel greaves, iron halberd held upright close to his body. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

### Sprite sheet
Simpan ke `assets/sprites/char_05_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman with a soft pink wavy bob, cream healer dress to the calves, white apron, rose-pink shawl, brown boots, medicine pouch at her hip, slim throwing knives held between the fingers of her right hand. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

### Sprite sheet
Simpan ke `assets/sprites/char_06_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: woman ship captain with long wavy silver-white hair, dark tricorne hat with a gray feather, deep sea-teal long captain coat with brass buttons, white shirt, dark trousers, tall black boots, cutlass held low in her right hand. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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

### Sprite sheet
Simpan ke `assets/sprites/char_07_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: burly man with swept-back copper red hair and a thick short beard, forge goggles on his forehead, brick-orange shirt with rolled sleeves, heavy brown leather apron, dark trousers, iron-toed boots, large war hammer resting on his shoulder. Strict sprite sheet grid: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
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
