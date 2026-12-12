# Prompt Sprite Sheet: Warga Desa dan Musuh Zepharion, Chapter 1

Prompt siap pakai untuk Leonardo AI atau Nano Banana, dengan grid dan gaya yang sama seperti sprite yang sudah ada di game. Untuk Tetua Desa, Barnaby, Nelayan, Penambang, dan Asisten Bengkel, desain di sini menggantikan desain di `art_prompts_ch01_npc_monster.md`.

## Master prompt

Ganti `[CHARACTER]` dengan deskripsi tokoh lain bila ingin menambah karakter sendiri.

```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, [CHARACTER]. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

**Negative prompt** (bila tersedia):
```text
photorealistic, 3d render, modern gacha style, blurry, jpeg artifacts, anti-aliased edges, gradient background, drop shadow, inconsistent scale, extra limbs, deformed hands, watermark, signature, text, logo, cropped body, cropped weapon, bright green clothing
```

## Cara pakai

1. Lampirkan `assets/sprites/npc_miner_sheet.jpeg` (warga) atau `assets/sprites/enemy_imperial_soldier_sheet.jpeg` (musuh) sebagai referensi **gaya dan susunan grid saja**.
2. Pilih rasio 1:2. Satu gambar berisi satu tokoh: 4 pose x 8 arah.
3. Simpan hasilnya dengan nama yang tertulis di tiap bagian. Nama itu memakai ID di JSON, jadi game langsung mengenalinya.
4. Hapus latar `#00FF00`, baru perkecil ke **512x1024** (32 frame 128x128) dengan *Nearest Neighbor*, lalu simpan sebagai `.png`.

**Bila grid meleset:**
```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 8 rows grid of equal square cells on a solid #00FF00 background. Each row shows one facing direction only, in this order from top to bottom: front, front-left, left, back-left, back, back-right, right, front-right. Same scale in every cell, nothing crossing cell borders.
```

---

# Warga Desa

## Bu Sari (`npc_sari`)

ID di permintaan: `npc_bu_sari`. ID di game: `npc_sari`.

- Ibu paruh baya yang ramah, pipi kemerahan
- Syal kepala merah bata, celemek kain krem, gaun cokelat hangat
- Keranjang roti kecil di lengan, sesuai dialognya

Simpan ke `assets/sprites/npc_sari_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_sari_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, warm friendly middle-aged village woman who runs a small food stall, rosy cheeks, gentle smile, brick-red headscarf tied over dark brown hair in a low bun, long warm-brown dress with rolled sleeves, large cream cloth apron with flour dust, simple leather shoes, small wicker basket of bread on her left arm held close to the body. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Petani (`npc_farmer`)

ID di permintaan: `npc_petani`. ID di game: `npc_farmer`.

- Pria berkulit terbakar matahari, tubuh tegap
- Topi jerami lebar, kemeja linen lusuh, celana tergulung
- Cangkul kayu tegak di samping badan

Simpan ke `assets/sprites/npc_farmer_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_farmer_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, sun-tanned sturdy male farmer, wide-brimmed straw hat, short dark stubble, worn off-white linen shirt with patched elbows and rolled sleeves, faded brown trousers rolled to the shins, rope belt, straw sandals, wooden hoe held upright close to the body in his right hand, tired honest look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Tetua Desa (`npc_village_elder`)

ID di permintaan: `npc_tetua_desa`. ID di game: `npc_village_elder`.

- Janggut putih sangat panjang, alis putih tebal
- Jubah biru tua berpinggiran perak pudar
- Tongkat kayu berlekuk, agak membungkuk

Simpan ke `assets/sprites/npc_village_elder_sheet.jpeg` (mengganti gambar yang sudah ada), lalu hasil akhirnya `assets/sprites/npc_village_elder_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, elderly village elder, slightly hunched, very long white beard reaching the waist, bushy white eyebrows, long white hair at the sides of a bald head, long deep navy-blue robe with faded silver trim, gray inner collar, rope sash with a ring of old iron keys, sandals, gnarled wooden staff held upright close to the body in his right hand, wise and stubborn look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Pemilik Kedai (Barnaby) (`npc_tavern_keeper`)

ID di permintaan: `npc_pemilik_kedai`. ID di game: `npc_tavern_keeper`.

- Pria gempal, kumis cokelat tebal, rambut menipis
- Celemek kulit cokelat tua di atas kemeja krem
- Handuk putih di bahu kiri

Simpan ke `assets/sprites/npc_tavern_keeper_sheet.jpeg` (mengganti gambar yang sudah ada), lalu hasil akhirnya `assets/sprites/npc_tavern_keeper_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, stout middle-aged harbor tavern keeper, big belly, thinning brown hair, thick brown handlebar mustache, ruddy cheeks, cream shirt with rolled sleeves, heavy dark-brown leather apron with a brass buckle, dark trousers, worn boots, white towel draped over his left shoulder, right hand resting on his belt, wary sideways look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Nelayan Tua (`npc_fisherman`)

ID di permintaan: `npc_nelayan`. ID di game: `npc_fisherman`.

- Pria tua berotot kurus, kulit kecokelatan, janggut abu-abu pendek
- Bertelanjang dada dengan rompi biru pudar terbuka
- Potongan jaring tua yang robek di bahu

> Di dialog ia berkata jaringnya disita Zepharion. Karena itu yang digambar hanya potongan jaring tua yang robek, supaya gambar dan ceritanya tetap cocok.

Simpan ke `assets/sprites/npc_fisherman_sheet.jpeg` (mengganti gambar yang sudah ada), lalu hasil akhirnya `assets/sprites/npc_fisherman_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, lean wiry old fisherman, sun-weathered tan skin, short gray beard, gray hair under a knotted off-white headband, open faded-blue sleeveless vest over a bare chest, rope belt, dark gray trousers rolled to the knees, bare feet, small torn piece of old beige fishing net slung over his left shoulder and held close to the body, tired but kind look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Ibu Pengungsi (`npc_refugee`)

ID di permintaan: `npc_pengungsi_ibu`. ID di game: `npc_refugee`.

- Perempuan kurus, wajah lelah dan cemas
- Kerudung kain cokelat lusuh, gaun abu-abu bertambal
- Buntalan kain kecil didekap di dada

Simpan ke `assets/sprites/npc_refugee_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_refugee_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, thin weary refugee mother, anxious worried eyes, tattered dusty-brown cloth hood and shawl covering her hair and shoulders, patched gray-beige long dress, worn cloth wrappings on her feet, small cloth bundle of belongings hugged against her chest with both hands, shoulders slightly drawn in. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Penambang Brindle (`npc_miner`)

ID di permintaan: `npc_penambang`. ID di game: `npc_miner`.

- Pria berotot, wajah bercoreng debu batu bara
- Helm besi tua berkarat dengan lampu minyak menyala
- Beliung di bahu. Dibuat umum karena tampil di beberapa tempat

Simpan ke `assets/sprites/npc_miner_sheet.jpeg` (mengganti gambar yang sudah ada), lalu hasil akhirnya `assets/sprites/npc_miner_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, sturdy generic miner, coal dust smudges on the face, short black hair, dented old iron helmet with rust spots and a small glowing oil lamp on the front, ochre work shirt with rolled sleeves, dark brown suspenders, gray patched trousers, heavy boots, red neckerchief, iron pickaxe resting on his right shoulder close to the body. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Asisten Bengkel (`npc_forge_assistant`)

ID di permintaan: `npc_asisten_bengkel`. ID di game: `npc_forge_assistant`.

- Remaja berambut cokelat berantakan, pipi berjelaga
- Kacamata pelindung di dahi, sarung tangan kulit tebal
- Celemek oranye bata kebesaran, lebih kurus dan muda dari Darian

Simpan ke `assets/sprites/npc_forge_assistant_sheet.jpeg` (mengganti gambar yang sudah ada), lalu hasil akhirnya `assets/sprites/npc_forge_assistant_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, slim teenage blacksmith apprentice, messy short chestnut brown hair, soot on the cheeks, round brass protective goggles pushed up on the forehead, light gray shirt with rolled sleeves, oversized burnt-orange leather apron, very thick dark leather forge gloves on both hands, dark trousers, scuffed boots, small iron tongs hanging at the belt, no beard, anxious but determined look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Musuh

## Bandit Pengintai (`enemy_bandit_scout`)

- Jubah bertudung hijau tua kusam, separuh wajah tertutup kain
- Zirah kulit cokelat, sepatu lunak
- Belati ganda, satu di tiap tangan

> Jubahnya hijau, sama dengan warna latar yang akan dihapus. Prompt ini mengunci warnanya ke zaitun gelap kusam `#2E3626` supaya tidak ikut terhapus. Buang hasil yang jubahnya hijau terang.

Simpan ke `assets/sprites/enemy_bandit_scout_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/enemy_bandit_scout_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, lean forest bandit scout, hood up, lower face hidden by a dark brown cloth mask, sharp amber eyes, very dark desaturated olive cloak #2E3626 with torn edges, brown leather chest armor with straps and throwing knives, dark gray trousers, soft leather boots, two short steel daggers held low, one in each hand, crouched ready stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, the cloak must stay very dark desaturated olive, never bright or pure green.
```

## Pemanah Zepharion (`enemy_imperial_archer`)

ID di permintaan: `enemy_zepharion_archer`. ID di game: `enemy_imperial_archer`.

- Zirah ringan hitam dengan pinggiran merah tua
- Helm terbuka hitam, syal merah tua
- Busur panjang baja, tabung panah di punggung

Simpan ke `assets/sprites/enemy_imperial_archer_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/enemy_imperial_archer_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, archer of the Zepharion royal army, light black leather and steel armor with dark crimson trim, open-faced black steel helmet, dark crimson scarf and short waist cloth, black trousers, steel-tipped boots, quiver of arrows with dark red fletching on the back, long steel bow held upright close to the body in the left hand, disciplined cold stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Marinir Zepharion (`enemy_zepharion_marine`)

- Pelindung dada perunggu gelap, seragam biru laut tua
- Helm perunggu berjambul pendek
- Tombak trisula tegak di samping badan

Simpan ke `assets/sprites/enemy_zepharion_marine_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/enemy_zepharion_marine_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, harbor marine of the Zepharion navy, dark bronze breastplate with rivets, dark bronze open helmet with a short navy-blue crest, deep navy-blue uniform with a purple sash, bronze bracers, tall black sea boots, steel trident spear held upright close to the body in the right hand, confident wide stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Penjaga Berat Zepharion (`enemy_zepharion_heavy_guard`)

- Zirah pelat besi penuh, helm tertutup bercelah sempit
- Perisai menara besar menutupi sisi kiri badan
- Kapak perang di tangan kanan. Siluetnya paling lebar

Simpan ke `assets/sprites/enemy_zepharion_heavy_guard_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/enemy_zepharion_heavy_guard_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, massive heavy guard of the Zepharion army, full dark iron plate armor with thick layered pauldrons, closed great helm with a narrow eye slit, dark purple tabard, huge rectangular iron tower shield with a plain purple stripe held in the left hand covering one side of the body, heavy single-bladed war axe held low in the right hand, very wide bulky silhouette filling most of the cell, immovable stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Tambahan: warga lain yang belum punya sprite

## Penjaga Pos (`npc_gate_guard`)

- Penjaga desa sederhana, bukan tentara kerajaan
- Rompi kulit di atas tunik biru keabu-abuan, tombak kayu

Simpan ke `assets/sprites/npc_gate_guard_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_gate_guard_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, humble village gate guard, short brown hair, light stubble, padded gray-blue tunic, simple brown leather vest, small round iron cap, brown trousers, worn boots, plain wooden spear held upright close to the body in his right hand, tired watchful look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Anak Desa (`npc_village_child`)

- Anak sekitar 8 tahun, ceria
- Tunik kuning dan celana pendek cokelat

Simpan ke `assets/sprites/npc_village_child_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_village_child_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, cheerful village child about eight years old, clearly shorter than an adult at about 70 percent of the cell height, messy light brown hair, mustard-yellow tunic, brown shorts, bare knees, small sandals, wooden toy sword tucked in the belt, big curious eyes. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Anak Pengungsi (`npc_refugee_child`)

- Anak sekitar 7 tahun, kurus
- Mantel cokelat pudar yang kebesaran, serasi dengan Ibu Pengungsi

Simpan ke `assets/sprites/npc_refugee_child_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_refugee_child_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, small thin refugee child about seven years old, clearly shorter than an adult at about 65 percent of the cell height, short messy black hair, oversized faded dusty-brown coat with patches, gray shorts, bare feet, small silver pendant on a string around the neck, shy wide eyes. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Penjaga Dermaga (`npc_dock_guard`)

- Penjaga pelabuhan setempat, setengah baya
- Mantel pendek biru kehijauan tua, lentera di tangan

Simpan ke `assets/sprites/npc_dock_guard_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_dock_guard_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, weary middle-aged local harbor watchman, short gray-brown beard, dark slate-blue short coat with plain buttons, flat dark cap, brown belt with a wooden club, gray trousers, tall boots, small iron lantern held in his left hand, resigned look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Mandor Tambang (`npc_mine_foreman`)

- Pria paruh baya bertubuh besar, janggut cokelat kelabu
- Mantel kulit tebal dan helm mandor, buku catatan di ikat pinggang

Simpan ke `assets/sprites/npc_mine_foreman_sheet.jpeg`, lalu hasil akhirnya `assets/sprites/npc_mine_foreman_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, burly middle-aged mine foreman, thick gray-brown beard, dented brass-trimmed iron helmet, heavy rust-brown leather coat over an ochre shirt, wide belt with a small ledger book and a ring of keys, dark trousers, heavy boots, arms at his sides, worn but relieved look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, hair, hats and weapons fully inside the cell, nothing crossing cell borders. Held items stay in the same hand in every direction. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```
