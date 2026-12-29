"""Membuat empat lantai markas: scenes/castle/CastleFloor1.tscn sampai CastleFloor4.tscn.

Jalankan dari root proyek: python tools/build_castle.py
Sesudahnya: godot --headless --path . -s tools/build_prop_details.gd

Semua lantai memakai denah yang sama, supaya pemain selalu tahu di mana ia berada:
  aula tangga x -9..9 di tengah, sayap x 9..27 di kiri dan kanan (tiga ruangan utara, tiga ruangan selatan),
  lalu perluasan x 27..40. Lorong z -1,3..2,3 menyambung semuanya lurus.
Tangga bertumpuk: tangga naik di sebuah lantai selalu berada tepat di bawah lubang tangga lantai atasnya
(`UP` dan `DOWN`), dan lift berdiri di `LIFT_X` di semua lantai.

Isi ruangan ditulis di `KITS` dengan x relatif terhadap tengah ruangannya. Letak penghuninya ada di
`castle.json` (rekrutan), `npcs.json` (utusan), dan `ambient_npcs.json` (warga dan prajurit).
Nama ruangan tanpa fasilitas ada di `rooms` pada `castle.json`."""
import math
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_ch4_scenes import P, Scene, prop, xf  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "scenes/castle"
MAT = "res://assets/textures/mat_%s.tres"
HALL, WING, EXTRA = 9.0, 27.0, 40.0
ROOMS = (12.0, 18.0, 24.0)
STAIRS_X = 7.4
# Tangga yang dinaiki dan dituruni pemain: tinggi dan dalam satu undakan (landai, 29,5 derajat).
RISE, TREAD = 0.17, 0.3
UP_WIDTH, UP_STEPS, UP_HOLE = 1.9, 9, 1.85
DOWN_WIDTH, DOWN_DEPTH, DOWN_STEPS = 2.4, 1.4, 8
# Sejauh ini pemain sudah berada di atas undakan sebelum peta berganti.
UP_TRIGGER, DOWN_TRIGGER = 0.75, 0.75
LIFT_X, LIFT_Z = -3.75, -5.05
LIFT_FLAG = "ch5_deepanvil_cleared"

# Lantai: (x tangga naik, flag, tujuan) dan x lubang tangga turun. Lantai 1 turun ke ruang bawah tanah.
UP = {1: (-STAIRS_X, "castle_hq_obtained"), 2: (STAIRS_X, "castle_level_3"), 3: (-STAIRS_X, "castle_level_4")}
DOWN = {1: STAIRS_X, 2: -STAIRS_X, 3: STAIRS_X, 4: -STAIRS_X}


def shelf(dx):
    return ("Shelf", dx, -5.6)


def seats(table, dx, z, reach):
    """Meja dengan kursi di kiri dan kanannya."""
    return [(table, dx, z), ("Chair", dx - reach, z, 90), ("Chair", dx + reach, z, -90)]


def box(name, dx, y, z, size, material, solid=False):
    return ("box", name, dx, y, z, size, material, solid)


def rug(material, dx, z, w, d):
    return box("Rug", dx, 0.02, z, (w, 0.016, d), material)


def long_table(dx, z, width=1.7):
    """Meja panjang tanpa makanan, untuk peta dan rapat."""
    return [box("TableTop", dx, 0.48, z, (width, 0.08, 0.7), "planks", True),
            box("TableLeg", dx - width / 2 + 0.14, 0.22, z, (0.12, 0.44, 0.56), "wood"),
            box("TableLeg", dx + width / 2 - 0.14, 0.22, z, (0.12, 0.44, 0.56), "wood"),
            box("MapSheet", dx, 0.526, z, (width * 0.62, 0.012, 0.46), "cloth_cream")]


def banner(dx, material):
    return box("Banner", dx, 1.55, -5.93, (0.7, 1.3, 0.04), material)


def barracks(material):
    return [("Bed", -2.2, -4.7), ("Bed", -0.8, -4.7), ("Bed", 0.6, -4.7), ("ArmorStand", 2.1, -5.4),
            ("Crate", 2.35, -4.1), rug(material, 0, -2.6, 4.4, 1.6)]


def office(material):
    """Kantor utusan: warna kainnya menandai wilayahnya."""
    return [("DocumentDesk", 0, -4.0), shelf(-1.9), shelf(1.9), banner(0, material),
            ("Chair", -1.35, -4.0, 90), ("Chair", 1.35, -4.0, -90), rug(material, 0, -2.6, 4.4, 1.6)]


def bedroom(material):
    return [("Bed", -2.1, 4.85), ("Bed", 2.1, 4.85), ("Table", 0, 5.2), rug(material, 0, 3.6, 2.4, 1.4)]


def tea():
    return seats("TavernTable", 0, 4.7, 0.934) + [("Barrel", 2.4, 5.4), ("Sack", -2.4, 5.4)]


KITS = {
    # Lantai 1: kebutuhan sehari-hari dan pasukan.
    "infirmary": [("Bed", -2.2, -4.7), ("Bed", -0.9, -4.7), shelf(0.6), ("Bed", 2.2, -4.7), ("Stool", 1.3, -4.6)],
    "trading": [("DocumentDesk", 0, -4.0), shelf(-1.9), shelf(1.9), ("Crate", -2.3, -3.3), ("Crate", 2.3, -3.3),
                rug("cloth_red", 0, -2.6, 3, 1.6)],
    "kitchen": [("Hearth", -1.8, -5.5), ("Barrel", -0.35, -5.4), shelf(0.95), ("Sack", 2.35, -5.4),
                ("Sack", 2.4, -4.6), ("FeastTable", -1.8, -4.0), ("Barrel", 2.4, -3.6)],
    "woodshop": [("LogPile", -2.1, 4.8), ("Table", 0.2, 4.9), ("Crate", 2.3, 5.2), ("Crate", 2.3, 4.1),
                 ("Barrel", 1.4, 5.4)],
    "refugees": [("Bed", -2.1, 4.85), ("Bed", 2.1, 4.85), ("Table", 0, 5.2), ("Sack", -1.1, 5.4)],
    "stables": [("HorseBrown", -1.9, 4.0), ("HorseWhite", 1.9, 4.0), ("HayBale", -2.0, 5.5), ("HayBale", 2.0, 5.5),
                ("Barrel", 0, 5.4)],
    "barracks_west": barracks("cloth_cream"),
    "barracks_east": barracks("cloth_red"),
    "barracks_south": barracks("cloth_purple"),
    "armory": [("ArmorStand", -2.1, 5.0), ("ArmorStand", -0.6, 5.0), ("TrainingDummy", 0.95, 5.0),
               ("Crate", 2.3, 5.3), ("Crate", 2.3, 4.3)],
    "mess": seats("TavernTable", 0, 4.7, 0.934) + [("Barrel", 2.4, 5.4), ("Crate", -2.35, 5.3)],
    "guardroom": [("Table", -1.6, 4.9), ("Stool", -1.6, 4.3), ("ArmorStand", 1.3, 5.1), ("Barrel", 2.4, 5.4)],
    "dining": [("Hearth", 0, -5.5), shelf(-4.9), shelf(4.9), ("Barrel", -1.7, -5.4), ("Barrel", 1.7, -5.4)]
              + [part for x in (-3.8, 0, 3.8) for z in (-3.0, 4.2) for part in seats("TavernTable", x, z, 0.934)]
              + [rug("cloth_red", 0, 0.6, 10.4, 2.4)],
    "market": [("Stall", -4.2, -4.7), ("Stall", 0, -4.7), ("Well", 4.2, -4.6), rug("cloth_red", 0, -0.2, 9, 2.4),
               ("Crate", -5.6, 5.0), ("Sack", -4.7, 5.2), ("Barrel", 5.5, 5.1), ("Crate", 4.5, 5.0)],
    # Lantai 2: ilmu, peta, dan kabar, di kiri kanan Aula Utama.
    "runes": [("RuneStand", -1.8, -4.9), ("RuneStand", 1.8, -4.9), shelf(0), ("Table", 0, -4.3),
              rug("cloth_purple", 0, -2.6, 3, 1.6)],
    "sanctuary": [("Crystal", -2.1, -5.0), ("Crystal", 2.1, -5.0), ("RuneStand", 0, -4.9),
                  ("DocumentDesk", 1.9, -3.6)],
    "chapel": [box("AltarTop", 0, 0.8, -5.0, (1.9, 0.12, 0.8), "stone_brick", True),
               box("Altar", 0, 0.37, -5.0, (1.6, 0.74, 0.6), "stone_brick"),
               ("Torch", -1.5, -5.3), ("Torch", 1.5, -5.3), rug("cloth_red", 0, -3.0, 1.6, 2.6),
               box("Pew0", -1.9, 0.2, -3.2, (1.0, 0.4, 0.4), "planks", True),
               box("Pew1", 1.9, 0.2, -3.2, (1.0, 0.4, 0.4), "planks", True)],
    "strategy": [shelf(-1.95), ("DocumentDesk", -1.9, -3.7), ("ArmorStand", 2.2, -5.4)] + long_table(1.8, -4.1),
    "maps": long_table(0, -4.1) + [shelf(-1.8), shelf(1.8), rug("cloth_red", 0, -2.6, 3.2, 1.6)],
    "treasury": [("DocumentDesk", 0, -4.1), shelf(-1.7), ("Crate", 2.3, -5.2), ("Crate", 2.3, -4.2),
                 box("Coins0", 1.25, 0.2, -5.4, (0.34, 0.4, 0.3), "gold", True),
                 box("Coins1", 0.85, 0.12, -5.2, (0.34, 0.24, 0.3), "gold", True),
                 box("Coins2", 1.35, 0.12, -4.95, (0.34, 0.24, 0.3), "gold", True)],
    "courier": [("DocumentDesk", -0.8, 4.7), ("Crate", 2.3, 5.3), ("Sack", 1.4, 5.4), ("Shelf", -2.6, 4.8, 90)],
    "lounge": seats("TavernTable", 0, 4.7, 0.934) + [("Barrel", 2.4, 5.4)],
    "mist": [("Crystal", -1.9, 5.1), ("Crystal", 1.9, 5.1), ("RuneStand", 0, 5.3)],
    "scouts": [("Table", -1.6, 4.9), ("Barrel", 2.3, 5.3), ("Crate", 2.3, 4.2)],
    "monsters": seats("Table", 0, 5.0, 1.03) + [("Shelf", 2.6, 4.6, -90)],
    "reading": seats("Table", 0, 5.0, 1.03) + [("Shelf", -2.6, 4.6, 90)],
    "library": [shelf(x) for x in (-5.4, -3.7, -2.0, 2.0, 3.7, 5.4)] + seats("Table", -3.4, -3.0, 1.03)
               + seats("Table", 3.4, -3.0, 1.03) + seats("Table", -3.4, 4.6, 1.03) + seats("Table", 3.4, 4.6, 1.03)
               + [("DocumentDesk", 0, -4.4), rug("cloth_purple", 0, 4.2, 3, 2.2)],
    "guests": [("Hearth", 0, -5.5), ("Bed", -5.2, -4.7), ("Bed", 5.2, -4.7), shelf(-3.2), shelf(3.2),
               rug("cloth_red", 0, -3.2, 4, 2.4)] + seats("TavernTable", 0, -3.0, 0.934)
              + [("Bed", -5.0, 4.8), ("Bed", 5.0, 4.8)] + seats("Table", 0, 4.8, 1.03),
    # Lantai 3: para utusan aliansi.
    "office_west": office("cloth_cream"),
    "office_central": office("cloth_purple"),
    "office_east": office("cloth_red"),
    "office_south": office("gold"),
    "archive": [shelf(-1.95), shelf(-0.2), shelf(1.55), ("DocumentDesk", 1.5, -3.9), ("Crate", -2.3, -4.1)],
    "meeting": long_table(0, -4.0) + [("Chair", -1.2, -4.0, 90), ("Chair", 1.2, -4.0, -90),
                ("Chair", 0, -4.65), shelf(-2.0), shelf(2.0), rug("cloth_red", 0, -3.6, 4, 2.6)],
    "bedroom_west": bedroom("cloth_cream"),
    "bedroom_central": bedroom("cloth_purple"),
    "bedroom_east": bedroom("cloth_red"),
    "bedroom_south": bedroom("cloth_red"),
    "writing": [("DocumentDesk", -1.5, 4.8), ("DocumentDesk", 1.3, 4.8), ("Crate", 2.4, 5.4)],
    "tea": tea(),
    "dormitory": [("Bed", x, -4.7) for x in (-5.4, -3.8, -2.2, 2.2, 3.8, 5.4)] + [shelf(0), ("Table", 0, -4.4)]
                 + [rug("cloth_purple", 0, -1.0, 10, 2.4)] + [("Bed", x, 4.8) for x in (-5.0, 5.0)] + seats("TavernTable", 0, 4.4, 0.934),
    "flags": [banner(x, m) for x, m in ((-5.2, "cloth_cream"), (-3.7, "cloth_purple"), (-2.2, "cloth_red"),
                                        (2.2, "gold"), (3.7, "cloth_red"), (5.2, "cloth_purple"))]
             + [("FlagPatchwork", 0, -5.2), ("Torch", -1.4, -5.3), ("Torch", 1.4, -5.3),
                box("Pew0", -3.4, 0.2, -3.2, (1.6, 0.4, 0.4), "planks", True),
                box("Pew1", 3.4, 0.2, -3.2, (1.6, 0.4, 0.4), "planks", True),
                ("ArmorStand", -4.6, 4.8), ("ArmorStand", 4.4, 4.8), ("Table", 0, 4.8)],
    "alliance_table": long_table(0, 3.2, 3.2),
    # Lantai 4: tempat tinggal rombongan.
    "raiden": [("Bed", -2.1, -4.7), shelf(-0.4), ("DocumentDesk", 1.7, -4.9), ("Crate", 2.4, -3.8),
               rug("cloth_red", 0, -2.6, 3, 1.6)],
    "party": [("Bed", -2.2, -4.7), ("Bed", -0.75, -4.7), ("Bed", 0.7, -4.7), shelf(2.1),
              rug("cloth_purple", 0, -2.6, 3.4, 1.6)],
    "stars": [("RuneStand", 0, -5.0), ("Crystal", -2.1, -5.0), shelf(1.95), ("DocumentDesk", 1.9, -3.8),
              rug("cloth_purple", 0, -2.6, 3, 1.6)],
    "keepsakes": [("Table", -1.2, 4.9), ("ArmorStand", 1.4, 5.0), ("Crate", 2.4, 5.4), ("Sack", -2.4, 5.4)],
    "quiet": [("TrainingDummy", -1.4, 4.9), ("TrainingDummy", 1.4, 4.9)],
    "music": [("Stool", -1.2, -4.4), ("Stool", 0, -4.7), ("Stool", 1.2, -4.4), shelf(-1.95), shelf(1.95),
              rug("cloth_red", 0, -3.4, 4, 2.8)],
    "garden": [("Bush", -1.9, -5.1), ("Bush", 0, -5.2), ("Bush", 1.9, -5.1),
               box("Pew0", -1.9, 0.2, -3.2, (1.0, 0.4, 0.4), "planks", True)],
    "suite": [("Hearth", 0.2, -5.5), ("Bed", -2.1, -4.7), ("DocumentDesk", 2.1, -4.6), rug("cloth_red", 0, -2.6, 3, 1.6)],
    "painting": [("Table", -1.4, 4.9), ("Crate", 2.3, 5.2), ("Stool", -0.3, 4.9)],
    "tower": [("Stool", -1.4, 4.9), ("Stool", 1.4, 4.9), ("Barrel", 2.4, 5.4)],
}

# Ruangan: (isi, lantai ruangannya, tanda). Tanda `@nama` = `rooms`, `#nama` = area, selain itu fasilitas.
# Urutannya dari aula ke ujung sayap; utara dulu, lalu selatan.
FLOORS = {
    1: {
        "floor": "cobble",
        "left": ("left_wing", 0, [("infirmary", "planks", "Infirmary"), ("trading", "planks", "Trading Post"),
                                  ("kitchen", "stone_brick", "Supply Depot")],
                 [("woodshop", "planks", "@wood_shop"), ("refugees", "planks", "@refugee_room"),
                  ("stables", "dirt", "Stables")]),
        "right": ("right_wing", 0, [("barracks_west", "planks", "@barracks_west"),
                                    ("barracks_east", "planks", "@barracks_east"),
                                    ("barracks_south", "planks", "@barracks_south")],
                  [("armory", "stone_brick", "@armory"), ("mess", "planks", "@mess"),
                   ("guardroom", "stone_brick", "@guard_room")]),
        "west": ("first_floor", 1, "dining", "@dining_hall"),
        "east": ("first_floor", 2, "market", "@inner_market"),
    },
    2: {
        "floor": "cobble",
        "left": ("second_floor", 0, [("runes", "stone_brick", "Rune Sanctum"),
                                     ("sanctuary", "stone_brick", "Rune Sanctuary"), ("chapel", "planks", "Chapel")],
                 [("courier", "planks", "Courier Post"), ("lounge", "planks", "@lounge"),
                  ("mist", "stone_brick", "Mist Observatory")]),
        "right": ("second_floor", 0, [("strategy", "planks", "#cassian_room"), ("maps", "planks", "Cartography Room"),
                                      ("treasury", "stone_brick", "Treasury")],
                  [("scouts", "planks", "Scout Post"), ("monsters", "planks", "Monster Archive"),
                   ("reading", "planks", "@reading_room")]),
        "west": ("second_floor", 1, "library", "@library"),
        "east": ("second_floor", 2, "guests", "@guest_suite"),
    },
    3: {
        "floor": "stone_brick",
        "left": ("third_floor", 0, [("office_west", "planks", "@office_west"),
                                    ("office_central", "planks", "@office_central"),
                                    ("archive", "planks", "@treaty_archive")],
                 [("bedroom_west", "planks", "@bedroom_west"), ("bedroom_central", "planks", "@bedroom_central"),
                  ("writing", "planks", "@writing_room")]),
        "right": ("third_floor", 0, [("office_east", "planks", "@office_east"),
                                     ("office_south", "planks", "@office_south"),
                                     ("meeting", "planks", "@meeting_room")],
                  [("bedroom_east", "planks", "@bedroom_east"), ("bedroom_south", "planks", "@bedroom_south"),
                   ("tea", "planks", "@tea_room")]),
        "west": ("third_floor", 1, "dormitory", "@dormitory"),
        "east": ("third_floor", 2, "flags", "@flag_gallery"),
    },
    4: {
        "floor": "planks",
        "left": ("fourth_floor", 0, [("raiden", "stone_brick", "@raiden_room"), ("party", "stone_brick", "@party_room"),
                                     ("stars", "stone_brick", "@star_room")],
                 [("keepsakes", "stone_brick", "@keepsake_room"), ("lounge", "stone_brick", "@party_lounge"),
                  ("quiet", "stone_brick", "@quiet_room")]),
        "right": ("fourth_floor", 1, [("music", "stone_brick", "@music_room"), ("garden", "grass", "@indoor_garden"),
                                      ("suite", "stone_brick", "@grand_suite")],
                  [("painting", "stone_brick", "@painting_room"), ("tea", "stone_brick", "@upper_tea_room"),
                   ("tower", "stone_brick", "@lookout")]),
    },
}

# Benda yang bisa diperiksa: lantai -> (x, z, dialog). Jaraknya 1,5 unit dari tokoh mana pun.
INSPECT = {
    1: [(37.7, -3.3, "inspect_hq_inner_market")],
    2: [(-38.9, -4.9, "inspect_hq_library")],
    3: [(0, 1.9, "inspect_hq_alliance_table"), (-25.4, -3.0, "inspect_hq_treaty_archive"),
        (33.5, -4.2, "inspect_hq_flag_gallery")],
    4: [(-14.1, -3.2, "inspect_hq_raiden_bed"), (-24, -4.0, "inspect_hq_star_room"),
        (-13.2, 4.1, "inspect_hq_keepsakes"), (24, 3.9, "inspect_hq_lookout")],
}


class Castle(Scene):
    def __init__(self, number):
        super().__init__()
        self.number, self.count = number, 0

    def name(self, name):
        self.count += 1
        return f"{name}_{self.count}"

    def box(self, name, x, y, z, size, material, parent="Room"):
        mesh = self.sub("BoxMesh", self.name("Box"), material=self.res("Material", MAT % material),
                        size="Vector3(%g, %g, %g)" % size)
        self.node(f'[node name="{self.name(name)}" type="MeshInstance3D" parent="{parent}"]', transform=xf(x, y, z),
                  mesh=mesh)

    def shape(self, x, y, z, size, parent="Room"):
        shape = self.sub("BoxShape3D", self.name("Shape"), size="Vector3(%g, %g, %g)" % size)
        self.node(f'[node name="{self.name("Shape")}" type="CollisionShape3D" parent="{parent}"]',
                  transform=xf(x, y, z), shape=shape)

    def solid(self, name, x, y, z, size, material, parent="Room"):
        self.box(name, x, y, z, size, material, parent)
        self.shape(x, 1.5, z, (size[0], 3, size[2]), parent)

    def put(self, name, x, z, yaw=0, scale=1.0, parent="Props", y=0.0):
        prop(self, self.name(name), P + name + ".tscn", x, z, yaw, scale, parent, y)

    def light(self, x, parent="Room"):
        self.node(f'[node name="{self.name("RoomLight")}" type="OmniLight3D" parent="{parent}"]',
                  transform=xf(x, 2.5, 0.4), light_color="Color(1, 0.7843, 0.5412, 1)", light_energy=1.0,
                  omni_range=7, shadow_enabled="true")

    def sign(self, sign, x, y, z, width, parent="Room", small=False):
        """Papan nama: besar di dinding belakang, atau tulisan kecil di dinding rendah depan ruangan."""
        key, value = {"@": ("room_id", sign[1:]), "#": ("area_id", sign[1:])}.get(sign[0], ("facility_id", sign))
        extra = {"width": "%g" % (width / 0.0034), "autowrap_mode": 2} if small else {}
        if not small:
            self.box("SignBoard", x, y, z - 0.14, (width, 0.46, 0.08), "planks", parent)
        self.node(f'[node name="{self.name("Sign")}" type="Label3D" parent="{parent}"]', transform=xf(x, y, z),
                  pixel_size=0.0034 if small else 0.0055, modulate="Color(1, 0.94, 0.8, 1)",
                  outline_modulate="Color(0.12, 0.08, 0.06, 1)", font_size=48, outline_size=12, **extra,
                  script=self.res("Script", "res://scripts/world/CastleRoomSign.gd"), **{key: f'"{value}"'})

    def window(self, x, parent="Room"):
        self.box("Window", x, 1.85, -5.97, (0.7, 1.1, 0.08), "window_glow", parent)
        self.box("WindowBar", x, 1.85, -5.93, (0.07, 1.1, 0.06), "rock", parent)

    def furnish(self, kit, center, parent):
        for part in KITS[kit]:
            if part[0] == "box":
                _, name, dx, y, z, size, material, solid = part
                self.box(name, center + dx, y, z, size, material, parent)
                if solid:
                    self.shape(center + dx, 1, z, (size[0], 2, size[2]), parent)
            else:
                name, dx, z, *rest = part
                self.put(name, center + dx, z, rest[0] if rest else 0, parent=parent)

    def shell(self, x0, x1, parent, floor):
        """Lantai, dinding belakang, balok, dan ambang depan sepanjang x0..x1 (tanpa lubang)."""
        middle, width = (x0 + x1) / 2, x1 - x0
        self.box("Floor", middle, -0.1, 0, (width, 0.2, 12), floor, parent)
        self.box("WallBack", middle, 1.4, -6.1, (width, 2.8, 0.2), "stone_brick", parent)
        self.box("Beam", middle, 2.86, -6, (width, 0.2, 0.34), "wood", parent)
        self.box("Wainscot", middle, 0.45, -5.97, (width, 0.9, 0.06), "rock", parent)
        self.box("Sill", middle, 0.11, 6.1, (width, 0.22, 0.2), "rock", parent)

    def end_wall(self, x, parent):
        side = 1 if x > 0 else -1
        self.box("EndWall", x + 0.1 * side, 1.4, 0, (0.2, 2.8, 12.4), "stone_brick", parent)
        self.shape(x + 0.5 * side, 2, 0, (1, 4, 14), parent)

    def divider(self, x, parent="Room"):
        """Dinding antar bagian dengan bukaan setinggi lorong."""
        self.solid("Divider", x, 1.4, -3.45, (0.3, 2.8, 5.1), "stone_brick", parent)
        self.solid("Divider", x, 1.4, 3.95, (0.3, 2.8, 4.1), "stone_brick", parent)
        self.box("DividerBeam", x, 2.65, 0.5, (0.34, 0.3, 2.8), "wood", parent)

    def area(self, name, area_id, expansion, door_x):
        """Bagian yang terbuka menurut level kastil: `Open/Body` isinya, `Closed` reruntuhan di mulutnya."""
        side = 1 if door_x > 0 else -1
        self.node(f'[node name="{name}" type="Node3D" parent="."]',
                  script=self.res("Script", "res://scripts/world/CastleArea.gd"), area_id=f'"{area_id}"',
                  expansion=expansion)
        for part in ("Open", "Closed"):
            self.node(f'[node name="{part}" type="Node3D" parent="{name}"]')
            self.node(f'[node name="Body" type="StaticBody3D" parent="{name}/{part}"]')
        closed = f"{name}/Closed/Body"
        self.shape(door_x, 1.5, 0.5, (1.2, 3, 2.8), closed)
        self.box("Dark", door_x + 0.4 * side, 1.4, 0.5, (0.1, 2.8, 2.8), "black_hull", closed)
        for z, yaw, scale in ((-0.3, 0, 1.1), (0.6, 70, 1.3), (1.5, 140, 1.04)):
            self.put("Rock", door_x - 0.1 * side, z, yaw, scale, closed)
        self.put("Barricade", door_x - 0.9 * side, 0.5, 90, 0.9, closed)
        return f"{name}/Open/Body"


def wing(s, name, side, spec, floor, has_extra):
    area_id, expansion, north, south = spec
    body = s.area(name, area_id, expansion, HALL * side)
    s.shell(min(HALL * side, WING * side), max(HALL * side, WING * side), body, floor)
    if not has_extra:
        s.end_wall(WING * side, body)
    s.box("Runner", 18 * side, 0.008, 0.5, (17.4, 0.016, 1.5), "cloth_purple", body)
    for index, center in enumerate(ROOMS):
        x = center * side
        s.light(x, body)
        for dx in (-2.4, 2.4):
            s.window(x + dx, body)
        edge = (center + 3) * side
        if index < 2:
            s.box("Post", edge, 1.36, -5.9, (0.22, 2.72, 0.26), "rock", body)
            for z, depth, height in ((-3.68, 4.64, 1.5), (4.18, 3.64, 0.8)):
                s.box("RoomWall", edge, height / 2, z, (0.2, height, depth), "stone_brick", body)
                s.box("RoomWallCap", edge, height + 0.04, z, (0.28, 0.08, depth + 0.08), "planks", body)
                s.shape(edge, 1, z, (0.2, 2, depth), body)
        for (kit, material, sign), z, height in ((north[index], -1.3, 0.5), (south[index], 2.3, 0.95)):
            for dx in (-2.0, 2.0):
                s.box("RoomWall", x + dx, height / 2, z, (1.7, height, 0.2), "stone_brick", body)
                s.box("RoomWallCap", x + dx, height + 0.04, z, (1.78, 0.08, 0.28), "planks", body)
                s.shape(x + dx, 1, z, (1.7, 2, 0.2), body)
            if z < 0:
                s.box("RoomFloor", x, 0.006, -3.6, (5.7, 0.012, 4.6), material, body)
                s.sign(sign, x - 2.0, 0.27, -1.19, 1.62, body, small=True)
            else:
                s.box("RoomFloor", x, 0.006, 4.1, (5.7, 0.012, 3.6), material, body)
                s.sign(sign, x - 2.0, 0.62, 2.43, 1.62, body, small=True)
            s.furnish(kit, x, body)


def extra(s, name, side, spec, floor):
    area_id, expansion, kit, sign = spec
    body = s.area(name, area_id, expansion, WING * side)
    s.shell(min(WING * side, EXTRA * side), max(WING * side, EXTRA * side), body, floor)
    s.end_wall(EXTRA * side, body)
    center = (WING + EXTRA) / 2 * side
    for dx in (-3.2, 3.2):
        s.light(center + dx, body)
        s.window(center + dx * 1.3, body)
    s.sign(sign, center, 2.5, -5.65, 4.6, body)
    s.furnish(kit, center, body)


def stairs(s, number):
    """Tangga naik (lubang di dinding belakang) dan turun (lubang di lantai), beserta papan arahnya.
    Pemain berjalan masuk ke undakannya, lalu `MapExit` di atasnya langsung memindahkannya."""
    if number in UP:
        x, flag = UP[number]
        s.put("StairsUp", x, -6)
        s.box("WallOverStairs", x, (2.8 + UP_HOLE) / 2, -6.1, (UP_WIDTH, 2.8 - UP_HOLE, 0.2), "stone_brick")
        step_exit(s, "StairsUpExit", x, -6, (0, 1.0, -UP_TRIGGER - 0.6), (UP_WIDTH, 2.6, 1.2),
                  f"CastleFloor{number + 1}", "from_down", flag)
        if number > 1:
            barricade(s, "StairsUpBlocked", x, -5.0, flag)
        s.sign(f"@to_floor_{number + 1}", x, 2.5, -5.65, 2.3)
    x = DOWN[number]
    # Turunnya selalu ke arah dinding samping, jadi mulutnya menghadap ke tengah aula.
    side = 1 if x > 0 else -1
    s.put("StairsDown" if side > 0 else "StairsDownLeft", x, -6)
    target, flag = (f"CastleFloor{number - 1}", "") if number > 1 else ("CastleBasement", "castle_level_3")
    length = DOWN_WIDTH - DOWN_TRIGGER
    step_exit(s, "StairsDownExit", x, -6, (side * DOWN_TRIGGER / 2, 0, DOWN_DEPTH / 2), (length, 3, DOWN_DEPTH),
              target, "from_up", flag)
    if flag:
        barricade(s, "StairsDownBlocked", x - side * (DOWN_WIDTH / 2 + 0.4), -4.9, flag, yaw=90)
    s.sign(f"@to_floor_{number - 1}" if number > 1 else "@to_basement", x, 2.5, -5.65, 2.3)


def step_exit(s, name, x, z, offset, size, target, spawn, flag):
    extra_values = {"required_flag": f'"{flag}"'} if flag else {}
    s.node(f'[node name="{name}" type="Area3D" parent="Story"]', transform=xf(x, 0, z), collision_layer=0,
           monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
           target_scene_path=f'"res://scenes/castle/{target}.tscn"', spawn_id=f'"{spawn}"', **extra_values)
    s.shape(*offset, size, f"Story/{name}")


class Stairs(Scene):
    """Prop tangga beserta bidang miring yang diinjak pemain."""

    def __init__(self, name, note):
        super().__init__()
        self.count = 0
        for tone, color in (("Tread", "0.66, 0.62, 0.56"), ("Riser", "0.4, 0.37, 0.36"), ("Dark", "0.05, 0.04, 0.05")):
            setattr(self, tone.lower(), self.sub("StandardMaterial3D", tone, albedo_color=f"Color({color}, 1)",
                                                 roughness=0.95))
        self.node(f'[node name="{name}" type="StaticBody3D"]', editor_description=f'"{note}"')

    def mesh(self, name, style, x, y, z, size, material=None):
        """Mesh berdetail (`assets/meshes/detail/`), atau kotak polos bila `style` kosong."""
        self.count += 1
        extra_values = {}
        if style:
            stem = "_".join([style] + [str(round(v * 1000)) for v in size])
            mesh = self.res("ArrayMesh", f"res://assets/meshes/detail/{stem}.res")
            if material:
                extra_values["surface_material_override/0"] = material
        else:
            mesh = self.sub("BoxMesh", f"Box_{self.count}", material=material, size="Vector3(%g, %g, %g)" % size)
        self.node(f'[node name="{name}{self.count}" type="MeshInstance3D" parent="."]', transform=xf(x, y, z), mesh=mesh,
                  **extra_values)

    def solid(self, x, y, z, size, transform=None):
        self.count += 1
        shape = self.sub("BoxShape3D", f"Shape_{self.count}", size="Vector3(%g, %g, %g)" % size)
        self.node(f'[node name="Shape{self.count}" type="CollisionShape3D" parent="."]',
                  transform=transform or xf(x, y, z), shape=shape)

    def glow(self, x, y, z, energy, reach):
        self.node('[node name="Glow" type="OmniLight3D" parent="."]', transform=xf(x, y, z),
                  light_color="Color(1, 0.8, 0.56, 1)", light_energy=energy, omni_range=reach)

    def save(self, name):
        path = ROOT / f"scenes/world/props/{name}.tscn"
        path.write_text(self.text(), encoding="utf-8", newline="\n")
        print(path.name)


def write_stairs_up():
    s = Stairs("StairsUp", f"Tangga naik di balik lubang dinding selebar {UP_WIDTH} dan setinggi {UP_HOLE}, dibuat "
               "tools/build_castle.py. Titik nolnya di muka dinding; dinding dan tabrakan peta harus dilubangi di sana.")
    red = s.res("Material", MAT % "cloth_red")
    depth, height = UP_STEPS * TREAD, UP_STEPS * RISE
    for step in range(UP_STEPS):
        top, front = (step + 1) * RISE, -step * TREAD
        s.mesh("Riser", "chamfer", 0, (top - 0.04) / 2, front - TREAD / 2 - 0.02, (UP_WIDTH, round(top - 0.04, 3), TREAD),
               s.riser)
        s.mesh("Tread", "chamfer", 0, top - 0.02, front - TREAD / 2, (UP_WIDTH, 0.05, TREAD + 0.04), s.tread)
        s.mesh("Runner", "", 0, top + 0.012, front - TREAD / 2, (1.0, 0.016, TREAD + 0.05), red)
        s.mesh("RunnerFront", "", 0, top - RISE / 2, front + 0.03, (1.0, RISE, 0.016), red)
    edge = UP_WIDTH / 2
    for side in (-1, 1):
        s.mesh("Side", "masonry", side * (edge + 0.06), 1.4, -depth / 2 - 0.13, (0.12, 2.8, depth))
        s.mesh("Jamb", "beam", side * (edge + 0.06), 0.94, 0.02, (0.14, 1.88, 0.16))
        s.solid(side * (edge + 0.25), 1.5, -depth / 2, (0.5, 3, depth))
    s.mesh("Lintel", "beam", 0, 1.92, 0.03, (UP_WIDTH + 0.4, 0.16, 0.2))
    s.mesh("Back", "", 0, 1.6, -depth - 0.06, (UP_WIDTH + 0.24, 3.2, 0.12), s.dark)
    s.mesh("Roof", "", 0, 2.84, -depth / 2 - 0.2, (UP_WIDTH + 0.24, 0.04, depth - 0.1), s.dark)
    s.solid(0, 1.5, -depth - 0.25, (UP_WIDTH + 1, 5, 0.5))
    # Bidang miring setebal 0,2 yang permukaannya lewat ujung semua undakan.
    slope = math.atan2(height, depth)
    length = math.hypot(height, depth)
    cos, sin = math.cos(slope), math.sin(slope)
    # Digeser setengah undakan ke depan supaya telapak kaki berada di papannya, bukan terbenam.
    y, z = height / 2 - 0.1 * cos, -depth / 2 - 0.1 * sin + TREAD / 2
    s.solid(0, 0, 0, (UP_WIDTH, 0.2, round(length, 3)),
            f"Transform3D(1, 0, 0, 0, {cos:.5f}, {-sin:.5f}, 0, {sin:.5f}, {cos:.5f}, 0, {y:.4f}, {z:.4f})")
    s.glow(0, 1.75, -0.7, 0.9, 2.8)
    s.save("StairsUp")


def write_stairs_down(name, side):
    """Undakan turun ke arah `side` (1 = kanan). Mulutnya di sisi seberangnya, tanpa pagar."""
    s = Stairs(name, f"Tangga turun ke {'kanan' if side > 0 else 'kiri'} di lubang lantai {DOWN_WIDTH} x {DOWN_DEPTH} yang "
               "menempel di dinding, dibuat tools/build_castle.py. Titik nolnya di muka dinding; lantai dan tabrakan "
               "peta harus dilubangi di sana.")
    red = s.res("Material", MAT % "cloth_red")
    middle, half, bottom = DOWN_DEPTH / 2, DOWN_WIDTH / 2, DOWN_STEPS * RISE
    for step in range(DOWN_STEPS):
        x = side * (-half + (step + 0.5) * TREAD)
        y = -(step + 1) * RISE + 0.03
        s.mesh("Step", "chamfer", x, y - 0.03, middle, (TREAD + 0.04, 0.06, DOWN_DEPTH), s.tread)
        s.mesh("Riser", "chamfer", x - side * TREAD / 2, y + RISE / 2, middle, (0.03, RISE, DOWN_DEPTH), s.riser)
        s.mesh("Runner", "", x, y + 0.01, middle - 0.03, (TREAD + 0.02, 0.016, 0.8), red)
    s.mesh("PitBack", "masonry", 0, -bottom / 2, -0.05, (DOWN_WIDTH + 0.2, bottom, 0.1))
    s.mesh("PitEnd", "masonry", side * (half + 0.05), -bottom / 2, middle, (0.1, bottom, DOWN_DEPTH))
    s.mesh("Under", "", 0, -bottom - 0.05, middle, (DOWN_WIDTH + 0.2, 0.04, DOWN_DEPTH + 0.1), s.dark)
    s.mesh("CurbEnd", "beam", side * (half + 0.05), 0.05, middle, (0.12, 0.1, DOWN_DEPTH))
    s.mesh("CurbFront", "beam", side * 0.1, 0.05, DOWN_DEPTH + 0.04, (DOWN_WIDTH - 0.2, 0.1, 0.1))
    s.mesh("Rail", "beam", side * 0.05, 0.46, DOWN_DEPTH + 0.05, (DOWN_WIDTH, 0.08, 0.08))
    for x in (-half + 0.05, 0.0, half + 0.05):
        s.mesh("Newel", "beam", side * x, 0.25, DOWN_DEPTH + 0.05, (0.12, 0.5, 0.12))
    s.solid(side * 0.03, 0.2, DOWN_DEPTH + 0.05, (DOWN_WIDTH, 2.8, 0.1))
    s.solid(side * (half + 0.15), 0.2, middle, (0.3, 2.8, DOWN_DEPTH))
    slope = math.atan2(RISE, TREAD) * side
    cos, sin = math.cos(slope), math.sin(slope)
    s.solid(0, 0, 0, (round(math.hypot(DOWN_WIDTH, bottom), 3), 0.2, DOWN_DEPTH),
            f"Transform3D({cos:.5f}, {sin:.5f}, 0, {-sin:.5f}, {cos:.5f}, 0, 0, 0, 1, "
            f"{-0.1 * sin:.4f}, {-bottom / 2 - 0.1 * cos:.4f}, {middle})")
    s.glow(side * 0.1, 0.35, 0.8, 0.7, 2.1)
    s.save(name)


def door(s, name, x, z, target, spawn, prompt, flag=""):
    extra_values = {"required_flag": f'"{flag}"'} if flag else {}
    s.node(f'[node name="{name}" parent="Story" instance='
           f'{s.res("PackedScene", "res://scenes/world/DoorPortal3D.tscn")}]', transform=xf(x, 0, z),
           target_scene_path=f'"res://scenes/castle/{target}.tscn"', spawn_id=f'"{spawn}"',
           prompt_key=f'"{prompt}"', **extra_values)


def barricade(s, name, x, z, flag, parent="Props", yaw=0):
    s.node(f'[node name="{name}" parent="{parent}" instance={s.res("PackedScene", P + "Barricade.tscn")}]',
           transform=xf(x, 0, z, yaw, 0.8), script=s.res("Script", "res://scripts/world/FlagBarrier.gd"),
           blocked_by_flag=f'"{flag}"')


def lift(s):
    s.node('[node name="GimbleLift" type="StaticBody3D" parent="."]', transform=xf(LIFT_X, 0, LIFT_Z),
           script=s.res("Script", "res://scripts/world/FlagBarrier.gd"), required_flag=f'"{LIFT_FLAG}"')
    prop(s, "Lift", P + "ChainLift.tscn", 0, 0, scale=0.75, parent="GimbleLift")
    s.node(f'[node name="Use" parent="GimbleLift" instance='
           f'{s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(0, 0, 0.9),
           script=s.res("Script", "res://scripts/world/CastleLift.gd"), prompt_key='"lift"',
           required_flag=f'"{LIFT_FLAG}"')


def doorway(s, name, x, width, target, spawn="", flag=""):
    """Pintu kayu di dinding belakang dengan bingkai batu; selebar 1,6 unit atau lebih berdaun dua."""
    s.box("Door" + name, x, 0.95, -5.93, (width, 1.9, 0.1), "planks")
    for dx in (-width / 2 - 0.12, width / 2 + 0.12):
        s.box("Jamb", x + dx, 0.97, -5.9, (0.22, 1.94, 0.24), "rock")
    s.box("Lintel", x, 2.05, -5.9, (width + 0.5, 0.22, 0.28), "rock")
    door(s, name + "Door", x, -5.8, target, spawn, "enter", flag)


def hall(s, number, floor):
    """Aula tangga. Bagian tengahnya berbeda di tiap lantai."""
    hole = DOWN[number]
    left, right = hole - DOWN_WIDTH / 2, hole + DOWN_WIDTH / 2
    for x0, x1, z0 in ((-HALL, left, -6), (left, right, DOWN_DEPTH - 6), (right, HALL, -6)):
        s.box("Floor", (x0 + x1) / 2, -0.1, (z0 + 6) / 2, (x1 - x0, 0.2, 6 - z0), floor)
    gap = UP.get(number, (None,))[0]
    walls = [(-HALL, HALL)] if gap is None else [(-HALL, gap - UP_WIDTH / 2), (gap + UP_WIDTH / 2, HALL)]
    for x0, x1 in walls:
        s.box("WallBack", (x0 + x1) / 2, 1.4, -6.1, (x1 - x0, 2.8, 0.2), "stone_brick")
        s.box("Wainscot", (x0 + x1) / 2, 0.45, -5.97, (x1 - x0, 0.9, 0.06), "rock")
    s.box("Beam", 0, 2.86, -6, (18, 0.2, 0.34), "wood")
    for x in (-5.65, -1.95, 1.95, 5.65):
        s.box("Post", x, 1.36, -5.9, (0.22, 2.72, 0.26), "rock")
    for x in (-5.65, 5.65):
        for z in (-3.2, 4.4):
            s.box("Pillar", x, 1.4, z, (0.5, 2.8, 0.5), "rock")
            s.shape(x, 1.5, z, (0.55, 3, 0.55))
    for x in (-6, 0, 6):
        s.light(x)
    for x in (-HALL, HALL):
        s.divider(x)
    if number > 1:
        s.box("Sill", 0, 0.11, 6.1, (18, 0.22, 0.2), "rock")
    s.box("RugInner", 0, 0.012, 1, (2.3, 0.016, 8.6), "cloth_purple")
    s.box("Rug", 0, 0.008, 1, (2.8, 0.016, 9), "cloth_red")
    stairs(s, number)
    lift(s)
    {1: entrance, 2: main_hall, 3: alliance_hall, 4: upper_lounge}[number](s)


def entrance(s):
    for x in (-4.95, 4.95):
        s.box("Sill", x, 0.11, 6.1, (8.1, 0.22, 0.2), "rock")
    s.box("Threshold", 0, -0.1, 6.4, (1.8, 0.2, 0.6), "cobble")
    s.window(0)
    s.window(3.8)
    s.put("Torch", -1.3, -5.3)
    s.put("Torch", 1.3, -5.3)
    s.put("Crate", 7.8, 5.1, 10)
    s.put("Sack", 6.9, 5.2)
    s.put("Barrel", -7.9, 5.1)
    s.node('[node name="ExitDoor" type="Area3D" parent="Story"]', transform=xf(0, 0, 6.25), collision_layer=0,
           monitorable="false", script=s.res("Script", "res://scripts/world/MapExit.gd"),
           target_scene_path='"res://scenes/world/chapter3/AethelCrownGate.tscn"', spawn_id='"from_castle"')
    s.shape(0, 1, 0, (1.6, 2, 0.5), "Story/ExitDoor")


def main_hall(s):
    """Aula Utama: pintu besar ke Balairung di tengah. Tidak ada pemicu cerita di sini."""
    doorway(s, "EventHall", 0, 1.8, "CastleEventHall", "entry")
    s.sign("#event_hall", 0, 2.5, -5.65, 2.8)
    s.put("Torch", -1.55, -5.3)
    s.put("Torch", 1.55, -5.3)
    s.box("PlaqueBoard", 3.8, 1.3, -5.9, (1.3, 0.9, 0.1), "gold")
    s.node(f'[node name="Plaque" parent="Story" instance='
           f'{s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(3.8, 0, -5.4),
           script=s.res("Script", "res://scripts/world/CastlePlaque.gd"), prompt_key='"read"')
    s.put("TavernTable", 2.9, -0.9, scale=1.15)
    s.put("ManifestPapers", 2.9, -0.9, y=-0.045)
    s.put("Crate", 7.8, 5.1, 10)
    s.put("Sack", 6.9, 5.2)
    s.put("Barrel", -7.9, 5.1)
    s.node('[node name="EventHallHint" type="Node" parent="."]',
           script=s.res("Script", "res://scripts/world/CastleEventHint.gd"))
    # Ruang kerja Cassian, di balik kamar strategi.
    doorway(s, "Cassian", ROOMS[0], 1.0, "CastleCassianRoom", "", "castle_level_2")


def alliance_hall(s):
    s.window(3.8)
    for x, material in ((-1.35, "cloth_cream"), (-0.45, "cloth_purple"), (0.45, "cloth_red"), (1.35, "gold")):
        s.box("Banner", x, 1.13, -5.93, (0.7, 1.1, 0.04), material)
    # Rendah, supaya terbaca juga dari tengah aula (kamera memotong di atas sekitar 2 unit).
    s.sign("@alliance_hall", 0, 1.98, -5.65, 3.4)
    s.furnish("alliance_table", 0, "Room")
    for x in (-1.1, 0, 1.1):
        s.put("Chair", x, 2.6)
    s.put("Chair", -2.05, 3.2, 90)
    s.put("Chair", 2.05, 3.2, -90)
    s.put("Barrel", 8.1, 5.2)
    s.put("Crate", -8.0, 5.1)


def upper_lounge(s):
    s.window(3.8)
    s.window(6.9)
    s.put("Hearth", 0, -5.5)
    s.sign("@upper_lounge", 0, 2.5, -5.0, 3.0)
    s.put("TavernTable", 0, 3.6)
    s.put("Chair", -0.934, 3.6, 90)
    s.put("Chair", 0.934, 3.6, -90)
    s.put("Shelf", 7.4, -5.6)
    s.put("Barrel", 8.1, 5.2)


def build(number):
    spec = FLOORS[number]
    s = Castle(number)
    s.node(f'[node name="CastleFloor{number}" instance={s.res("PackedScene", "res://scenes/world/FieldBase.tscn")}]',
           map_id=f'"castle_floor_{number}"')
    s.node('[node name="Player" parent="."]', transform=xf(0, 0, 4.9 if number == 1 else 0.6), facing=4)
    s.node('[node name="WorldEnvironment" type="WorldEnvironment" parent="."]',
           script=s.res("Script", "res://scripts/world/HD2DWorldEnvironment.gd"),
           background_color="Color(0.0392, 0.0314, 0.0275, 1)", ambient_color="Color(0.8, 0.79, 0.8, 1)",
           ambient_energy=0.5, fog_color="Color(0.7, 0.67, 0.64, 1)", fog_density=0.008, glow_intensity=0.6)
    s.node('[node name="Sun" type="DirectionalLight3D" parent="."]',
           transform="Transform3D(0.9063, -0.3584, 0.224, 0, 0.5299, 0.848, -0.4226, -0.7686, 0.4803, 0, 8, 0)",
           light_color="Color(1, 0.8863, 0.7216, 1)", light_energy=0.4, shadow_enabled="true", shadow_blur=1.5,
           directional_shadow_mode=2, directional_shadow_max_distance="60.0")
    s.node('[node name="Room" type="StaticBody3D" parent="."]')
    for name in ("Props", "Actors", "Story"):
        s.node(f'[node name="{name}" type="Node3D" parent="."]')
    # Lantai berlubang di tangga turun, dan dinding belakang berlubang di tangga naik.
    hole = DOWN[number]
    left, right = hole - DOWN_WIDTH / 2, hole + DOWN_WIDTH / 2
    s.shape(0, -0.5, (DOWN_DEPTH - 6 + 10) / 2, (84, 1, 16 - DOWN_DEPTH))
    for x0, x1 in ((-42, left), (right, 42)):
        s.shape((x0 + x1) / 2, -0.5, (DOWN_DEPTH - 16) / 2, (x1 - x0, 1, 4 + DOWN_DEPTH))
    gap = UP.get(number, (None,))[0]
    for x0, x1 in [(-41, 41)] if gap is None else [(-41, gap - UP_WIDTH / 2), (gap + UP_WIDTH / 2, 41)]:
        s.shape((x0 + x1) / 2, 2, -6.5, (x1 - x0, 4, 1))
    if number == 1:
        for x in (-21.0, 21.0):
            s.shape(x, 2, 6.5, (40.2, 4, 1))
        s.shape(0, 2, 7.2, (2, 4, 1))
    else:
        s.shape(0, 2, 6.5, (82, 4, 1))
    floor = spec["floor"]
    hall(s, number, floor)
    wing(s, "LeftWing", -1, spec["left"], floor, "west" in spec)
    wing(s, "RightWing", 1, spec["right"], floor, "east" in spec)
    for name, key, side in (("WestExtra", "west", -1), ("EastExtra", "east", 1)):
        if key in spec:
            s.divider(WING * side)
            extra(s, name, side, spec[key], floor)
    for index, (x, z, dialogue_id) in enumerate(INSPECT[number]):
        s.node(f'[node name="Inspect{index + 1}" parent="Story" instance='
               f'{s.res("PackedScene", "res://scenes/world/Inspectable.tscn")}]', transform=xf(x, 0, z),
               dialogue_id=f'"{dialogue_id}"')
    # Lantai dua berbagi nomor lantai dengan Balairung dan ruang Cassian, jadi areanya disebut satu per satu.
    for area_id in ("main_hall", "second_floor") if number == 2 else ("",):
        limit = {"area_id": f'"{area_id}"'} if area_id else {"floor_number": number}
        for kind, script in (("Residents", "CastleResidentSpawner"), ("Roamers", "CastleRoamerSpawner")):
            s.node(f'[node name="{s.name(kind)}" type="Node3D" parent="."]',
                   script=s.res("Script", f"res://scripts/world/{script}.gd"), **limit)
    s.node('[node name="DialogueFacing" type="Node" parent="Story" node_paths=PackedStringArray("player")]',
           script=s.res("Script", "res://scripts/world/DialogueFacing.gd"), player='NodePath("../../Player")')
    (OUT / f"CastleFloor{number}.tscn").write_text(s.text(), encoding="utf-8", newline="\n")
    print(f"CastleFloor{number}.tscn")


if __name__ == "__main__":
    write_stairs_up()
    write_stairs_down("StairsDown", 1)
    write_stairs_down("StairsDownLeft", -1)
    for floor_number in FLOORS:
        build(floor_number)
