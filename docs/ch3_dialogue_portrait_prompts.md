# Prompt potret dialog karakter Chapter 3

Potret ini tampil di sudut kotak dialog. Ke-45 gambar sembilan karakter baru (9 x 5 emosi) sudah ada di `assets/portraits/ch3/`; prompt ini dipakai bila ada yang perlu dibuat ulang.

Tokoh lain tidak perlu dibuat. Potret Raiden, Lyra, Mira, Yumi, Bramwell, Talia, Thalion, dan Elara sudah lengkap, sedangkan NPC biasa tampil tanpa potret.

## Cara memakai

1. Buat `neutral` dulu. Lampirkan dua gambar yang tertulis, dengan urutan yang sama.
2. Pastikan wajahnya sudah cocok, karena empat emosi lain meniru gambar itu.
3. Untuk emosi lain, lampirkan hanya potret `neutral` yang baru dibuat.
4. Pilih rasio **1:1**, ukuran **1K**. Simpan sebagai `.jpg` dengan nama yang tertulis, lalu buka Godot. Tidak ada kode atau data yang perlu diubah.

Jangan menyimpannya sebagai `.jpeg`: potretnya tampil di editor, tetapi berkas `.jpeg` tidak ikut diekspor, jadi hilang di game jadinya. Latarnya juga abu-abu terang, bukan hijau, karena potret ditampilkan apa adanya.

Contoh lewat OpenRouter, dengan prompt disimpan di `prompt.txt`:

```powershell
python tools/openrouter_nanobanana3.py --prompt-file prompt.txt --ref-image assets/sprites/ch3/char_ch3_cassian_overworld_sheet.jpeg --ref-image assets/portraits/hero_01_neutral.jpg --output assets/portraits/ch3/char_ch3_cassian_neutral.jpg --aspect-ratio 1:1
```

## Urutan pengerjaan

Angka adalah jumlah baris dialog yang memakai emosi itu sekarang. Emosi yang belum ada diganti game dengan `neutral`, jadi `neutral` semua karakter didahulukan, lalu yang angkanya terbesar.

| Karakter | `neutral` | `angry` | `sad` | `surprised` | `happy` |
|---|---|---|---|---|---|
| Lord Cassian Vance | 35 | 0 | 1 | 1 | 9 |
| Garrick Stonehand | 15 | 2 | 2 | 0 | 2 |
| Kaelen | 7 | 1 | 2 | 0 | 1 |
| Lady Evelyn | 5 | 0 | 0 | 0 | 3 |
| Archmage Vespera | 7 | 0 | 0 | 0 | 1 |
| Sister Helena | 4 | 0 | 1 | 0 | 3 |
| Sera | 0 | 1 | 1 | 0 | 4 |
| Toby | 0 | 1 | 2 | 0 | 3 |
| Dorian | 3 | 1 | 0 | 0 | 1 |

## Lord Cassian Vance (`char_ch3_cassian`)

Ahli strategi; tenang, sarkas tipis.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_cassian_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 38-year-old nobleman and master strategist, tall, slim and upright, neat swept-back black hair with a grey streak at each temple, short trimmed goatee, sharp wise grey eyes, calm commanding look. Wearing a long midnight-navy nobleman's coat with a high stand collar and antique-gold embroidery along the edges and cuffs, a silver-grey waistcoat, a white cravat, a short half-cape on his left shoulder, slim charcoal trousers, polished black knee boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #1F2A4A navy, #B8964A antique gold, #A9AFBA silver grey, #2A2A30 charcoal, #E9DFC6 parchment.
EXPRESSION: calm and commanding, sharp wise eyes that have already thought two steps ahead; the faintest dry smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: cold controlled anger: brows lowered and level, eyes narrowed to a hard stare, jaw set, lips pressed thin. He never shouts.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: quiet regret: gaze lowered to the side, inner brows slightly raised, mouth closed and heavy, the commanding mask slipping for a moment.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: caught off guard for once: one brow much higher than the other, eyes a little wider, lips just parted, still composed.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: dry amusement: a lopsided closed-mouth smile, one corner higher, eyes warm and slightly narrowed.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Garrick Stonehand (`char_ch3_stonehand`)

Pandai besi; pernah membuat senjata untuk Zepharion.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_stonehand_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 57-year-old master weaponsmith, stocky and very muscular with a broad chest and thick forearms, bald on top with a full iron-grey beard tied once at the end, heavy brows, warm brown eyes, soot smudges on his cheeks and arms. Wearing a thick scorched dark-brown leather forge apron over a sleeveless rust-red shirt, wide leather wrist guards, a tool belt with tongs, coarse grey trousers, heavy steel-capped boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #5A3A26 leather, #8A3B2A rust red, #7C7F86 iron grey, #3A3A40 soot, #D9A27A skin.
EXPRESSION: stern and honest, heavy brows, the weight of a guilty conscience.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: open fury: heavy brows crushed together, nostrils flared, teeth showing through the beard, neck tense.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: deep guilt: eyes cast down, inner brows raised, forehead creased, mouth hidden and slack under the beard.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: shaken: heavy brows shot up, eyes wide, mouth open a little inside the beard.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a rare gruff smile: cheeks raised, deep crow's feet, beard lifting at the corners, eyes soft.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Kaelen (`char_ch3_kaelen`)

Pemanah bayangan; waspada, sedikit bicara.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_kaelen_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 27-year-old shadow archer and former council guard, lean and agile, chin-length dark ash-brown hair partly covering one brow, narrow cool teal eyes, a serious guarded face that is fully visible. Wearing a dark charcoal hooded tactical coat with the hood down, muted wine-red lining, a fitted black leather chest guard, an archer bracer on the left forearm, dark grey trousers, soft black boots, a quiver of arrows on the back. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #2E3138 charcoal, #6A2B36 wine red, #1E1E22 black leather, #6F5A4A ash brown, #8FA3A8 steel teal.
EXPRESSION: guarded and cool, measuring the viewer, lips closed.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: cold hostility: teal eyes narrowed to slits, brows low, teeth clenched, head lowered like a hunter.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: a guarded hurt: eyes turned away to the side, brows slightly raised, lips closed, hair shading one brow.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: a sharp flinch: teal eyes wide, brows up, lips parted, head pulled back.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: an unpractised small smile: one corner of the closed mouth lifted, eyes less guarded, almost embarrassed.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Lady Evelyn (`char_ch3_evelyn`)

Bangsawan bankir; cerdik, selalu tahu lebih banyak.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_evelyn_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: an elegant 64-year-old noblewoman, slender with very upright posture, silver-white hair in a neat high chignon with a gold comb, fine wrinkles, shrewd watchful dark-brown eyes, a faint knowing smile. Wearing a long burgundy court gown with a high collar and antique-gold brocade panels, narrow sleeves with gold cuffs, a short burgundy shoulder cape with gold trim, a ring of vault keys on a gold chain at the waist. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #6E1F33 burgundy, #B8964A antique gold, #E4E2E0 silver white, #3A2028 dark plum, #F0DCC8 skin.
EXPRESSION: watchful and clever, one brow slightly raised, a faint knowing smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: icy displeasure: one brow arched, eyes hard and half-lidded, lips thin, chin raised so she looks down at the viewer.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: an old grief: gaze lowered, eyelids heavy, the smile gone, fine lines around the mouth deeper.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: a brief crack in her composure: both brows up, eyes wide, lips parted, then held still.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a satisfied knowing smile: lips closed and curved, eyes narrowed with mischief, one brow raised.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Archmage Vespera (`char_ch3_vespera`)

Penyihir agung; dingin, haus pengetahuan.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_vespera_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 61-year-old archmage and scholar of ancient runes, tall and dignified, long straight steel-grey hair falling behind the shoulders with a dark violet streak, thin round gold spectacles, calm piercing violet eyes, refined aged face. Wearing a long deep-violet scholar robe with indigo lining, silver rune embroidery along the hem and wide sleeves, a high collar, a broad silver sash with small crystal vials, soft dark boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #4B3472 deep violet, #2B2F5C indigo, #B9BDC9 silver, #7FB2D9 crystal blue, #8C8F99 steel grey.
EXPRESSION: composed and intimidating, a scholar mildly interrupted.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: severe disapproval: brows drawn together, violet eyes piercing over the top edge of the spectacles, lips thin and turned down.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: solemn sorrow: eyes half closed behind the spectacles, head slightly bowed, mouth still.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: a scholar's shock: violet eyes wide behind the round lenses, brows high, lips parted as if a theory just broke.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: quiet intellectual delight: a small closed smile, eyes bright and fixed on something fascinating.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Sister Helena (`char_ch3_helena`)

Pelindung pengungsi; lembut tetapi teguh.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_helena_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 31-year-old priestess who protects refugees, average build, gentle oval face, soft honey-brown hair mostly under a short cream veil, kind calm brown eyes, a serene smile. Wearing a long cream-white healer habit with a pale-gold sun emblem on the chest, a soft sage-grey mantle over the shoulders, a simple rope belt with a small bandage pouch, wrapped forearms, sturdy brown travel boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #F1E9D8 cream, #C9A95A pale gold, #8B9488 sage grey, #A87B4C honey brown, #6B4A30 leather.
EXPRESSION: serene and warm, quietly tired, gentle closed smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_helena_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: firm protective anger: brows drawn down, brown eyes steady and unafraid, lips pressed, no hatred in the face.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_helena_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: deep compassion: brows raised in the middle, eyes wet but not crying, lips closed and turned down softly.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_helena_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: startled concern: eyes wide, brows high, lips parted, one breath held.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_helena_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a warm open smile, cheeks raised, eyes gently narrowed, the tiredness gone for a moment.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Sera (`char_ch3_sera`)

Kurir kilat, wanita muda 23 tahun; cepat bicara, tidak sabar.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_sera_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 23-year-old young woman, an express courier and map keeper, lean and athletic, sun-tanned, a youthful, clearly feminine face with smooth skin, a soft jawline and no wrinkles, auburn hair in a practical high ponytail with a few loose strands, bright alert amber eyes, confident quick look. Wearing a short sky-blue travel jacket with rolled sleeves over a cream shirt, a light tan scarf, fitted brown trousers with knee patches, light laced running boots, a large leather courier satchel worn across the body with two map scrolls sticking out of it. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #9A4F2C auburn, #5C86A8 sky blue, #EFE3C8 cream, #B89468 tan, #5B4030 brown.
EXPRESSION: quick, confident and ready to leave, a light half-smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_sera_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME young woman with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: sharp impatience: brows angled down, amber eyes flashing, mouth open mid-retort, chin pushed forward.
Keep the eyes natural and equal in size, looking like the same young woman. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_sera_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME young woman with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: worry for someone on the road: brows drawn up in the middle, eyes looking away into the distance, lips pressed together.
Keep the eyes natural and equal in size, looking like the same young woman. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_sera_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME young woman with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: startled: brows high, amber eyes wide, mouth open in a short "oh", loose strands of hair swinging.
Keep the eyes natural and equal in size, looking like the same young woman. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_sera_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME young woman with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a bright wide grin with the upper teeth showing, eyes crinkled, head tilted a little.
Keep the eyes natural and equal in size, looking like the same young woman. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Toby (`char_ch3_toby`)

Murid pembuat kapal, 13 tahun; polos dan bersemangat.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_toby_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a cheerful 13-year-old apprentice boat builder and bridge mechanic, small and wiry with a boyish face, messy sandy-blond hair held by a pair of brass work goggles pushed up on the forehead, big friendly hazel eyes, a smear of wood dust on one cheek. Wearing a worn canvas carpenter apron with a folding ruler and pencils in the front pocket over a striped blue-and-cream shirt with rolled sleeves, a tool belt with a small mallet, patched brown knee-length trousers, thick socks, sturdy little boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #C9A060 sandy blond, #B59A70 canvas, #4F6F94 blue, #EDE2C8 cream, #B08A45 brass.
EXPRESSION: open, friendly and eager, a small proud grin with closed mouth.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_toby_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: a boy's stubborn anger: brows knotted, cheeks puffed and flushed, lower lip pushed out, eyes glaring up.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_toby_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: close to crying but holding it in: eyes shiny, brows raised in the middle, lips pressed together and trembling, chin tucked.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_toby_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: amazed: hazel eyes huge and bright, brows very high, mouth wide open in delight and disbelief.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_toby_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a huge open laughing smile, cheeks lifted, eyes half closed with joy, one front tooth slightly crooked.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## Dorian (`char_ch3_dorian`)

Kapten pengawal berkuda; lurus dan bertanggung jawab.

### `neutral`

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_dorian_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan.

**Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 34-year-old cavalry guard captain, tall and broad-shouldered with a firm upright stance, short wheat-brown hair, light stubble, steady blue-grey eyes, a thin old scar across the chin. Wearing medium cavalry armour: a plain steel breastplate with a small sun emblem, one steel pauldron on the left shoulder, a mustard-yellow tabard with a wheat-coloured hem, brown leather sleeves and gloves, tan riding trousers, tall brown riding boots with steel knee guards. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #A8843C mustard, #9AA3AE steel, #6B4A30 leather, #C2AA7C tan, #8A6A42 wheat brown.
EXPRESSION: steady and dutiful, chin up, calm eyes.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `angry`

**Lampirkan:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_angry.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: righteous anger: brows down, blue-grey eyes burning, jaw clenched, mouth open in a barked order.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `sad`

**Lampirkan:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_sad.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: the weight of those he could not protect: eyes lowered, brows raised in the middle, jaw tight, lips closed.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `surprised`

**Lampirkan:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_surprised.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: alarmed: head lifted, eyes wide and alert, brows high, lips parted.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### `happy`

**Lampirkan:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

**Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_happy.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: an honest relieved smile, closed mouth, shoulders lowered, eyes softened.
Keep the eyes natural and equal in size, looking like the same person. No streaming tears, no comic symbols, no hands in the picture.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```
