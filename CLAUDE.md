# Project Architecture & Rules: Suikoden-Style HD-2D JRPG (Godot 4)

## 1. Project Overview
- **Engine:** Godot 4.x (Forward+ Renderer untuk mendukung efek HD-2D: Depth of Field, Dynamic Shadows, Volumetric Fog, dan Bloom).
- **Genre:** Classic Turn-Based JRPG (2.5D / HD-2D Isometric ala Suikoden II Remaster).
- **Core Mechanics:** 
  - 6-Character Party Turn-Based Combat (3 Front Row, 3 Back Row) dengan Weapon Range (`S`, `M`, `L`) dan Unite Attacks.
  - True Rune & Magic Slot System (Head, Right Hand, Left Hand) dengan sistem Spell Charges (Level 1-4 MP).
  - 108-Star Recruitment & Castle HQ Progression System.

## 2. Visual & Resolution Standards
- **Base Viewport:** 1920x1080 (Stretch Mode: `canvas_items`, Aspect: `expand`).
- **World Space:** 3D Environment (`Node3D`) menggunakan kamera perspektif (`Camera3D`, FOV 35, sudut kemiringan -35 derajat) dengan `Sprite3D` untuk karakter dan objek 2D.
- **Character Sprites:** Pixel-art HD 128x128 px (`Texture Filter: Nearest` pada material `Sprite3D`, `Billboard: Disabled` atau `Y-Billboard`, `Alpha Cut: Discard`).
- **Dialogue Portraits:** 512x512 px ilustrasi anime cel-shaded dengan dukungan variasi emosi (`neutral`, `angry`, `sad`, `surprised`, `happy`).

## 3. Directory Structure
```text
res://
├── assets/
│   ├── audio/          # BGM (.ogg) & SFX (.wav)
│   ├── portraits/      # Potret dialog karakter (format: {char_id}_{emotion}.png)
│   ├── sprites/        # Sprite sheet karakter & musuh (format: {char_id}_sheet.png)
│   └── textures/       # Tekstur lantai, dinding, dan environment HD-2D
├── data/
│   └── json/           # Database murni game (characters.json, runes.json, dialogue.json, items.json)
├── scenes/
│   ├── battle/         # BattleArena.tscn, BattleUnit.tscn
│   ├── castle/         # CastleHQ.tscn & ruangan fasilitas
│   ├── ui/             # DialogueBox.tscn, PartyMenu.tscn, BattleHUD.tscn
│   └── world/          # Peta kota, dungeon, dan world map
└── scripts/
    ├── autoload/       # Singleton: GameState.gd, DataManager.gd, AudioManager.gd, EventBus.gd
    ├── battle/         # TurnManager.gd, DamageCalculator.gd, UniteSystem.gd
    └── world/          # PlayerController3D.gd, NPCInteractable.gd