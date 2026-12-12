# Prompt Aset yang Belum Ada: Garrick, Penjaga Toko, dan Penjaga Penginapan

Hanya berisi tokoh yang gambarnya belum ada di `assets/`. Setiap blok prompt sudah lengkap dan bisa langsung ditempel ke Leonardo AI atau Nano Banana.

| Tokoh | ID | Sprite sheet | Potret |
|---|---|---|---|
| Garrick | `char_08` | belum ada | 5 ekspresi belum ada |
| Nek Ratih | `npc_ishwara_innkeeper` | belum ada | tidak dipakai |
| Pak Danu | `npc_ishwara_tailor` | belum ada | tidak dipakai |
| Ilen | `npc_ishwara_rune_seller` | belum ada | tidak dipakai |
| Bu Marla | `npc_oakhaven_grocer` | belum ada | tidak dipakai |
| Odran | `npc_oakhaven_armorer` | belum ada | tidak dipakai |
| Sable | `npc_oakhaven_rune_seller` | belum ada | tidak dipakai |
| Warga Terluka | `npc_wounded_villager` | belum ada | tidak dipakai |
| Hilda | `npc_brindle_innkeeper` | belum ada | tidak dipakai |
| Pak Toma | `npc_brindle_grocer` | belum ada | tidak dipakai |
| Sella | `npc_brindle_rune_seller` | belum ada | tidak dipakai |

Warga hanya butuh sprite, karena entri mereka di `npcs.json` tidak punya `portrait_prefix`.

## Cara pakai

**Sprite sheet (512x1024, 32 frame 128x128)**
1. Lampirkan `assets/sprites/npc_sari_sheet.jpeg` sebagai referensi **gaya dan susunan grid saja** (untuk Garrick: `assets/sprites/char_04_sheet.jpeg`).
2. Pilih rasio 1:2. Satu gambar berisi satu tokoh: 4 pose x 8 arah.
3. Hapus latar `#00FF00`, baru perkecil ke **512x1024** dengan *Nearest Neighbor*, lalu simpan sebagai `.png`.
4. Telapak kaki harus menyentuh tepi bawah tiap frame.

Urutan kolom: diam, kaki kiri maju, pose lewat, kaki kanan maju. Urutan baris: depan, kiri depan, kiri, kiri belakang, belakang, kanan belakang, kanan, kanan depan.

**Potret (512x512):** pilih satu hasil `neutral` terbaik, lalu pakai sebagai referensi (kekuatan sekitar 0.75-0.85) untuk empat ekspresi lain.

**Negative prompt** (bila tersedia):
```text
photorealistic, 3d render, modern gacha style, blurry, jpeg artifacts, anti-aliased edges, gradient background, drop shadow, inconsistent scale, extra limbs, deformed hands, watermark, signature, text, logo, cropped body, cropped weapon, bright green clothing
```

**Bila grid meleset:**
```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 8 rows grid of equal square cells on a solid #00FF00 background. Each row shows one facing direction only, in this order from top to bottom: front, front-left, left, back-left, back, back-right, right, front-right. Same scale in every cell, nothing crossing cell borders.
```

## Master prompt sprite sheet

Untuk tokoh lain, ganti `[CHARACTER]`.

```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, [CHARACTER]. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Garrick (`char_08`)

Vanguard, senjata Iron Broadsword, zirah berat, Rune api.

- Rambut abu-abu besi pendek disisir ke belakang, wajah tercukur, sekitar 42 tahun
- Mata abu-abu baja, bekas luka tegak di alis kiri
- Zirah baja gelap dengan pelindung bahu tebal, surcoat merah tua
- Aksesori khas: batu Rune merah bara di pengait perunggu, bahu kanan

> Sengaja tanpa janggut dan celemek supaya tidak mirip Darian, yang juga pandai besi. Penampilannya belum pernah ditulis di data, jadi ini desain usulan.

## Potret: Base Master Prompt

**`neutral`** → `assets/portraits/char_08_neutral.png`
```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail. Character: Garrick, a battle-hardened veteran swordsman about 42 years old, broad shoulders and thick neck, square jaw, light tan skin, short swept-back iron-gray hair with darker temples, clean-shaven with a faint stubble shadow, steel-gray eyes, old vertical scar through the left eyebrow, dark steel gorget and heavy layered pauldrons with worn edges, deep crimson surcoat with a frayed collar, brown leather strap across the chest, small ember-red rune stone set in a bronze clasp on the right shoulder. Expression: neutral, calm and steady gaze, lips closed, faint confidence. Square 1:1 composition, head and upper chest, head centered with a small margin above the hair, three-quarter view, soft key light from the upper left, no text, no frame, no weapon.
```

## Potret: variasi ekspresi

Lampirkan gambar `neutral` sebagai referensi.

**`angry`** → `assets/portraits/char_08_angry.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, scar, armor, accessories, framing, lighting and light-gray background. Change only the facial expression to angry: heavy brows drawn down, jaw clenched, teeth slightly bared, eyes blazing with indignation. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`sad`** → `assets/portraits/char_08_sad.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, scar, armor, accessories, framing, lighting and light-gray background. Change only the facial expression to sad: eyes lowered to the side, brows raised inward, mouth closed in a small resigned line. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`surprised`** → `assets/portraits/char_08_surprised.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, scar, armor, accessories, framing, lighting and light-gray background. Change only the facial expression to surprised: eyes wide open, brows raised high, mouth slightly open. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

**`happy`** → `assets/portraits/char_08_happy.png`
```text
Same character as the reference image: identical face, hairstyle, hair color, eye color, scar, armor, accessories, framing, lighting and light-gray background. Change only the facial expression to happy: hearty open-mouthed laugh, eyes narrowed with warmth, laugh lines around the eyes. Keep the same 1990s JRPG cel-shaded lineart and watercolor shading.
```

## Sprite sheet

Simpan ke `assets/sprites/char_08_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, broad battle-hardened veteran knight about 42 years old, square jaw, short swept-back iron-gray hair, clean-shaven, old scar through the left eyebrow, dark steel plate armor with heavy worn pauldrons, deep crimson knee-length surcoat with a frayed hem, brown leather belt and chest strap, small ember-red rune stone in a bronze clasp on the right shoulder, dark trousers, steel greaves, plain iron broadsword held point-down close to the body in his right hand, left hand empty, steady confident stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Desa Ishwara

## Nek Ratih (`npc_ishwara_innkeeper`)

Penjaga Balai Singgah.

- Nenek mungil dan hangat, sanggul putih dengan tusuk kayu
- Kebaya lavender pudar, selendang krem, kain panjang cokelat
- Lilin kecil di tatakan kuningan

Simpan ke `assets/sprites/npc_ishwara_innkeeper_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, tiny cheerful grandmother, clearly shorter than a normal adult at about 80 percent of the cell height, slightly stooped, white hair in a neat bun with a wooden hairpin, deep laugh wrinkles, soft lavender long-sleeved blouse, cream shawl over the shoulders, long dark-brown wrapped skirt with a simple woven pattern, indoor straw slippers, small brass candle holder with a lit candle held close to the body in her right hand. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Pak Danu (`npc_ishwara_tailor`)

Penjahit ladang (Toko Armor).

- Pria kurus, kacamata bulat, rambut hitam beruban
- Rompi kuning sawi berkantong banyak di atas kemeja krem
- Pita ukur di leher, gulungan kain di lengan

> Warna placeholder-nya hijau zaitun. Prompt menggantinya ke kuning sawi agar tidak ikut terhapus bersama latar hijau.

Simpan ke `assets/sprites/npc_ishwara_tailor_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, lean middle-aged country tailor, short black hair graying at the temples, small round wire glasses, thin mustache, cream shirt with sleeve garters, mustard-yellow waistcoat with many small pockets, yellow measuring tape hanging around his neck, dark brown trousers, leather shoes, one short roll of brick-red cloth tucked under his left arm close to the body, patient careful look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Ilen (`npc_ishwara_rune_seller`)

Pedagang Rune pengelana.

- Pengelana muda berjubah indigo bersulam perak
- Rambut pirang pasir dikepang satu, topi perjalanan lebar
- Tas selempang berisi batu Rune bercahaya biru

Simpan ke `assets/sprites/npc_ishwara_rune_seller_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, young wandering rune merchant, sandy-blond hair in one long braid over the shoulder, amber eyes, sly friendly smile, wide-brimmed indigo travel hat, indigo travel cloak with thin silver embroidery over a white tunic, brown trousers, tall dusty travel boots, large leather satchel at the right hip with three small glowing pale-blue rune stones showing under the flap, right hand resting on the satchel. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Pelabuhan Oakhaven

## Bu Marla (`npc_oakhaven_grocer`)

Pemilik toko kelontong (Toko Item).

- Perempuan tegap, rambut tembaga ikal diikat kain biru
- Celemek biru laut di atas gaun terakota
- Kotak kayu kecil berisi botol obat didekap

> Dibedakan dari Bu Sari: rambut tembaga terlihat, celemek biru, dan tanpa syal merah atau keranjang roti.

Simpan ke `assets/sprites/npc_oakhaven_grocer_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, sturdy harbor shopkeeper woman in her forties, curly copper-red hair tied up with a navy-blue kerchief, freckles, terracotta dress with rolled sleeves, navy-blue canvas apron with two big pockets, dark stockings, worn leather shoes, small open wooden box with three corked medicine bottles and white bandages hugged against her chest with both hands, brisk alert look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Odran (`npc_oakhaven_armorer`)

Tukang layar (Toko Armor).

- Pria besar berkulit gelap, kepala plontos, janggut pendek
- Rompi kanvas layar krem dengan jahitan tebal
- Sarung jarum layar di ikat pinggang, gulungan tali di bahu

Simpan ke `assets/sprites/npc_oakhaven_armorer_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, big calm former sailmaker in his fifties, dark brown skin, bald head, short gray beard, small gold earring, sleeveless vest made of patched cream sailcloth with thick visible stitching over a steel-blue shirt, wide leather belt with a sheath of large sail needles, dark gray trousers, sturdy sea boots, coil of beige rope over his left shoulder held close to the body, strong bare forearms, arms relaxed at his sides. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Sable (`npc_oakhaven_rune_seller`)

Penyelundup Rune.

- Sosok ramping bermantel panjang ungu tua, kerah tinggi
- Rambut hitam pendek dengan satu untai putih
- Sarung tangan tanpa jari, satu batu Rune berputar di jari

> Dibedakan dari Ilen: gelap dan tertutup, tanpa topi atau tas.

Simpan ke `assets/sprites/npc_oakhaven_rune_seller_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, slim androgynous rune smuggler in their thirties, short sleek black hair with one white streak over the right eye, pale skin, violet eyes, long dark plum high-collared coat reaching the calves, black scarf loose around the neck, fingerless black gloves, dark gray trousers, soft black boots, one small glowing violet rune stone held between the fingers of the raised right hand close to the chest, guarded half-smile. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Warga Terluka (`npc_wounded_villager`)

Pasien klinik Mira.

- Pengungsi kurus, perban di kepala dan lengan kiri digendong
- Baju pasien krem, selimut cokelat di bahu
- Tampil dua kali di klinik, jadi dibuat umum

Simpan ke `assets/sprites/npc_wounded_villager_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, generic thin wounded refugee adult, short untidy brown hair, pale tired face, clean white bandage wrapped around the forehead, left arm in a white cloth sling, loose plain cream clinic tunic, faded brown wool blanket over the shoulders, gray trousers, bare feet, slightly bent posture, weak but grateful look, no blood, no open wounds. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Desa Tambang Brindle

## Hilda (`npc_brindle_innkeeper`)

Pengurus Pondok Lentera.

- Perempuan tinggi berwajah tegas, kepang abu-abu melingkar
- Gaun wol cokelat tua, celemek abu-abu, syal oranye bara
- Lentera besi menyala, barang khasnya di dialog

Simpan ke `assets/sprites/npc_brindle_innkeeper_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, tall stern woman in her late fifties, gray braids wound around her head like a crown, deep-set watchful eyes, dark brown wool dress, charcoal-gray apron, ember-orange knitted shawl crossed over the chest, sturdy black boots, lit iron lantern with warm yellow light held low close to the body in her right hand, upright protective stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Pak Toma (`npc_brindle_grocer`)

Penjaga lumbung perbekalan (Toko Item).

- Pria tua gempal, janggut putih pendek, topi wol
- Mantel kerja oker, syal merah tua
- Karung kecil di bahu, arang tulis di telinga

Simpan ke `assets/sprites/npc_brindle_grocer_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, round good-natured old storehouse keeper, short white beard, red nose, charcoal-gray knitted cap, charcoal pencil behind the right ear, ochre-brown work coat with bulging pockets, dark red scarf, dark trousers with knee patches, heavy boots, small tied burlap sack carried on his left shoulder close to the body, shrewd kindly look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Sella (`npc_brindle_rune_seller`)

Pengasah Rune-Ore.

- Perempuan muda berotot ramping, rambut merah anggur diikat tinggi
- Kacamata pembesar di satu mata, celemek kulit hitam
- Kristal Rune-Ore biru setengah terasah di tangan

Simpan ke `assets/sprites/npc_brindle_rune_seller_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, lean young gem-cutter woman, wine-red hair in a high ponytail, brass magnifying loupe over the left eye, dusty rose sleeveless shirt, black leather apron with small chisels in the front pocket, leather bracers, dark gray trousers, ankle boots, fine pale crystal dust on the hands, fist-sized half-polished glowing blue crystal held close to the chest in both hands, head tilted as if listening to it. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and held items fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```
