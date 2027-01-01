"""Membentuk jalur layar dungeon Chapter 4, 5, dan 6.

`cliff_path()` menyusun tiap layar sebagai satu ruang lurus barat-timur. `bend()` memotong ruang itu di beberapa
X yang kosong, meletakkan potongannya di tempat baru, lalu menyambungnya dengan lorong selebar 4 unit. Bentuk tiap
sambungan dipilih dari `SHAPES`, dan susunannya tidak pernah sama di satu dungeon:
- `step`: lorong tegak; ruang berikutnya di kanan atas atau kanan bawah.
- `dogleg`: lorong tegak, mendatar, lalu tegak lagi ke arah yang sama.
- `hump`: naik (atau turun), mendatar, lalu kembali, mengitari dinding.
- `stack`: ruang berikutnya tepat di atas atau di bawah ruang ini, dicapai lewat lorong yang berbalik arah.
- `ring`: lorong bercabang dua mengelilingi pulau batu, lalu menyatu lagi.
Isi tiap potongan ikut bergeser utuh, jadi teka-teki, bos, dan pintu tetap ditulis dalam koordinat ruang lurus.
Tanah, jalan, pagar, tebing, dan batas kamera dibuat ulang mengikuti bentuk barunya; peti dipindah ke ceruk buntu
bila tidak ada penghalang di antaranya.

`spawns` di `maps.json` harus dilewatkan `map_spawns()` dengan `Plan` yang sama.
"""
import math
import random
import re

CORRIDOR = 4.0          # lebar lorong tegak
ENTRY_ROAD = 14.0       # jalan dan daratan yang masih terlihat di luar pintu selatan
POCKET = 4.6            # dalamnya ceruk buntu di atas dinding utara ruang
ENTRY_LENGTH = 5.0      # lorong masuk selatan, dari tepi selatan ruang pertama sampai pintunya
ENTRY_STEP = 4.0        # jarak titik masuk dari ujung lorong itu
ENTRY_VERGE = 1.6       # daratan di kiri dan kanan lorong masuk
BASE_DEPTH = 14.0       # daratan di belakang dinding utara
SIDE_DEPTH = 8.0        # daratan di luar tepi barat dan timur
WATER_Y = -0.5
APART = 3.0             # jarak terdekat dua bagian jalur yang tidak bersambungan
SHAPES = ("step", "dogleg", "hump", "stack", "ring")
MAX_WIDTH, MAX_DEPTH = 86.0, 52.0
# Titik simpan di dalam dungeon: (letak di ruang lurus, letak di peta). Letaknya di peta tidak boleh berubah, karena
# simpanan pemain mencatat posisinya.
ANCHORS = {"ForestBeacon1": ((3.4, -2.6), (5.4, -24.6)), "HillBeacon1": ((3.4, -2.6), (5.4, 0.3)), "CoastBeacon1": ((3.4, -2.6), (5.4, -1.6))}
# Bentuk yang sudah dipakai: per tema (tidak boleh terulang) dan seluruhnya (dihindari).
USED = {}
ROAD = 0.5
MIN_ROOM, MIN_END = 6.5, 6.0

# Ukuran potongan dari mesh-nya: sepanjang garis (dari, sampai), ke dalam, ke luar, tinggi, geseran ke luar.
PIECES = {
    "CaveRock.tscn": (-2.36, 2.84, 2.1, 1.97, 3.7, 2.0),
    "Cliff.tscn": (-3.83, 4.18, 2.53, 1.89, 4.8, 2.6),
    "StoneWall.tscn": (-2.0, 2.0, 0.48, 0.48, 2.6, 0.4),
    "GlassWall.tscn": (-1.0, 1.0, 0.25, 0.25, 2.75, 0.3),
    "Bush.tscn": (-0.9, 0.97, 0.7, 0.7, 0.75, 0.6),
}
# Jarak antarpotongan dinding yang tidak boleh bertumpuk; selain ini 1,6 unit.
SPACING = {"GlassWall.tscn": 2.0}
# Benda di belakang dinding: jangkauannya (sudah termasuk skala 1,2), tinggi, jarak dari jalan, jarak antarbenda.
BACKDROPS = {"CaveCliff.tscn": (5.8, 5.8, 5.9, 3.6), "Pine.tscn": (2.0, 5.2, 2.4, 2.4), "Tree.tscn": (2.4, 4.9, 2.6, 2.6)}
# Setengah lebar benda yang lebih besar dari 1 unit, supaya potongannya tidak membelahnya.
WIDE = {"AncientTree": 5.6, "WatchTower": 2.0, "Tent": 1.8, "FallenLog": 1.9, "FortTower": 0.5, "ShipFrame": 4.0, "TunnelMouth": 4.4,
        "MineEntrance": 4.4, "TunnelArch": 2.4, "StoneDoorway": 2.2, "FarmCart": 1.8, "CollapsedTunnel": 2.6, "Bed": 1.5,
        "CanalBridge": 2.4, "DocumentDesk": 1.3, "TrailGate": 1.8, "CannonBarrel": 2.6, "PrisonCell": 2.8}
WIDE_NAMES = {"Belt": 2.5, "Pool": 1.8, "Pit": 1.7, "Lift": 1.7, "Lava": 1.5, "Bed": 1.5, "Channel": 2.4, "Flood": 2.3, "Post": 1.0,
              "Tunnel": 1.3, "Scale": 1.6, "Statue": 1.6}
# Bagian yang harus tetap satu ruang: teka-teki yang dilihat sekaligus dan yang memakai waktu.
KEEP = {"SevenTowers2": (-3.2, 11.2), "SevenTowers4": (-5.2, 13.2), "SealedGranary5": (-11.4, 9.6), "DriftwoodDam5": (-9.6, 7.4),
        "WillowRoots5": (-10.9, 5.8), "CoralShipyard5": (-12.4, 10.2), "RavenFortress5": (-14.0, 9.2),
        "InnerWorkshop5": (-7.8, 4.6), "InnerWorkshop6": (3.4, 10.6),
        "ForestBeacon4": (-8.4, 6.4), "HillBeacon4": (-8.4, 6.4), "CoastBeacon4": (-8.4, 6.4),
        "LowerCanal5": (-9.2, 6.4), "LowerCanal6": (2.0, 10.6)}


# Isi lorong masuk selatan: jaraknya dari ujung lorong.
SOUTH_PARTS = {"SouthExit": 0.6, "SouthBar": 0.1, "SouthBarLocked": 1.3}


def tidy(value):
    return int(value) if float(value).is_integer() else round(value, 3)


def overlaps(a, b, grow=0.0):
    return a[0] < b[1] + grow and a[1] > b[0] - grow and a[2] < b[3] + grow and a[3] > b[2] - grow


def distance(rect, x, z):
    return math.hypot(max(rect[0] - x, 0, x - rect[1]), max(rect[2] - z, 0, z - rect[3]))


class Node:
    def __init__(self, text):
        self.text = text
        header = text.split("\n", 1)[0]
        self.name = re.search(r'name="([^"]+)"', header)[1]
        found = re.search(r'parent="([^"]+)"', header)
        self.parent = found[1] if found else None
        self.path = self.name if self.parent == "." else f"{self.parent}/{self.name}"
        self.is_instance = "instance=" in header
        found = re.search(r"^transform = Transform3D\(([^)]*)\)$", text, re.M)
        self.matrix = [float(v) for v in found[1].split(",")] if found else None
        self.instance = re.search(r'instance=ExtResource\("([^"]+)"\)', header)

    @property
    def x(self):
        return self.matrix[9]

    @property
    def z(self):
        return self.matrix[11]

    def place(self, x, z):
        self.matrix[9], self.matrix[11] = x, z
        numbers = ", ".join(f"{v:.4f}".rstrip("0").rstrip(".") for v in self.matrix)
        self.text = re.sub(r"^transform = .*$", f"transform = Transform3D({numbers})", self.text, count=1, flags=re.M)


class Plan:
    """Potongan ruang: `rooms[i]` = (x awal, x akhir, geser x, geser z, tepi utara, tepi selatan)."""

    def __init__(self, cuts, rooms):
        self.cuts, self.rooms = cuts, rooms
        self.entry = None  # titik masuk selatan (x, z) di bentuk barunya
        self.walked = 0.0  # panjang semua lorong di antara ruang

    def index(self, x):
        return sum(x > cut for cut in self.cuts)

    def move(self, x, z):
        room = self.rooms[self.index(x)]
        return x + room[2], z + room[3]

    def length_ratio(self):
        before = self.rooms[-1][1] - self.rooms[0][0]
        return (before + self.walked) / before


def map_spawns(plan, spawns):
    return {name: [tidy(plan.move(x, z)[0]), y, tidy(plan.move(x, z)[1])] for name, (x, y, z) in spawns.items()}


def movable(nodes):
    """Node yang posisinya terhitung dari pusat peta: semua induknya hanya wadah tanpa `transform`."""
    holders = {"."}
    result = []
    for node in nodes:
        if node.parent not in holders:
            continue
        if node.matrix is not None:
            result.append(node)
        elif not node.is_instance:
            holders.add(node.path)
    return result


def half_width(node, files):
    if node.name.startswith(("Pebble", "Prop")) and node.instance and files[node.instance[1]] not in WIDE:
        return 0.9
    if node.instance and files[node.instance[1]] in WIDE:
        return WIDE[files[node.instance[1]]]
    for name, width in WIDE_NAMES.items():
        if re.match(name + r"[A-Z]?\d*$", node.name):
            return width
    return 0.9


def is_lamp(node):
    return bool(re.match(r"(Torch|Lamp|Light)\d+$", node.name)) and node.parent == "Props"


def choose_cuts(name, half, things, rng):
    blocked = [(-half - 1, -half + MIN_END), (half - MIN_END, half + 1)] + things
    if name in KEEP:
        blocked.append(KEEP[name])
    free = [x / 5 for x in range(int(-half * 5), int(half * 5) + 1) if all(not a < x / 5 < b for a, b in blocked)]
    wanted = 3 if half >= 18 else 2 if half >= 13 else 1
    for count in range(wanted, 0, -1):
        best = None
        for _ in range(400):
            picks = sorted(rng.sample(free, count)) if len(free) >= count else None
            if not picks:
                break
            edges = [-half, *picks, half]
            gaps = [b - a for a, b in zip(edges, edges[1:])]
            if min(gaps) < MIN_ROOM - (0.5 if count == 1 else 0) and not (count == 1 and min(gaps) >= MIN_END):
                continue
            score = max(gaps) - min(gaps) + rng.random() * 3
            if best is None or score < best[0]:
                best = (score, picks)
        if best and (count == 1 or best[0] < half * 1.1):
            return best[1]
    return []


def grown(rect, by):
    return (rect[0] - by, rect[1] + by, rect[2] - by, rect[3] + by)


def strip_rect(start, end, half=CORRIDOR / 2):
    """Persegi di sekeliling ruas tegak atau mendatar."""
    (x0, x1), (z0, z1) = sorted((start[0], end[0])), sorted((start[1], end[1]))
    return (x0 - half, x1 + half, z0 - half, z1 + half)


def route(shape, sign, a, width, top, bottom, rng):
    """Sambungan dari ruang `a` = (tepi kiri, tepi kanan, utara, selatan, z jalan) ke ruang selebar `width` yang tepinya
    `top` dan `bottom` dari jalannya; `sign` -1 ke utara. Mengembalikan (tepi kiri ruang baru, z jalannya, garis tengah
    lorong, perseginya, ceruk yang mungkin: (persegi, titik peti), pulau)."""
    left, right, a_top, a_bottom, road = a
    x, lines, islands = right + 2, [], []
    if shape == "step":
        gap = rng.choice((2.0, 4.0, 6.0))
        z = road + (a_bottom - road - top + gap if sign > 0 else a_top - road - bottom - gap)
        start = right + 4
        lines = [[(x, road), (x, z)]]
    elif shape in ("dogleg", "hump"):
        first, second, run = rng.choice((6.0, 7.5, 9.0)), rng.choice((6.0, 7.5, 9.0)), rng.choice((7.5, 9.0, 11.0))
        middle = road + sign * first
        z = middle + sign * second * (1 if shape == "dogleg" else -1)
        start = x + run + 2
        lines = [[(x, road), (x, middle), (x + run, middle), (x + run, z)]]
    elif shape == "stack":
        middle = a_top - 3.4 - 2 if sign < 0 else a_bottom + 3.4 + 2
        z = middle - 2 - 3.4 - bottom if sign < 0 else middle + 2 + 3.4 - top
        shift = rng.uniform(1.0, max(1.2, (right - left) * 0.7))
        start = left + round(shift, 1)
        lines = [[(x, road), (x, middle), (start - 2, middle), (start - 2, z)]]
    else:
        run = rng.choice((9.0, 10.0, 11.0))
        low, high = {-1: (-8.0, 0.0), 1: (0.0, 8.0), 0: (-4.0, 4.0)}[sign]
        z = road + {-1: -8.0, 1: 8.0, 0: 0.0}[sign]
        start = x + run + 2
        lines = [[(x, road), (x, road + low), (x + run, road + low), (x + run, z)],
                 [(x, road), (x, road + high), (x + run, road + high), (x + run, z)]]
        islands = [(x + run / 2, road + (low + high) / 2, run - 4, 4.0)]
    rects = []
    for line in lines:
        for p, q in zip(line, line[1:]):
            rect = tuple(round(v, 3) for v in strip_rect(p, q))
            if p != q and rect not in rects:
                rects.append(rect)
    far_x = [r for r in rects if r[1] - r[0] > CORRIDOR + 0.1]
    # Ceruk menyambung dari ujung lorong tegaknya sendiri; `near` lorong di sisi ruang ini, `far` di sisi ruang berikutnya.
    near, far = ([v for r in rects if r[0] <= left_x + 0.01 and r[1] >= left_x + 3.99 for v in r[2:]] for left_x in (right, start - 4))
    north, south = min(near) - POCKET, max(near) + POCKET
    spurs = [((right, right + 4, north, min(near) + 1), (x, north + 1.5)), ((right, right + 4, max(near) - 1, south), (x, south - 1.5)),
             ((start - 4, start, min(far) - POCKET, min(far) + 1), (start - 2, min(far) - POCKET + 1.5)),
             ((start - 4, start, max(far) - 1, max(far) + POCKET), (start - 2, max(far) + POCKET - 1.5))]
    if shape == "stack":
        lane = far_x[0]
        spurs += [((lane[1] - 1, lane[1] + 5, lane[2], lane[3]), (lane[1] + 3.5, (lane[2] + lane[3]) / 2)),
                  ((lane[0] - 5, lane[0] + 1, lane[2], lane[3]), (lane[0] - 3.5, (lane[2] + lane[3]) / 2))]
    return start, z, lines, rects, spurs, islands


def compose(frame, rooms, pocket_of, entry, gate, doors, rng):
    """Meletakkan semua ruang dan lorongnya. Dicoba acak sampai tidak ada bagian yang bertabrakan, lalu dipilih yang
    bentuknya paling jarang dipakai. `rooms[i]` = [x awal, x akhir, geser x, geser z, utara, selatan]; gesernya diisi di sini."""
    theme, count = frame["theme"], len(rooms) - 1
    own, every = USED.setdefault(theme, {}), USED.setdefault("", {})
    # Teka-teki berwaktu membandingkan X pemain dengan X benda, jadi ruangnya tidak boleh bertumpuk.
    shapes = ("step",) if frame["bridge"] else tuple(s for s in SHAPES if s != "stack" or frame["name"] not in KEEP)
    best = None
    for _ in range(600):
        picks = [(s, rng.choice((-1, 0, 1) if s == "ring" else (-1, 1))) for s in (rng.choice(shapes) for _ in range(count))]
        if sum(s == "stack" for s, _ in picks) > 1 or sum(s in ("dogleg", "hump") for s, _ in picks) > 2:
            continue
        key = tuple(picks)
        cost = (own.get(key, 0) * 100 + every.get(key, 0) * 10 + sum(own.get(s, 0) for s, _ in picks) / count
                + (4 if count > 1 and len(set(picks)) == 1 else 0) + rng.random())
        if best and cost >= best[0]:
            continue
        first = rooms[0]
        placed = [(first[0], first[1], first[4], first[5], ROAD)]
        offsets, lanes, groups, spurs_of, islands = [(0.0, 0.0)], [], [[placed[0][:4]]], [], []
        for (shape, sign), room in zip(picks, rooms[1:]):
            start, z, lines, rects, spurs, isles = route(shape, sign, placed[-1], room[1] - room[0], room[4] - ROAD, room[5] - ROAD, rng)
            offsets.append((round(start - room[0], 3), round(z - ROAD, 3)))
            dx, dz = offsets[-1]
            placed.append((start, room[1] + dx, room[4] + dz, room[5] + dz, z))
            lanes.append((lines, rects))
            groups += [list(rects), [placed[-1][:4]]]
            spurs_of.append(spurs)
            islands += isles
        # Ruang di luar pintu: lorong masuk selatan, pintu samping, dan mulut terowongan.
        extra = []
        if entry is not None:
            x, low = entry + offsets[gate][0], placed[gate][3]
            extra.append((2 * gate, (x - 3.6, x + 3.6, low, low + ENTRY_LENGTH + 8)))
        for index, used, sign in ((0, frame["west"], -1), (-1, frame["east"], 1)):
            if used:
                edge, road = placed[index][0 if sign < 0 else 1], placed[index][4]
                extra.append((0 if sign < 0 else len(groups) - 1, (*sorted((edge, edge + sign * 7.0)), road - 2.1, road + 2.1)))
        for k, x0, x1 in doors:
            dx, dz = offsets[k]
            extra.append((2 * k, (x0 + dx, x1 + dx, placed[k][2] - 4.0, placed[k][2])))
        flat = [(k, r) for k, group in enumerate(groups) for r in group]
        if any(j - i >= 2 and overlaps(p, q, APART) for i, p in flat for j, q in flat):
            continue
        if any(overlaps(p, q, 0.3) for i, p in extra for j, q in flat if i != j):
            continue
        if any(overlaps(p, q, 0.3) for n, (i, p) in enumerate(extra) for j, q in extra[n + 1:]):
            continue
        pockets, failed = {}, False
        for k in pocket_of:
            options = list(spurs_of[k])
            rng.shuffle(options)
            for rect, spot in options:
                body = (rect[0], rect[1], rect[2] + 1.05, rect[3]) if spot[1] > (rect[2] + rect[3]) / 2 and rect[1] - rect[0] < 4.1 else (
                    (rect[0], rect[1], rect[2], rect[3] - 1.05) if rect[1] - rect[0] < 4.1 else
                    (rect[0] + 1.05, rect[1], rect[2], rect[3]) if spot[0] > (rect[0] + rect[1]) / 2 else (rect[0], rect[1] - 1.05, rect[2], rect[3]))
                # Ceruk boleh menempel di lorongnya dan di sisi kedua ruangnya, tetapi tidak boleh menyentuh yang lain.
                if any(overlaps(body, r, -0.01 if abs(j - (2 * k + 1)) == 1 else APART) for j, r in flat if j != 2 * k + 1) or any(
                        overlaps(body, r, 0.3) for _, r in extra) or any(overlaps(grown((spot[0], spot[0], spot[1], spot[1]), 1.4), r) for j, r in flat):
                    continue
                if any(overlaps(body, r[0], APART) for r in pockets.values()):
                    continue
                pockets[k] = (rect, spot)
                break
        failed = len(pockets) < len(pocket_of)
        everything = [r for _, r in flat] + [p[0] for p in pockets.values()]
        spans = (min(r[0] for r in everything), max(r[1] for r in everything), min(r[2] for r in everything), max(r[3] for r in everything))
        if spans[1] - spans[0] > MAX_WIDTH or spans[3] - spans[2] > MAX_DEPTH:
            continue
        cost += 30 * failed
        # Ambang pintu dan mulut terowongan ikut, karena dua bagian yang hanya bersentuhan di sudut tidak punya tepi yang jelas.
        sills = [(*sorted((placed[i][e], placed[i][e] + sign * 1.4)), placed[i][4] - 1.6, placed[i][4] + 2.6)
                 for i, e, used, sign in ((0, 0, frame["west"], -1), (-1, 1, frame["east"], 1)) if used]
        sills += [((r[0] + r[1]) / 2 - 1.2, (r[0] + r[1]) / 2 + 1.2, r[3] - 1.7, r[3]) for (_, r), (_, kind, is_tunnel)
                  in zip(extra[len(extra) - len(doors):], frame["doors"]) if is_tunnel]
        if entry is not None:
            x, low = entry + offsets[gate][0], placed[gate][3]
            sills.append((x - 2, x + 2, low, low + ENTRY_LENGTH))
        try:
            loops = outline([tuple(round(v, 3) for v in r) for r in everything + sills])
        except AssertionError:
            continue
        assert len(loops) <= 1 + len(islands), f"{frame['name']}: ada bagian yang terpisah {key}"
        if best is None or cost < best[0]:
            best = (cost, key, offsets, lanes, pockets, islands, spans)
    if best is None:
        return None
    _, key, offsets, lanes, pockets, islands, spans = best
    own[key] = own.get(key, 0) + 1
    every[key] = every.get(key, 0) + 1
    for shape, _ in key:
        own[shape] = own.get(shape, 0) + 1
    # Ditengahkan, supaya lantai fisiknya cukup untuk bentuk apa pun.
    mx, mz = -round((spans[0] + spans[1]) / 2, 1), -round((spans[2] + spans[3]) / 2, 1)
    if frame["name"] in ANCHORS:
        (x, z), (to_x, to_z) = ANCHORS[frame["name"]]
        k = sum(x > room[1] for room in rooms)
        mx, mz = to_x - x - offsets[k][0], to_z - z - offsets[k][1]
    move = lambda r: (round(r[0] + mx, 3), round(r[1] + mx, 3), round(r[2] + mz, 3), round(r[3] + mz, 3))
    for room, (dx, dz) in zip(rooms, offsets):
        room[2], room[3] = round(dx + mx, 3), round(dz + mz, 3)
    lanes = [([[(x + mx, z + mz) for x, z in line] for line in lines], [move(r) for r in rects]) for lines, rects in lanes]
    pockets = {k: (move(r), (round(x + mx, 3), round(z + mz, 3))) for k, (r, (x, z)) in pockets.items()}
    return key, lanes, pockets, [(x + mx, z + mz, w, d) for x, z, w, d in islands]


def entry_x(room, things, files, from_east=False):
    """X lorong masuk selatan di `room`: sedekat mungkin ke 3 unit dari tepi barat (atau timur) nya, tanpa benda di mulutnya."""
    wanted = room[1] - 3.0 if from_east else room[0] + 3.0
    options = [room[0] + 2.4 + k / 5 for k in range(int((room[1] - room[0] - 4.8) * 5) + 1)]
    free = [x for x in options if not any(n.z > 1.4 and abs(n.x - x) < 2.0 + half_width(n, files) for n in things)]
    return min(free, key=lambda x: abs(x - wanted), default=None)


def outline(rects):
    """Sisi luar gabungan persegi: satu garis tertutup untuk tepi luarnya, dan satu lagi untuk tiap pulau di dalamnya."""
    xs, zs = sorted({v for r in rects for v in r[:2]}), sorted({v for r in rects for v in r[2:]})

    def inside(i, j):
        if not (0 <= i < len(xs) - 1 and 0 <= j < len(zs) - 1):
            return False
        x, z = (xs[i] + xs[i + 1]) / 2, (zs[j] + zs[j + 1]) / 2
        return any(r[0] < x < r[1] and r[2] < z < r[3] for r in rects)

    steps = {}
    for i in range(len(xs) - 1):
        for j in range(len(zs) - 1):
            if not inside(i, j):
                continue
            x0, x1, z0, z1 = xs[i], xs[i + 1], zs[j], zs[j + 1]
            for ni, nj, start, end in ((i, j - 1, (x0, z0), (x1, z0)), (i + 1, j, (x1, z0), (x1, z1)),
                                       (i, j + 1, (x1, z1), (x0, z1)), (i - 1, j, (x0, z1), (x0, z0))):
                if not inside(ni, nj):
                    assert start not in steps, "ruang hanya bersinggungan di sudut"
                    steps[start] = end
    loops = []
    while steps:
        first = min(steps)
        loop, point = [first], steps.pop(first)
        while point != first:
            loop.append(point)
            point = steps.pop(point)
        loops.append([p for k, p in enumerate(loop) if not (
            (loop[k - 1][0] == p[0] == loop[(k + 1) % len(loop)][0]) or (loop[k - 1][1] == p[1] == loop[(k + 1) % len(loop)][1]))])
    return loops


def bend(scene, land, patch, water, xf):
    """Mengubah `scene` di tempat dan mengembalikan `Plan`-nya, atau `None` bila layarnya terlalu padat."""
    frame = scene.frame
    name, theme, half, north, south = frame["name"], frame["theme"], frame["half"], frame["north"], frame["south"]
    bridge = frame["bridge"]
    rng = random.Random(f"belok {name}")
    files = {key: path.rsplit("/", 1)[-1][:-5] for path, key in scene.ext_ids.items() if path.endswith(".tscn")}
    nodes = [Node(text) for text in scene.nodes]
    # Yang dibuat ulang mengikuti bentuk baru.
    nodes = [n for n in nodes if not (
        (n.parent == "Boundary" and not n.name.startswith("Partition")) or (n.path == "Walls/River")
        or (n.parent == "Ground" and re.match(r"(LandMain|Road|CliffBase|FarBank|River|Moat|Rail)\d*$", n.name))
        or n.path.startswith("ActorFill"))]
    moved = [n for n in movable(nodes) if n.parent != "." and n.path != "Ground/CollisionShape3D"]
    things = [(n.x - half_width(n, files), n.x + half_width(n, files)) for n in moved
              if not is_lamp(n) and not n.name.startswith("Pebble") and n.z > -20]
    partitions = []
    for n in nodes:
        if n.parent == "Boundary":
            x, z0, _, z1 = (float(v) for v in re.search(r"points = PackedVector2Array\(([^)]*)\)", n.text)[1].split(","))
            partitions.append((n, x, z0, z1))
            things.append((x - 2.4, x + 2.4))
    boss = next((n for n in nodes if n.name in ("BossTrigger", "PostTrigger", "VaultTrigger")), None)
    if boss:
        # Dari sebelum pemicunya sampai palang di belakang bosnya, supaya rombongan punya tempat berdiri.
        side = 1 if next(n for n in nodes if n.name in ("BossGate", "PostGate", "VaultGate")).x > boss.x else -1
        things.append(tuple(sorted((boss.x - 3.4 * side, boss.x + 6.0 * side))))
    cuts = choose_cuts(name, half, things, rng)
    if not cuts:
        return None

    barriers = [n.x for n in moved if ("FlagBarrier.gd" in scene_script(scene, n) and not n.name.startswith("Tunnel"))
                or re.match(r"(Lift|Post|Channel)\d$", n.name) and n.parent.startswith("Story/")]
    edges = [-half, *cuts, half]
    rooms, chests = [], [n for n in moved if n.name == "Chest"]
    pocket_of = {}
    for chest in chests:
        options = [k for k, cut in enumerate(cuts) if not any(min(cut, chest.x) < b < max(cut, chest.x) for b in barriers)]
        if options and not bridge:
            pocket_of[min(options, key=lambda k: abs(cuts[k] - chest.x))] = chest
    pocketed = {id(c) for c in pocket_of.values()}
    # Tepi utara dan selatan tiap ruang mengikuti isinya, jadi ruang yang kosong menjadi lorong sempit.
    for k, (x0, x1) in enumerate(zip(edges, edges[1:])):
        own = [n for n in moved if x0 < n.x <= x1 and n.z > -20 and not is_lamp(n) and not n.name.startswith("Pebble") and id(n) not in pocketed]
        full = bridge or any(x0 < b < x1 for b in barriers) or any(x0 < x < x1 for _, x, _, _ in partitions) or any(
            re.match(r"(Channel|Tunnel|Door|Pit|Pad|Bed|Dune|FarTower)", n.name) or n.name.endswith("Trigger") for n in own)
        top, bottom = -north, south
        if not full:
            top = -min(north, max([2.4] + [-n.z + 0.9 for n in own]))
            bottom = min(south, max([3.0] + [n.z + 1.0 for n in own]))
            top, bottom = tidy(round(top, 1)), tidy(round(bottom, 1))
        rooms.append([x0, x1, 0.0, 0.0, top, bottom])
    others = [n for n in moved if n.name not in ("SouthExit", "SouthBar", "SouthBarLocked") and not n.name.startswith("Pebble")
              and id(n) not in pocketed and not is_lamp(n)]
    # Jalan masuk selatan di ruang yang berseberangan dengan pintu keluarnya, atau di tengah bila pintunya di kedua sisi.
    gate, entry, last = 0, None, len(rooms) - 1
    if frame.get("entry"):
        wanted = 0 if not frame["west"] else last if not frame["east"] else last / 2
        for gate in sorted(range(last + 1), key=lambda k: abs(k - wanted)):
            entry = entry_x(rooms[gate], others, files, gate == last)
            if entry is not None:
                break
        assert entry is not None, f"{name}: tidak ada tempat untuk jalan masuk selatan"
    wide_doors = {"mine": 4.2, "stone": 2.0}
    doors = [(sum(x > cut for cut in cuts), x - wide_doors[kind], x + wide_doors[kind]) for x, kind, _ in frame["doors"]]
    composed = compose(frame, rooms, pocket_of, entry, gate, doors, rng)
    assert composed, f"{name}: tidak ada bentuk yang muat"
    key, lanes, pocket_at, islands = composed
    frame["shape"] = key
    plan = Plan(cuts, [tuple(r) for r in rooms])
    plan.walked = sum(abs(q[0] - p[0]) + abs(q[1] - p[1]) for lines, _ in lanes for p, q in zip(lines[0], lines[0][1:]))

    # Bentuk yang bisa diinjak.
    boxes = [(r[0] + r[2], r[1] + r[2], round(r[4] + r[3], 3), round(r[5] + r[3], 3)) for r in rooms]
    corridors = [r for _, rects in lanes for r in rects] + [rect for rect, _ in pocket_at.values()]
    pockets = [(pocket_of[k], *spot) for k, (_, spot) in pocket_at.items()]
    pocketed = {id(chest) for chest, _, _ in pockets}
    caps, mouths, quiet = [], [], []
    entries = []
    if frame.get("entry"):
        x = entry + rooms[gate][2]
        top = boxes[gate][3]
        entries.append(tuple(round(v, 3) for v in (x - 2, x + 2, top, top + ENTRY_LENGTH)))
        caps.append((x - 2, x + 2, top + ENTRY_LENGTH, top + ENTRY_LENGTH + 1.4))
        plan.entry = (round(x, 3), round(top + ENTRY_LENGTH - ENTRY_STEP, 3))
    for sign, used in ((-1, frame["west"]), (1, frame["east"])):
        if used:
            room = rooms[0 if sign < 0 else -1]
            edge = sign * half + room[2]
            caps.append((*sorted((edge, edge + sign * 1.4)), room[3] - 1.6, room[3] + 2.6))
    for x, kind, is_tunnel in frame["doors"]:
        px, pz = plan.move(x, -north)
        wide = wide_doors[kind]
        if is_tunnel:
            caps.append((px - 1.2, px + 1.2, pz - 1.7, pz))
        mouths.append((px - wide, px + wide, pz - 3.4, pz))
        if is_tunnel or not frame["offset"]:
            quiet.append((px - wide, px + wide, pz))
    boxes, corridors, caps = ([tuple(round(v, 3) for v in r) for r in group] for group in (boxes, corridors, caps))
    walk = boxes + corridors + entries
    loops = outline(walk + caps)
    # Dipakai `prop_spacing.clear()` supaya lampu yang digeser tetap di ruangnya.
    frame["areas"] = walk

    # Benda dan sekat.
    for n in moved:
        if n.name in SOUTH_PARTS:
            n.place(plan.entry[0], entries[0][3] - SOUTH_PARTS[n.name])
        elif is_lamp(n):
            room = rooms[plan.index(n.x)]
            n.place(n.x + room[2], round(room[4] + room[3] + 0.7, 2))
        elif id(n) in pocketed:
            continue
        else:
            n.place(*plan.move(n.x, n.z))
    for chest, x, z in pockets:
        chest.place(x, z)
    nodes = [n for n in nodes if not (n.name.startswith("Pebble") and not any(
        b[0] + 0.5 < n.x < b[1] - 0.5 and b[2] + 0.4 < n.z < b[3] - 0.4 for b in boxes))]
    for n, x, z0, z1 in partitions:
        (px, p0), p1 = plan.move(x, z0), plan.move(x, z1)[1]
        n.text = re.sub(r"points = .*", f"points = PackedVector2Array({tidy(px)}, {tidy(p0)}, {tidy(px)}, {tidy(p1)})", n.text)
    lamp = frame["lamp"]
    # Mesh tanah lama dibuang dulu, karena yang baru memakai ID yang sama.
    scene.nodes = [n.text for n in nodes]
    prune(scene, False)
    scene.nodes = []
    if lamp and not bridge:
        file = scene.res("PackedScene", f"res://scenes/world/props/{lamp}")
        corners = [min(rects, key=lambda r: (r[2], r[0])) for _, rects in lanes] + [rect for rect, _ in pocket_at.values()]
        for k, c in enumerate(corners, start=1):
            scene.node(f'[node name="CornerLight{k}" parent="Props" instance={file}]', transform=xf(tidy(c[1] - 0.6), 0, tidy(c[2] + 0.7)))

    # Tanah. Tanpa sungai (`dry`) semuanya daratan; selain itu daratan di bawah jalur, kaki tebing di belakangnya, dan
    # air di sisanya. Kanal memotong keduanya, dan airnya selalu terlihat dari ujung ke ujung.
    back = 0.4 if bridge else 3.4 if frame["thick"] else 0.0
    x_first, x_last = min(r[0] for r in walk), max(r[1] for r in walk)
    top_all, low_all = min(r[2] for r in walk), max(r[3] for r in walk)
    center_x, center_z, wide_x, deep = (x_first + x_last) / 2, (top_all + low_all) / 2, x_last - x_first + 60, low_all - top_all + 60
    everywhere = (center_x - wide_x / 2, center_x + wide_x / 2, center_z - deep / 2, center_z + deep / 2)
    channels, holes = [], []
    for x in frame["channels"]:
        k = plan.index(x)
        cx = plan.move(x, 0)[0]
        channels.append((k, cx))
        below = [r[2] - back - 1.0 for r in walk if r[0] < cx + 1.5 and r[1] > cx - 1.5 and r[2] >= boxes[k][3]]
        holes.append((cx - 1.5, cx + 1.5, boxes[k][2] - back, max(min(below + [everywhere[3]]), boxes[k][3] + 0.4)))
    grounds = [(r[0] - 0.4, r[1] + 0.4, r[2] - back, r[3] + 0.4) for r in boxes + corridors]
    for e in entries:
        # Daratannya berlanjut ke luar pintu, sampai keluar layar.
        grounds.append((e[0] - ENTRY_VERGE, e[1] + ENTRY_VERGE, e[2], e[3] + ENTRY_ROAD))
    for c in caps:
        if c[3] - c[2] > 4:
            side = (c[0] - SIDE_DEPTH, c[1]) if c[0] < boxes[0][0] else (c[0], c[1] + SIDE_DEPTH)
            grounds.append((*side, c[2] - 0.4, c[3] + 0.4))
    bases = [] if bridge else [(r[0] - SIDE_DEPTH, r[1] + SIDE_DEPTH, r[2] - back - BASE_DEPTH, r[3] + 0.4) for r in boxes + corridors]
    if frame["dry"]:
        grounds, bases = [everywhere], []
    if holes or not frame["dry"]:
        water(scene, "River", tidy(center_x), tidy(center_z), tidy(wide_x), tidy(deep), shores="Vector4(0, 0, 0, 0)")
        scene.nodes[-1] = scene.nodes[-1].replace("-0.428", str(WATER_Y))
    for kind, tiles in tile(holes, grounds, bases).items():
        for k, (x0, x1, z0, z1) in enumerate(tiles, start=1):
            land(scene, f"{kind}{k}", tidy((x0 + x1) / 2), tidy((z0 + z1) / 2), tidy(x1 - x0), tidy(z1 - z0), frame["land" if kind == "LandMain" else "base"])
    for k, room in enumerate(rooms):
        x0 = room[0] + room[2] - (1.0 if k == 0 else 0.5)
        x1 = room[1] + room[2] + (1.0 if k == len(rooms) - 1 else 0.5)
        own = sorted(c for index, c in channels if index == k)
        borders = [x0] + [v for c in own for v in (c - 1.5, c + 1.5)] + [x1]
        for part, (p0, p1) in enumerate(zip(borders[::2], borders[1::2])):
            patch(scene, f"Road{k + 1}{'abcd'[part]}", frame["road"], tidy((p0 + p1) / 2), tidy(room[3] + ROAD), tidy(p1 - p0), 3.0)
    # Tiap ruas lorong punya tingginya sendiri, karena ujungnya saling menumpuk.
    turns = []
    for lines, _ in lanes:
        for line in lines:
            turns += [strip_rect(p, q, 1.5) for p, q in zip(line, line[1:]) if p != q]
    for k, r in enumerate(dict.fromkeys(turns), start=1):
        patch(scene, f"RoadTurn{k}", frame["road"], tidy((r[0] + r[1]) / 2), tidy((r[2] + r[3]) / 2), tidy(r[1] - r[0]), tidy(r[3] - r[2]), y=round(0.012 + 0.002 * (k % 7), 3))
    rock = scene.res("PackedScene", "res://scenes/world/props/Rock.tscn")
    for k, (x, z, w, d) in enumerate(islands, start=1):
        for part, dx in enumerate((-w / 4, w / 4)):
            scene.node(f'[node name="Island{k}{"ab"[part]}" parent="Props" instance={rock}]',
                       transform=xf(tidy(round(x + dx, 2)), 0, tidy(round(z + rng.uniform(-0.3, 0.3), 2)), rng.uniform(0, 360), round(rng.uniform(1.0, 1.3), 2)))
    for e in entries:
        z0, z1 = rooms[gate][3] + ROAD, e[3] + ENTRY_ROAD
        patch(scene, "RoadEntry", frame["road"], tidy((e[0] + e[1]) / 2), tidy((z0 + z1) / 2), 3.0, tidy(z1 - z0), y=0.028)
        file = scene.res("PackedScene", f"res://scenes/world/props/{lamp or 'Torch.tscn'}")
        for side, x in (("W", e[0] - 0.9), ("E", e[1] + 0.9)):
            scene.node(f'[node name="GateLight{side}" parent="Props" instance={file}]', transform=xf(tidy(x), 0, tidy(e[3] + 0.9)))
    if frame["rail"]:
        iron = scene.res("Material", "res://assets/textures/mat_iron.tres")
        bars = []
        for k, room in enumerate(rooms):
            for side in (-0.55, 0.55):
                bars.append((room[0] + room[2] - (0 if k == 0 else CORRIDOR / 2), room[1] + room[2] + (0 if k == len(rooms) - 1 else CORRIDOR / 2),
                             room[3] + ROAD + side - 0.05, room[3] + ROAD + side + 0.05, 0.035))
        for lines, _ in lanes:
            for p, q in zip(lines[0], lines[0][1:]):
                across = 0 if p[1] == q[1] else 1
                for side in (-0.55, 0.55):
                    x0, x1, z0, z1 = strip_rect(p, q, 0.6)
                    bars.append((x0, x1, p[1] + side - 0.05, p[1] + side + 0.05, 0.037) if not across
                                else (p[0] + side - 0.05, p[0] + side + 0.05, z0, z1, 0.036))
        for k, (x0, x1, z0, z1, y) in enumerate(bars, start=1):
            mesh = scene.sub("BoxMesh", f"Rail{k}Mesh", material=iron, size=f"Vector3({tidy(x1 - x0)}, 0.06, {tidy(z1 - z0)})")
            scene.node(f'[node name="Rail{k}" type="MeshInstance3D" parent="Ground"]', transform=xf(tidy((x0 + x1) / 2), y, tidy((z0 + z1) / 2)), mesh=mesh)

    enclose(scene, frame, loops, walk, caps, mouths, quiet, rng)
    if frame["fill"]:
        for k, c in enumerate(boxes + [rects[0] for _, rects in lanes] + entries, start=1):
            color, energy, reach = frame["fill"]
            scene.node(f'[node name="ActorFill{k}" type="OmniLight3D" parent="."]', transform=xf(tidy((c[0] + c[1]) / 2), 4, tidy((c[2] + c[3]) / 2 + 4)),
                       light_color=color, light_energy=energy, omni_range=reach, light_cull_mask=2)
    added, scene.nodes = scene.nodes, []

    # Kamera berhenti sebelum tepi luar; lantai fisiknya cukup luas untuk bentuk barunya.
    left, right = x_first + 5.0, x_last - 5.0
    for n in nodes:
        if n.name == "CameraRig":
            n.text = re.sub(r"follow_limits = .*", f"follow_limits = Rect2({tidy(left)}, {tidy(top_all + 2.6)}, {tidy(right - left)}, "
                            f"{tidy(max(low_all - top_all - 5.2, 1.0))})", n.text)
    scene.subs = [s.replace("Vector3(110, 1, 110)", "Vector3(180, 1, 180)") for s in scene.subs]
    scene.nodes = [n.text for n in nodes] + added
    prune(scene)
    return plan


def scene_script(scene, node):
    found = re.search(r'^script = ExtResource\("([^"]+)"\)', node.text, re.M)
    return next((path for path, key in scene.ext_ids.items() if found and key == found[1]), "")


def prune(scene, with_files=True):
    """Buang `sub_resource` dan `ext_resource` yang tidak dipakai lagi."""
    body = "\n".join(scene.nodes)
    for _ in range(3):
        used = set(re.findall(r'SubResource\("([^"]+)"\)', body + "\n".join(scene.subs)))
        scene.subs = [s for s in scene.subs if re.search(r' id="([^"]+)"', s)[1] in used]
    if not with_files:
        return
    used = set(re.findall(r'ExtResource\("([^"]+)"\)', body + "\n".join(scene.subs)))
    scene.ext = [e for e in scene.ext if re.search(r' id="([^"]+)"', e)[1] in used]


def runs(values, step):
    """Kelompokkan nilai berurutan yang berjarak `step`."""
    groups = []
    for value in values:
        if groups and value - groups[-1][-1] < step * 1.5:
            groups[-1].append(value)
        else:
            groups.append([value])
    return groups


def tile(holes, grounds, bases):
    """Membagi bidang menjadi persegi yang tidak saling menumpuk: lubang didahulukan, lalu daratan, lalu kaki tebing."""
    everything = holes + grounds + bases
    xs, zs = sorted({round(v, 3) for r in everything for v in r[:2]}), sorted({round(v, 3) for r in everything for v in r[2:]})

    def kind(x, z):
        for name, rects in ((None, holes), ("LandMain", grounds), ("CliffBase", bases)):
            if any(r[0] < x < r[1] and r[2] < z < r[3] for r in rects):
                return name
        return None

    rows = []
    for z0, z1 in zip(zs, zs[1:]):
        row = []
        for x0, x1 in zip(xs, xs[1:]):
            name = kind((x0 + x1) / 2, (z0 + z1) / 2)
            if name and row and row[-1][0] == name and row[-1][2] == x0:
                row[-1][2] = x1
            elif name:
                row.append([name, x0, x1])
        rows.append((z0, z1, [tuple(r) for r in row]))
    result, open_tiles = {"LandMain": [], "CliffBase": []}, {}
    for z0, z1, row in rows:
        open_tiles = {span: start if span in open_tiles else z0 for span in row for start in (open_tiles.get(span),)}
        for span in row:
            result[span[0]] = [t for t in result[span[0]] if t != (span[1], span[2], open_tiles[span], z0)]
            result[span[0]].append((span[1], span[2], open_tiles[span], z1))
    return result


def enclose(scene, frame, loops, walk, caps, mouths, quiet, rng):
    """Tabrakan satu garis mengelilingi ruang (dan tiap pulau di dalamnya), dinding tinggi di sisi yang tidak menutupi pemain, dan pagar di sisanya."""
    script = scene.res("Script", "res://scripts/world/TownBoundary.gd")
    props = "res://scenes/world/props/"
    wall = frame["wall"] if frame["wall"] in PIECES else "Fence.tscn"
    fence = scene.res("PackedScene", props + frame["fence"])
    for k, loop in enumerate(loops):
        points = ", ".join(f"{tidy(x)}, {tidy(z)}" for x, z in [*loop, loop[0]])
        scene.node(f'[node name="Outline{k or ""}" type="Node3D" parent="Boundary"]', script=script, points=f"PackedVector2Array({points})")
    solid = walk + caps
    count = 0

    def strip(kind, start, direction, a, b, piece, length, offset=0.0):
        nonlocal count
        count += 1
        ends = [start[0] + direction[0] * a, start[1] + direction[1] * a, start[0] + direction[0] * b, start[1] + direction[1] * b]
        extra = {"piece_offset": offset} if offset else {}
        # Hanya gambar: garisnya digeser keluar sedikit supaya tabrakan `Outline` yang dipakai.
        scene.node(f'[node name="{kind}{count}" type="Node3D" parent="Boundary"]', script=script,
                   points=f"PackedVector2Array({', '.join(str(tidy(v)) for v in ends)})", piece=piece, piece_length=tidy(length), **extra)

    for start, end in [edge for loop in loops for edge in zip(loop, [*loop[1:], loop[0]])]:
        length = math.hypot(end[0] - start[0], end[1] - start[1])
        direction = ((end[0] - start[0]) / length, (end[1] - start[1]) / length)
        outward = (direction[1], -direction[0])
        inner = ((start[0] + end[0]) / 2 - outward[0] * 0.05, (start[1] + end[1]) / 2 - outward[1] * 0.05)
        # Kantong pintu dan terowongan tidak digambar: bingkainya sendiri yang terlihat.
        if not any(r[0] < inner[0] < r[1] and r[2] < inner[1] < r[3] for r in walk):
            continue
        hidden = [(0.0, 0.0)]
        if outward[1] < -0.5:
            hidden += [(q[0] - start[0], q[1] - start[0]) for q in quiet if abs(q[2] - start[1]) < 0.01]
        covered = []
        if wall in PIECES:
            a0, a1, deep_in, deep_out, height, offset = PIECES[wall]
            good = []
            steps = [k * 0.2 for k in range(-3, int(length / 0.2) + 4)]
            for c in steps:
                spots = [(start[0] + direction[0] * (c + a) + outward[0] * (offset + o), start[1] + direction[1] * (c + a) + outward[1] * (offset + o))
                         for a in (a0, a1) for o in (-deep_in, deep_out)]
                box = (min(p[0] for p in spots), max(p[0] for p in spots), min(p[1] for p in spots), max(p[1] for p in spots))
                shade = (box[0], box[1], box[2] - height * 1.35, box[2])
                if any(overlaps(box, r, -0.15) for r in solid) or any(overlaps(shade, r, -0.35) for r in walk):
                    continue
                if any(h[0] < c + a1 - 0.6 and h[1] > c + a0 + 0.6 for h in hidden[1:]):
                    continue
                good.append(c)
            for group in runs(good, 0.2):
                first, last = group[0], group[-1]
                spread = last - first
                spacing = SPACING.get(wall, 1.6)
                number = math.ceil(spread / spacing)
                step = spread / number if number else spacing
                strip("Rock", start, direction, first - step / 2, last + step / 2, scene.res("PackedScene", props + wall), step, offset)
                covered.append((first + a0 + 0.3, last + a1 - 0.3))
        place = 0.0
        for a, b in sorted([h for h in hidden if h[1] > h[0]] + covered) + [(length, length)]:
            if min(a, length) - place > 0.45:
                strip("Fence", start, direction, max(place, 0.0), min(a, length), fence, frame["fence_length"])
            place = max(place, b)

    kind = BACKDROPS.get(frame["backdrop"])
    if not kind or frame["bridge"]:
        return
    reach, height, clear, spacing = kind
    clear = max(clear, 4.4 if frame["wall"] == "Cliff.tscn" else 0)
    spots = []
    for x0, x1, z0 in sorted({(r[0] - SIDE_DEPTH, r[1] + SIDE_DEPTH, r[2]) for r in walk}):
        steps = max(1, round((x1 - x0) / spacing))
        for i in range(steps):
            z = z0 - clear
            while z > z0 - BASE_DEPTH + 1:
                x = x0 + (i + 0.5) * (x1 - x0) / steps + rng.uniform(-0.5, 0.5)
                here = (x - reach, x + reach, z - reach - height * 1.2, z)
                if (all(distance(r, x, z) >= clear for r in solid) and all(distance(m, x, z) >= reach * 0.8 for m in mouths)
                        and not any(overlaps(here, r) for r in walk) and all(math.hypot(x - p[0], z - p[1]) >= spacing * 0.75 for p in spots)):
                    spots.append((x, z))
                z -= spacing
    if spots:
        scene.node('[node name="Backdrop" type="Node3D" parent="Boundary"]', script=script,
                   trees=f'Array[PackedScene]([{scene.res("PackedScene", props + frame["backdrop"])}])',
                   tree_spots=f"PackedVector2Array({', '.join(f'{tidy(round(x, 2))}, {tidy(round(z, 2))}' for x, z in spots)})")
