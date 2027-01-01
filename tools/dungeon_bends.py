"""Membelokkan layar dungeon Chapter 4 dan 5.

`cliff_path()` menyusun tiap layar sebagai satu ruang lurus barat-timur. `bend()` memotong ruang itu di beberapa
X yang kosong, menggeser potongannya ke utara atau selatan, lalu menyambungnya dengan lorong tegak selebar 4 unit.
Isi tiap potongan ikut bergeser utuh, jadi teka-teki, bos, dan pintu tetap ditulis dalam koordinat ruang lurus.
Tanah, jalan, pagar, tebing, dan batas kamera dibuat ulang mengikuti bentuk barunya; peti dipindah ke ceruk buntu di
ujung lorong bila tidak ada penghalang di antaranya.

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

    def index(self, x):
        return sum(x > cut for cut in self.cuts)

    def move(self, x, z):
        room = self.rooms[self.index(x)]
        return x + room[2], z + room[3]

    def length_ratio(self):
        before = self.rooms[-1][1] - self.rooms[0][0]
        walked = sum(abs(b[3] - a[3]) for a, b in zip(self.rooms, self.rooms[1:]))
        return (before + walked + CORRIDOR * len(self.cuts)) / before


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


def signs(count, rng, goes_up=False):
    options = {1: [(1,), (-1,)], 2: [(1, -1), (-1, 1), (1, 1), (-1, -1)], 3: [(1, -1, 1), (-1, 1, -1), (1, 1, -1), (-1, -1, 1), (1, -1, -1), (-1, 1, 1)]}
    # Dengan jalan masuk selatan, ruang kedua selalu di utara supaya sisi bawahnya bebas.
    return rng.choice([o for o in options[count] if o[0] < 0] if goes_up else options[count])


def entry_x(name, room, things, files):
    """X lorong masuk selatan di ruang pertama: sedekat mungkin ke 3 unit dari tepi baratnya, tanpa benda di mulutnya."""
    wanted = room[0] + 3.0
    options = [room[0] + 2.4 + k / 5 for k in range(int((room[1] - room[0] - 4.8) * 5) + 1)]
    free = [x for x in options if not any(n.z > 1.4 and abs(n.x - x) < 2.0 + half_width(n, files) for n in things)]
    assert free, f"{name}: tidak ada tempat untuk jalan masuk selatan"
    return min(free, key=lambda x: abs(x - wanted))


def outline(rects):
    """Sisi luar gabungan persegi: (titik awal, titik akhir, normal ke luar), dan satu garis tertutup searah jarum jam."""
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
    first = min(steps)
    loop, point = [first], steps[first]
    while point != first:
        loop.append(point)
        point = steps[point]
    assert len(loop) == len(steps), "ruang tidak menyambung"
    corners = [p for k, p in enumerate(loop)
               if not ((loop[k - 1][0] == p[0] == loop[(k + 1) % len(loop)][0]) or (loop[k - 1][1] == p[1] == loop[(k + 1) % len(loop)][1]))]
    return corners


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
    direction = signs(len(cuts), rng, frame.get("entry"))
    for k, sign in enumerate(direction):
        a, b = rooms[k], rooms[k + 1]
        gap = rng.choice((2.0, 3.0, 4.0))
        b[2] = a[2] + CORRIDOR
        b[3] = round(a[3] + (a[5] - b[4] + gap if sign > 0 else a[4] - b[5] - gap), 1)
    middle = CORRIDOR * len(cuts) / 2
    for room in rooms:
        room[2] -= middle
    plan = Plan(cuts, [tuple(r) for r in rooms])

    # Bentuk yang bisa diinjak.
    boxes = [(r[0] + r[2], r[1] + r[2], round(r[4] + r[3], 3), round(r[5] + r[3], 3)) for r in rooms]
    corridors, pockets = [], []
    for k, cut in enumerate(cuts):
        a, b = rooms[k], rooms[k + 1]
        x0 = cut + a[2]
        low, high = min(a[3], b[3]) + ROAD - 2, max(a[3], b[3]) + ROAD + 2
        if k in pocket_of:
            low = min(a[3] + a[4], b[3] + b[4]) - POCKET
            pockets.append((pocket_of[k], x0 + CORRIDOR / 2, low + 1.5))
        corridors.append((x0, x0 + CORRIDOR, round(low, 3), round(high, 3)))
    caps, mouths, quiet = [], [], []
    entries = []
    if frame.get("entry"):
        x = entry_x(name, rooms[0], [n for n in moved if n.name != "SouthExit" and not n.name.startswith("Pebble")
                                     and id(n) not in pocketed and not is_lamp(n)], files) + rooms[0][2]
        top = boxes[0][3]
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
        wide = {"mine": 4.2, "stone": 2.0}[kind]
        if is_tunnel:
            caps.append((px - 1.2, px + 1.2, pz - 1.7, pz))
        mouths.append((px - wide, px + wide, pz - 3.4, pz))
        if is_tunnel or not frame["offset"]:
            quiet.append((px - wide, px + wide, pz))
    boxes, corridors, caps = ([tuple(round(v, 3) for v in r) for r in group] for group in (boxes, corridors, caps))
    walk = boxes + corridors + entries
    corners = outline(walk + caps)
    # Dipakai `prop_spacing.clear()` supaya lampu yang digeser tetap di ruangnya.
    frame["areas"] = walk

    # Benda dan sekat.
    for n in moved:
        if n.name == "SouthExit":
            n.place(plan.entry[0], entries[0][3] - 0.6)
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
        for k, c in enumerate(corridors, start=1):
            scene.node(f'[node name="CornerLight{k}" parent="Props" instance={file}]', transform=xf(tidy(c[1] - 0.6), 0, tidy(c[2] + 0.7)))

    # Tanah: tiap kolom punya satu bagian yang bisa diinjak, daratan di utaranya, lalu air di sekelilingnya.
    x_first, x_last = boxes[0][0], boxes[-1][1]
    columns = [(boxes[0][0] - SIDE_DEPTH, boxes[0][0], *boxes[0][2:])]
    for k, box in enumerate(boxes):
        if k == 0 and entries:
            # Daratannya berlanjut ke luar pintu, sampai keluar layar.
            e0, e1, _, e3 = entries[0]
            # Sedikit lebih lebar dari lorongnya supaya obor di kiri dan kanan pintu tidak berdiri di air.
            water_edges = [plan.move(c, 0)[0] + side for c in frame["channels"] for side in (-1.5, 1.5)]
            e0 = max([box[0], e0 - ENTRY_VERGE] + [v for v in water_edges if v <= e0])
            e1 = min([box[1], e1 + ENTRY_VERGE] + [v for v in water_edges if v >= e1])
            columns += [c for c in ((box[0], e0, *box[2:]), (e0, e1, box[2], e3 + ENTRY_ROAD), (e1, box[1], *box[2:])) if c[1] - c[0] > 0.01]
        else:
            columns.append(box)
        if k < len(corridors):
            columns.append(corridors[k])
    columns.append((boxes[-1][1], boxes[-1][1] + SIDE_DEPTH, *boxes[-1][2:]))
    top_all, low_all = min(c[2] for c in columns), max([r[3] + r[5] for r in rooms] + [e[3] for e in entries] + [c[3] for c in corridors])
    channels = [plan.move(x, 0)[0] for x in frame["channels"]]
    center_z, deep = (top_all + low_all) / 2, low_all - top_all + 60
    if frame["dry"]:
        land(scene, "LandMain", 0, tidy(center_z), tidy(x_last - x_first + 60), tidy(deep), frame["land"])
    else:
        water(scene, "River", 0, tidy(center_z), tidy(x_last - x_first + 60), tidy(deep), shores="Vector4(0, 0, 0, 0)")
        scene.nodes[-1] = scene.nodes[-1].replace("-0.428", str(WATER_Y))
        for k, (x0, x1, z0, z1) in enumerate(columns, start=1):
            cut_here = [c for c in channels if x0 < c < x1]
            borders = [x0] + [v for c in cut_here for v in (c - 1.5, c + 1.5)] + [x1]
            back = z0 - (0.4 if bridge else 0.0 if not frame["thick"] else 3.4)
            for part, (p0, p1) in enumerate(zip(borders[::2], borders[1::2])):
                land(scene, f"LandMain{k}{'abcd'[part]}", tidy((p0 + p1) / 2), tidy((back + z1 + 0.4) / 2), tidy(p1 - p0), tidy(z1 + 0.4 - back), frame["land"])
            if not bridge:
                land(scene, f"CliffBase{k}", tidy((x0 + x1) / 2), tidy(back - BASE_DEPTH / 2), tidy(x1 - x0), BASE_DEPTH, frame["base"])
    for k, room in enumerate(rooms):
        x0 = room[0] + room[2] - (1.0 if k == 0 else CORRIDOR / 2 + 1.5)
        x1 = room[1] + room[2] + (1.0 if k == len(rooms) - 1 else CORRIDOR / 2 + 1.5)
        own = sorted(c for c in channels if x0 < c < x1)
        borders = [x0] + [v for c in own for v in (c - 1.5, c + 1.5)] + [x1]
        for part, (p0, p1) in enumerate(zip(borders[::2], borders[1::2])):
            patch(scene, f"Road{k + 1}{'abcd'[part]}", frame["road"], tidy((p0 + p1) / 2), tidy(room[3] + ROAD), tidy(p1 - p0), 3.0)
    for k, c in enumerate(corridors, start=1):
        z0, z1 = c[2] + 0.5, c[3] - 0.5
        patch(scene, f"RoadTurn{k}", frame["road"], tidy((c[0] + c[1]) / 2), tidy((z0 + z1) / 2), 3.0, tidy(z1 - z0), y=0.014)
    for e in entries:
        z0, z1 = rooms[0][3] + ROAD, e[3] + ENTRY_ROAD
        patch(scene, "RoadEntry", frame["road"], tidy((e[0] + e[1]) / 2), tidy((z0 + z1) / 2), 3.0, tidy(z1 - z0), y=0.014)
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
        for k, c in enumerate(corridors):
            z0, z1 = sorted((rooms[k][3] + ROAD, rooms[k + 1][3] + ROAD))
            for side in (-0.55, 0.55):
                x = (c[0] + c[1]) / 2 + side
                bars.append((x - 0.05, x + 0.05, z0 - 0.6, z1 + 0.6, 0.036))
        for k, (x0, x1, z0, z1, y) in enumerate(bars, start=1):
            mesh = scene.sub("BoxMesh", f"Rail{k}Mesh", material=iron, size=f"Vector3({tidy(x1 - x0)}, 0.06, {tidy(z1 - z0)})")
            scene.node(f'[node name="Rail{k}" type="MeshInstance3D" parent="Ground"]', transform=xf(tidy((x0 + x1) / 2), y, tidy((z0 + z1) / 2)), mesh=mesh)

    enclose(scene, frame, corners, walk, caps, mouths, quiet, columns, rng)
    if frame["fill"]:
        for k, c in enumerate(boxes + corridors + entries, start=1):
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


def enclose(scene, frame, corners, walk, caps, mouths, quiet, columns, rng):
    """Tabrakan satu garis mengelilingi ruang, dinding tinggi di sisi yang tidak menutupi pemain, dan pagar di sisanya."""
    script = scene.res("Script", "res://scripts/world/TownBoundary.gd")
    props = "res://scenes/world/props/"
    wall = frame["wall"] if frame["wall"] in PIECES else "Fence.tscn"
    fence = scene.res("PackedScene", props + frame["fence"])
    points = ", ".join(f"{tidy(x)}, {tidy(z)}" for x, z in [*corners, corners[0]])
    scene.node('[node name="Outline" type="Node3D" parent="Boundary"]', script=script, points=f"PackedVector2Array({points})")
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

    for start, end in zip(corners, [*corners[1:], corners[0]]):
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
    for x0, x1, z0, _ in columns:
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
