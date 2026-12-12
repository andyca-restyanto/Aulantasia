# Prompt Sprite Sheet: NPC Warga dan Monster Liar Chapter 1

Prompt siap pakai untuk Leonardo AI atau Nano Banana. Gaya dan susunan grid sama dengan `art_prompts_ch01.md`, jadi hasilnya serasi dengan sprite party yang sudah ada.

## Ukuran dan susunan

Satu gambar = satu tokoh, **4 kolom x 8 baris**, rasio **1:2**. Hasil akhir di game: PNG transparan **512x1024** (32 frame 128x128).

| Baris | Arah hadap di layar | | Kolom | Pose |
|---|---|---|---|---|
| 1 | Bawah (depan) | | 1 | Diam |
| 2 | Kiri bawah | | 2 | Langkah A |
| 3 | Kiri | | 3 | Pose lewat |
| 4 | Kiri atas | | 4 | Langkah B |
| 5 | Atas (belakang) | | | |
| 6 | Kanan atas | | | |
| 7 | Kanan | | | |
| 8 | Kanan bawah | | | |

## Cara pakai

1. Lampirkan `assets/sprites/char_07_sheet.jpeg` (NPC) atau `assets/sprites/enemy_imperial_soldier_sheet.jpeg` (monster) sebagai referensi **gaya dan susunan grid saja**.
2. Tempel prompt, pilih rasio 1:2 atau yang terdekat, lalu simpan hasilnya dengan nama yang tertulis di tiap bagian tetapi berakhiran `.jpeg`.
3. Hapus latar `#00FF00`, **baru** perkecil ke 512x1024 dengan *Nearest Neighbor*, lalu simpan sebagai `.png`.
4. Kaki harus menyentuh tepi bawah frame. Kecuali Cave Bat: sisakan ruang kosong di bawahnya supaya tetap terlihat terbang.

**Bila ingin cepat:** NPC dan musuh saat ini hanya tampil diam, jadi game hanya memakai kolom 1. NPC memakai semua arah karena menoleh ke pemain, sedangkan musuh di pertarungan hanya memakai baris 8. Ukuran sheet tetap harus 512x1024.

**Bila grid meleset** (paling sering terjadi pada hewan berkaki empat), kirim perintah perbaikan ini bersama gambarnya:
```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 8 rows grid of equal square cells on a solid #00FF00 background. Each row shows one facing direction only, in this order from top to bottom: front, front-left, left, back-left, back, back-right, right, front-right. Same scale in every cell, nothing crossing cell borders.
```

**Negative prompt** (bila tersedia):
```text
photorealistic, 3d render, modern gacha style, blurry, jpeg artifacts, anti-aliased edges, gradient background, drop shadow, inconsistent scale, extra limbs, deformed hands, watermark, signature, text, logo, cropped body, green clothing, green skin, moss
```

---

# NPC Warga

## Tetua Desa (`npc_village_elder`)

Lokasi: Ishwara

- Janggut putih panjang, kepala botak di atas, alis tebal
- Jubah krem dengan selempang marun dan kunci arsip di ikat pinggang
- Tongkat kayu berlekuk, tubuh agak membungkuk

Simpan ke `assets/sprites/npc_village_elder_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, elderly village elder and archive keeper, slightly hunched, bald on top with white hair at the sides, long white beard, bushy white eyebrows, cream robe with a faded maroon sash, gray shoulder shawl, ring of old iron keys and a rolled parchment at the belt, sandals, gnarled wooden walking cane held close to the body, wise and stubborn look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Pemilik Kedai (Barnaby) (`npc_tavern_keeper`)

Lokasi: Oakhaven

- Pria paruh baya bertubuh gempal, kumis cokelat tebal, rambut menipis
- Kemeja krem lengan tergulung, rompi merah bata, celemek linen bernoda
- Lap di bahu dan cangkir timah di tangan

Simpan ke `assets/sprites/npc_tavern_keeper_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, stout middle-aged tavern keeper, thinning brown hair, thick brown handlebar mustache, ruddy cheeks, cream shirt with rolled sleeves, brick-red vest, stained off-white linen apron, dark brown trousers, worn leather shoes, cleaning rag over the left shoulder, pewter mug held in the right hand close to the chest, wary sideways look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Nelayan Tua (`npc_fisherman`)

Lokasi: Oakhaven

- Pria tua kurus, kulit terbakar matahari, janggut abu-abu pendek
- Topi rajut biru tua, mantel biru pudar, celana tergulung
- Keranjang rotan di pinggang. **Tanpa jaring**, karena disita Zepharion

Simpan ke `assets/sprites/npc_fisherman_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, lean old fisherman, sun-weathered tan skin, short gray beard, navy blue knitted cap, faded slate-blue sailor coat over a striped off-white shirt, gray trousers rolled to the knee, brown boots, small wicker basket hanging at the hip, empty hands, no fishing net, tired but kind look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Penambang (`npc_miner`)

Lokasi: Brindle

- Pria berotot, wajah bercoreng debu batu bara, rambut hitam pendek
- Helm kulit dengan lampu minyak kecil, kemeja oker, bretel cokelat
- Beliung disandarkan di bahu. Dibuat umum karena tampil di tiga tempat

Simpan ke `assets/sprites/npc_miner_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, sturdy generic miner, coal dust smudges on the face, short black hair, brown leather mining helmet with a small oil lamp, ochre work shirt with rolled sleeves, dark brown suspenders, gray patched trousers, heavy boots, red neckerchief, iron pickaxe resting on the right shoulder close to the body. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

## Penjaga Toko (Asisten Bengkel) (`npc_forge_assistant`)

Lokasi: Brindle

- Remaja belasan tahun, rambut cokelat tanah pendek berantakan, pipi berjelaga
- Kemeja abu-abu terang, celemek kulit kebesaran, sarung tangan tempa
- Ransel penuh barang dagangan, supaya jelas ia penjual dan bukan Darian

Simpan ke `assets/sprites/npc_forge_assistant_sheet.png`
```text
16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Character: Chibi-like JRPG proportions about three heads tall, teenage blacksmith apprentice working as a shopkeeper, messy short chestnut brown hair, soot on the cheeks, light gray shirt with rolled sleeves, oversized burnt-orange leather apron, thick forge gloves tucked in the belt, dark trousers, scuffed boots, bulky canvas backpack with a small round shield and a rolled leather armor strapped to it, anxious but determined look. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one character per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, left foot forward, standing passing pose, right foot forward. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the character.
```

---

# Monster Liar

## Forest Wolf (`enemy_forest_wolf`)

Zona: Jalur Hutan Utara. Ukuran: sekitar 60% tinggi frame.

- Bulu abu-abu kebiruan, perut pucat, mata kuning
- Kurus dan rendah, tampak lapar dan cepat

Simpan ke `assets/sprites/enemy_forest_wolf_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: wild forest wolf, four-legged animal, body length fits inside the cell with a small margin on both sides even in side view, about 60 percent of the cell height, lean low stance, shaggy blue-gray fur, pale gray belly, darker back ridge, glowing yellow eyes, bared white fangs, bushy lowered tail, no armor, no collar. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, walk step A, standing passing pose, walk step B with the opposite legs. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Wild Boar (`enemy_wild_boar`)

Zona: Jalur Hutan Utara. Ukuran: sekitar 65% tinggi frame.

- Bulu cokelat kasar, surai gelap tegak di punggung
- Bahu besar, taring gading melengkung, satu taring gompal

Simpan ke `assets/sprites/enemy_wild_boar_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: massive wild boar, four-legged animal, body length fits inside the cell with a small margin on both sides even in side view, about 65 percent of the cell height, huge shoulders and small hindquarters, coarse reddish-brown fur, dark bristling mane along the spine, large curved ivory tusks with one chipped tip, small angry red eyes, short dark hooves, head lowered ready to charge. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, walk step A, standing passing pose, walk step B with the opposite legs. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Harbor Crab (`enemy_harbor_crab`)

Zona: Pesisir Oakhaven. Ukuran: sekitar 55% tinggi frame.

- Cangkang merah bata berlapis teritip putih
- Satu capit jauh lebih besar, potongan tali kapal tersangkut

Simpan ke `assets/sprites/enemy_harbor_crab_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body idle and scuttling poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: giant harbor crab, wide and low, about 55 percent of the cell height and filling most of the cell width without touching the borders, thick brick-red shell crusted with white barnacles, cream underside, one oversized crushing claw on its own right side and one small claw, stalked black eyes, six visible jointed legs, frayed piece of ship rope caught on the shell, no seaweed. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, leg tips resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: resting idle, scuttle step A, resting passing pose, scuttle step B. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Cave Bat (`enemy_cave_bat`)

Zona: Gua Pesisir. Ukuran: badan kecil, rentang sayap sekitar 85% lebar frame.

- Bulu ungu gelap, selaput sayap merah anggur
- Telinga besar, mata jingga. Selalu melayang

Simpan ke `assets/sprites/enemy_cave_bat_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body hovering and wing-flapping poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: giant cave bat in flight, round furry body about 35 percent of the cell height, dark purple fur, wine-red leathery wing membranes with visible finger bones, full wingspan about 85 percent of the cell width, oversized pointed ears, glowing orange eyes, two long white fangs, small curled feet. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, body hovering at the exact same height in every cell, slightly above the cell center, empty space below it, body centered horizontally, nothing crossing cell borders. Columns left to right: wings spread level, wings raised up, wings spread level, wings swept down. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Rock Golem (`enemy_rock_golem`)

Zona: Tambang Brindle. Ukuran: sekitar 95% tinggi frame, monster liar terbesar.

- Bongkahan batu abu-abu hangat yang bertumpuk
- Retakan dan mata menyala jingga dari Rune-Ore. **Tanpa lumut**, supaya tidak ikut terhapus bersama latar hijau

Simpan ke `assets/sprites/enemy_rock_golem_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: hulking rock golem, about 95 percent of the cell height, body built from stacked warm-gray boulders, huge square fists reaching below the knees, tiny head sunk between the shoulders, glowing amber cracks and two amber eyes lit by raw rune ore in the chest, short thick legs, chipped flat stone planes, no moss, no plants. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, walk step A, standing passing pose, walk step B with the opposite legs. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Mine Kobold (`enemy_mine_kobold`)

Zona: Tambang Brindle. Ukuran: sekitar 65% tinggi frame.

- Makhluk kecil bersisik kuning pasir, moncong panjang, telinga lebar
- Helm tambang curian yang kebesaran, kantong berisi koin, beliung curian

Simpan ke `assets/sprites/enemy_mine_kobold_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: small sneaky mine kobold, upright two-legged reptilian creature about 65 percent of the cell height, sandy yellow-brown scales, long snout with crooked teeth, wide ragged ears, bright orange eyes, thin tail, oversized stolen leather mining helmet with a cracked lamp, ragged brown vest, bulging coin pouch at the hip, stolen iron pickaxe held with both hands close to the body, hunched posture. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, walk step A, standing passing pose, walk step B with the opposite legs. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```

## Zepharion War Hound (`enemy_zepharion_war_hound`)

Zona: Tambang Brindle. Ukuran: sekitar 65% tinggi frame.

- Anjing perang hitam berotot, bulu pendek
- Zirah baja dan kain ungu tua Zepharion, rahang berlapis besi. Harus mudah dibedakan dari Forest Wolf

Simpan ke `assets/sprites/enemy_zepharion_war_hound_sheet.png`
```text
16-bit/32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, full body standing idle and walking poses, crisp pixel edges, solid chroma green background #00FF00, top-down 35-degree isometric perspective. Creature: armored war hound of the Zepharion army, four-legged animal, body length fits inside the cell with a small margin on both sides even in side view, about 65 percent of the cell height, muscular mastiff build, short black fur, cropped ears, steel-plated jaw guard with iron teeth, plain steel back and shoulder plates over a dark purple cloth, spiked dark leather collar with a short broken chain, cold red eyes, disciplined alert stance. Strict sprite sheet grid on a tall 1:2 canvas: 4 columns x 8 rows, 32 equal square cells, one creature per cell, same scale and same proportions in every cell, feet resting on the bottom edge of the cell, body centered horizontally, nothing crossing cell borders. Columns left to right: standing idle, walk step A, standing passing pose, walk step B with the opposite legs. Rows top to bottom by facing direction: front, front-left, left, back-left, back, back-right, right, front-right (left and right as seen on screen). No drop shadow, no text, no grid lines, no green on the creature.
```
