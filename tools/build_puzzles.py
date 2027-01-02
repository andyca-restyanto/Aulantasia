"""Menulis dialog teka-teki dungeon ke `data/json/dialogue.json` dan membuktikan semuanya bisa diselesaikan.

    python tools/build_puzzles.py            # periksa, lalu tulis
    python tools/build_puzzles.py --check    # hanya periksa

Petunjuknya berupa aturan yang harus disimpulkan pemain, bukan jawabannya. Tiap teka-teki urutan diuji dengan
mencoba semua kemungkinan: petunjuknya harus menyisakan tepat satu jawaban. Yang punya keadaan (pintu air, kolam,
lentera, lava, bak air) ditelusuri dari setiap keadaan: jalan keluarnya harus selalu bisa dicapai, jadi pemain dan
simpanan lama tidak pernah buntu.

Flag yang membuka jalan tidak pernah diganti, supaya scene, cerita, dan simpanan tetap cocok. Flag bantu
teka-teki berawalan `pz_`. Dialog lain di file itu tidak disentuh.
"""
import collections
import itertools
import json
import sys
from pathlib import Path

PATH = Path(__file__).resolve().parents[1] / "data/json/dialogue.json"
DIALOGUES = {}
LEAVE = "Biarkan dulu."


# --- Bentuk dasar ---

def on(*flags):
    return [{"type": "set_flag", "flag_name": flag, "value": True} for flag in flags]


def off(*flags):
    return [{"type": "set_flag", "flag_name": flag, "value": False} for flag in flags]


def flip(*flags):
    return [{"type": "toggle_flag", "flag_name": flag} for flag in flags]


def when(required=(), blocked=()):
    condition = {}
    if required:
        condition["required_flags"] = list(required)
    if blocked:
        condition["blocked_by_flags"] = list(blocked)
    return condition


def choice(label, to=None, condition=None, actions=None):
    entry = {"label": label, "next_node": to}
    if condition:
        entry["condition"] = condition
    if actions:
        entry["actions"] = actions
    return entry


def node(node_id, text, to=None, condition=None, actions=None, choices=None):
    assert len(text) <= 135, f"terlalu panjang ({len(text)}): {text}"
    entry = {"node_id": node_id, "speaker_id": "narrator", "speaker_name": "", "emotion": "neutral",
             "portrait_side": "left", "text": text, "next_node": to}
    if condition:
        entry["condition"] = condition
    if choices:
        entry["choices"] = choices
    if actions:
        entry["actions"] = actions
    return entry


def write(dialogue_id, nodes):
    ids = [entry["node_id"] for entry in nodes]
    assert len(ids) == len(set(ids)), dialogue_id
    for entry in nodes:
        for target in [entry["next_node"]] + [c["next_node"] for c in entry.get("choices", [])]:
            assert target is None or target in ids, (dialogue_id, target)
    DIALOGUES[dialogue_id] = nodes


def note(dialogue_id, *lines):
    """Papan atau catatan: beberapa baris berurutan."""
    write(dialogue_id, lines_to_nodes(lines))


def lines_to_nodes(lines, last=None, first="start"):
    ids = [first if i == 0 else f"{first}_{i + 1}" for i in range(len(lines))]
    return [node(ids[i], line, ids[i + 1] if i + 1 < len(lines) else last) for i, line in enumerate(lines)]


def only_answer(name, symbols, length, rule, answer):
    found = ["".join(c) for c in itertools.product(symbols, repeat=length) if rule("".join(c))]
    assert found == [answer], (name, found)
    print(f"{name}: {len(symbols) ** length} kemungkinan, satu jawaban")


def no_repeat(order):
    return all(a != b for a, b in zip(order, order[1:]))


def always_solvable(name, states, moves, is_done, start):
    """Semua keadaan harus bisa sampai ke akhir; mengembalikan jumlah langkah terpendek dari `start`."""
    previous = collections.defaultdict(set)
    for state in states:
        if not is_done(state):
            for target in moves(state):
                previous[target].add(state)
    distance = {state: 0 for state in set(states) | set(previous) if is_done(state)}
    queue = collections.deque(distance)
    while queue:
        target = queue.popleft()
        for state in previous[target]:
            if state not in distance:
                distance[state] = distance[target] + 1
                queue.append(state)
    assert set(states) <= set(distance), (name, set(states) - set(distance))
    print(f"{name}: {distance[start]} langkah terpendek, tidak ada keadaan buntu")
    return distance[start]


# --- Teka-teki urutan ---

class Sequence:
    """Menekan beberapa benda menurut `order`. Salah atau benar baru ketahuan setelah langkah terakhir, jadi
    jawabannya tidak bisa dicari satu per satu. Hitungannya `pz_{key}_{n}`, tanda keliru `pz_{key}_wrong`."""

    def __init__(self, key, order, actions, step, success, failure):
        self.order, self.actions = order, actions
        self.step, self.success, self.failure = step, success, failure
        self.counts = [f"pz_{key}_{n}" for n in range(1, len(order))]
        self.wrong = f"pz_{key}_wrong"

    def press(self, symbol, label):
        """Pilihan menekan `symbol`, satu untuk tiap hitungan; hanya satu yang terlihat."""
        entries, last = [], len(self.order) - 1
        for count, expected in enumerate(self.order):
            here = [self.counts[count - 1]] if count else []
            blocked = [] if count else self.counts
            if count < last:
                actions = off(*here) + on(self.counts[count]) + ([] if symbol == expected else on(self.wrong))
                entries.append(choice(label, f"count_{count + 1}", when(here, blocked), actions))
            elif symbol == expected:
                entries.append(choice(label, "open", when(here, [self.wrong])))
                entries.append(choice(label, "failed", when(here + [self.wrong])))
            else:
                entries.append(choice(label, "failed", when(here)))
        return entries

    def reset(self):
        """Mengulang dari awal; hanya terlihat setelah ada yang ditekan."""
        return [choice("Ulangi dari awal.", "cleared", when([flag])) for flag in self.counts]

    def results(self, after=None):
        clear = off(*self.counts, self.wrong)
        total = len(self.order)
        return [node(f"count_{n}", self.step.format(n=n, total=total), after) for n in range(1, total)] + [
            node("failed", self.failure, after, actions=clear),
            node("cleared", "Semuanya kembali ke posisi semula.", after, actions=clear),
            node("open", self.success, actions=clear + on(*self.actions))]


def sequence_buttons(sequence, buttons, label, trail=None):
    """Tiap benda punya dialognya sendiri: `buttons` berisi simbol ke (dialog, teks)."""
    for symbol, (dialogue_id, text) in buttons.items():
        write(dialogue_id, [node("start", text, choices=sequence.press(symbol, label) + sequence.reset() + [choice(LEAVE)])]
              + sequence.results())


def sequence_panel(dialogue_id, sequence, text, clues, buttons, question, read="Baca ukirannya.", use="Coba tekan."):
    """Semua benda ada di satu dialog, beserta petunjuknya."""
    choices = [entry for symbol, label in buttons.items() for entry in sequence.press(symbol, label)]
    write(dialogue_id, [
        node("start", text, choices=[choice(read, "clue"), choice(use, "menu"), choice(LEAVE)])]
        + lines_to_nodes(clues, "menu", "clue")
        + [node("menu", question, choices=choices + sequence.reset() + [choice("Berhenti dulu.")])]
        + sequence.results("menu"))


# --- Chapter 3: palang Aethel-Crown ---

def crown_bolt():
    order = "SKPM"
    only_answer("Palang Aethel-Crown", "KPMS", 4, lambda q: (
        set(q) == set("KPMS") and q[0] != "K" and q.index("P") == q.index("K") + 1
        and q.index("S") < q.index("M") and q[3] != "P"), order)
    sequence = Sequence("crown", order, ["ch3_crown_seal_open"], "Batunya masuk ke dalam dinding. ({n} dari {total})",
                        "Palang besinya terbuka! Sekarang kalian bisa langsung menuju galeri dan mata airnya dari sini.",
                        "Keempat batu keluar lagi, dan palangnya tidak bergerak. Urutannya salah.")
    sequence_panel("field_ch3_crown_bolt", sequence,
                   "Palang besi menahan pintu emas ini. Di sampingnya ada empat batu bergambar dan sebuah ukiran.",
                   ["Ukiran arsitek: \"Empat batu, masing-masing ditekan satu kali. Kerajaan ini tidak dimulai dari mahkota.\"",
                    "\"Pedang selalu datang tepat sesudah mahkota, tetapi pedang bukan akhir kerajaan.\"",
                    "\"Sungai sudah mengalir jauh sebelum menara berdiri.\""],
                   {"K": "Tekan batu mahkota.", "P": "Tekan batu pedang.", "M": "Tekan batu menara.", "S": "Tekan batu sungai."},
                   "Batu mana yang ditekan?")


# --- Chapter 4 ---

def salt_vault():
    """Empat pintu kanal; tiap roda membalik beberapa pintu sekaligus. Semuanya harus tertutup."""
    wheels = {"A": (1, 2, 4), "B": (2, 3), "C": (1, 3), "D": (3, 4)}
    gates = [f"pz_vault_gate_{n}" for n in range(1, 5)]
    opened = "ch4_vault_sluice_1"

    def moves(state):
        return [tuple(v ^ (i + 1 in hit) for i, v in enumerate(state)) for hit in wheels.values()]
    states = list(itertools.product((False, True), repeat=4))
    assert always_solvable("Gudang Garam", states, moves, all, (False,) * 4) >= 3
    nodes = [
        node("start", "Ada empat roda di dinding. Di atasnya tergambar empat pintu kanal, bernomor satu sampai empat.",
             choices=[choice("Baca tulisan di dinding.", "clue"), choice("Periksa roda dan pintunya.", "done"), choice(LEAVE)]),
        node("clue", "Tulisannya: \"Air di ruang sebelah baru surut kalau keempat pintu tertutup.\"", "clue_2"),
        node("clue_2", "\"Satu roda menggerakkan beberapa pintu sekaligus. Yang terbuka akan tertutup, dan yang tertutup akan terbuka.\"", "done"),
        node("done", "Keempat pintu tertutup! Air di ruang sebelah mulai surut, dan jalannya bisa dilewati.", "state_0", when(gates), on(opened))]
    shown = [state for state in states if not all(state)]
    for n, state in enumerate(shown):
        text = "Pintu " + ", ".join(f"{i + 1} {'tertutup' if v else 'terbuka'}" for i, v in enumerate(state)) + "."
        nodes.append(node(f"state_{n}", text, f"state_{n + 1}" if n + 1 < len(shown) else "menu", when(
            [g for g, v in zip(gates, state) if v], [g for g, v in zip(gates, state) if not v])))
    nodes.append(node("menu", "Roda mana yang diputar?", None, when(blocked=[opened]), choices=[
        choice(f"Putar roda {name}.", "done", actions=flip(*(gates[i - 1] for i in hit))) for name, hit in wheels.items()]
        + [choice("Berhenti dulu.")]))
    write("field_ch4_salt_vault_sluice", nodes)


def sunken_pool():
    order = "GHGPS"
    only_answer("Kolam Bulan", "SHPG", 5, lambda q: (
        set(q) == set("SHPG") and q.count("G") == 2 and q[0] == "G" and q[2] == "G" and q[1] != "P" and "GPS" in q), order)
    sequence = Sequence("pool", order, ["ch4_pool_drained"], "Batunya tenggelam, dan air beriak sebentar. ({n} dari {total})",
                        "Pintu airnya terbuka! Airnya turun, dan akar pohon yang bisa diinjak mulai terlihat.",
                        "Semua batu muncul lagi, dan airnya tetap tinggi. Urutannya salah.")
    sequence_panel("field_ch4_sunken_pool_lever", sequence,
                   "Pintu air tua dengan empat batu bergambar bulan: gelap, sabit, separuh, dan purnama.",
                   ["Ukiran klan: \"Tekan lima kali. Semua batu dipakai. Malam pertama selalu gelap, dan gelap datang dua kali.\"",
                    "\"Di antara kedua malam gelap hanya ada satu bulan, dan bulan itu bukan purnama.\"",
                    "\"Purnama datang tepat sesudah gelap, dan sabit datang tepat sesudah purnama.\""],
                   {"G": "Tekan bulan gelap.", "S": "Tekan bulan sabit.", "H": "Tekan bulan separuh.", "P": "Tekan bulan purnama."},
                   "Batu mana yang ditekan?")


def grey_mine():
    """Lima wesel. Aturan mandor berlapis: angin, kecuali ada air; kalau pilihannya berbau gas, ambil yang terang."""
    lanes = ("Kiri", "Tengah", "Kanan")
    junctions = [  # (ada suara air, berangin, terang, gelap, berbau gas), nomor lorong
        (False, 0, 1, 2, None), (True, 2, 0, 1, None), (False, 0, 1, 2, 0), (True, 1, 0, 2, 2), (False, 2, 0, 1, 0)]

    def answer(junction):
        water, windy, bright, dark, gas = junction
        picked = dark if water else windy
        return bright if picked == gas else picked

    def describe(number, junction):
        water, windy, bright, dark, gas = junction
        parts = []
        for lane, name in enumerate(lanes):
            words = ["berangin"] * (lane == windy) + ["terang"] * (lane == bright) + ["gelap"] * (lane == dark) + ["berbau gas"] * (lane == gas)
            parts.append(f"{name} {' dan '.join(words)}.")
        return f"Wesel {number}. {'Terdengar suara air.' if water else 'Tidak ada suara air.'} {' '.join(parts)}"
    answers = [answer(j) for j in junctions]
    assert len(set(answers)) == 3
    print(f"Tambang Kelabu: {3 ** len(junctions)} kemungkinan, satu jawaban ({[lanes[a] for a in answers]})")
    nodes = [
        node("start", "Lori macet di tengah rel. Sebelum remnya dilepas, lima wesel harus mengarahkannya ke jalur kosong.",
             choices=[choice("Baca aturan mandor.", "clue"), choice("Atur weselnya.", "ok_1"), choice(LEAVE)]),
        node("clue", "Aturan mandor: \"Ikuti lorong yang berangin. Tetapi kalau terdengar suara air, ambil lorong yang gelap.\"", "clue_2"),
        node("clue_2", "\"Kalau lorong pilihanmu berbau gas, jangan masuk! Ambil lorong yang terang.\"", "start")]
    for n, junction in enumerate(junctions, start=1):
        for path in ("ok", "bad"):
            if (n, path) == (1, "bad"):
                continue
            options = []
            for lane, name in enumerate(lanes):
                good = path == "ok" and lane == answers[n - 1]
                last = "open" if good else "failed"
                options.append(choice(f"{name}.", last if n == len(junctions) else f"{'ok' if good else 'bad'}_{n + 1}"))
            nodes.append(node(f"{path}_{n}", describe(n, junction), choices=options))
    nodes += [node("failed", "Remnya dilepas. Lori masuk ke jalan buntu, lalu meluncur kembali dan macet di tempat semula.", "start"),
              node("open", "Lori itu meluncur jauh ke barat tanpa berhenti. Sekarang relnya bisa dilewati.", actions=on("ch4_mine_cart_moved"))]
    write("field_ch4_grey_mine_cart", nodes)


def towers():
    step = "Cermin berputar dan memantulkan cahaya. ({n} dari {total})"
    success = "Cahayanya berjalan dari cermin ke cermin dan mengenai pintu. Pintu itu terbuka!"
    failure = "Cahayanya meleset, dan semua cermin kembali ke posisi semula. Urutannya salah."
    only_answer("Tujuh Menara 2", "FIS", 4, lambda q: (
        q[0] == q[3] and set(q) == set("FIS") and q[3] != "S"
        and all(i > 0 and q[i - 1] == "S" for i, c in enumerate(q) if c == "I")), "FSIF")
    note("field_ch4_tower_plaque_2",
         "Prasasti di lantai: \"Putar cermin empat kali. Ketiga cermin harus dipakai.\"",
         "\"Cahaya pulang ke cermin tempat ia berangkat, tetapi ia tidak pernah pulang ke senja.\"",
         "\"Siang selalu diputar tepat sesudah senja.\"")
    sequence = Sequence("tower_2", "FSIF", ["ch4_tower_2_lit"], step, success, failure)
    sequence_buttons(sequence, {"F": ("field_ch4_tower_mirror_2_1", "Cermin bergambar fajar."),
                                "I": ("field_ch4_tower_mirror_2_2", "Cermin bergambar siang."),
                                "S": ("field_ch4_tower_mirror_2_3", "Cermin bergambar senja.")}, "Putar cerminnya.")
    only_answer("Tujuh Menara 4", "FISM", 5, lambda q: (
        set(q) == set("FISM") and q.count("M") == 2 and q.rindex("M") - q.index("M") == 2
        and q.index("F") < q.index("S") - 1 and q[0] not in "IM" and q[4] not in "IM"), "FMIMS")
    note("field_ch4_tower_plaque_4",
         "Prasasti di lantai: \"Putar cermin lima kali. Keempat cermin harus dipakai, dan malam dipakai dua kali.\"",
         "\"Di antara kedua malam hanya ada satu cermin. Siang dan malam tidak pernah menjadi yang pertama atau terakhir.\"",
         "\"Fajar selalu mendahului senja, tetapi keduanya tidak pernah berurutan.\"")
    sequence = Sequence("tower_4", "FMIMS", ["ch4_tower_4_lit"], step, success, failure)
    sequence_buttons(sequence, {"F": ("field_ch4_tower_mirror_4_1", "Cermin bergambar fajar."),
                                "I": ("field_ch4_tower_mirror_4_2", "Cermin bergambar siang."),
                                "S": ("field_ch4_tower_mirror_4_3", "Cermin bergambar senja."),
                                "M": ("field_ch4_tower_mirror_4_4", "Cermin bergambar malam.")}, "Putar cerminnya.")


# --- Chapter 5 ---

def dam():
    order = "SBPBS"
    only_answer("Bendungan", "PBS", 5, lambda q: (
        (q.count("S"), q.count("B"), q.count("P")) == (2, 2, 1) and no_repeat(q) and q[0] == q[4] == "S"), order)
    note("field_ch5_dam_note",
         "Ada catatan di papan: \"Lima tali menahan tumpukan kayu. Batang besar dan batang bengkok masing-masing diikat dua tali.\"",
         "\"Jangan melepas dua tali dari batang yang sama berturut-turut, nanti batangnya terguling.\"",
         "\"Tali pertama dan tali terakhir adalah milik batang yang paling berat.\"")
    sequence = Sequence("dam", order, ["ch5_dam_logs_open"], "Satu tali terlepas, dan tumpukannya bergeser. ({n} dari {total})",
                        "Tali terakhir terlepas, dan semua batang hanyut terbawa arus. Jalan di depan sudah terbuka!",
                        "Batang kayunya terguling dan tersangkut lagi. Kelima talinya harus diikat ulang.")
    sequence_buttons(sequence, {"P": ("field_ch5_dam_log_1", "Kerekan ini menahan batang kayu yang pendek."),
                                "B": ("field_ch5_dam_log_2", "Kerekan ini menahan batang kayu yang bengkok."),
                                "S": ("field_ch5_dam_log_3", "Kerekan ini menahan batang kayu yang paling besar.")}, "Lepaskan satu tali.")


def granary():
    """Tiga ban dengan dua kecepatan. Muatannya tidak tertulis; pemain membacanya dari jarum timbangan."""
    loads, target = ((2, 5), (3, 7), (4, 9)), 13
    right = [c for c in itertools.product(range(3), repeat=3) if sum(([0] + list(l))[k] for l, k in zip(loads, c)) == target]
    assert right == [(1, 2, 1)], right
    print("Lumbung: 27 kemungkinan, satu jawaban")
    belts = [f"ch5_granary_belt_{n}" for n in (1, 2, 3)]
    fast = [f"pz_granary_fast_{n}" for n in (1, 2, 3)]
    opened = "ch5_granary_scale_open"
    note("field_ch5_granary_note",
         f"Papan petunjuk: \"Pintu terbuka kalau berat di timbangan TEPAT {target} karung.\"",
         "\"Tiap ban bisa berjalan pelan atau cepat, dan tiap ban membawa jumlah karung yang berbeda.\"",
         "\"Lihat dulu jarum timbangannya. Kalau tuas ditarik saat beratnya salah, semua ban mati.\"")
    for n, place in enumerate(("kiri", "tengah", "kanan")):
        belt, speed = belts[n], fast[n]
        write(f"field_ch5_granary_belt_{n + 1}", [
            node("start", f"Ban berjalan {place}. Ada tiga pilihan di tuasnya: mati, pelan, dan cepat.", choices=[
                choice("Jalankan pelan.", "slow", actions=on(belt) + off(speed)),
                choice("Jalankan cepat.", "fast", actions=on(belt, speed)),
                choice("Matikan.", "stop", actions=off(belt, speed)), choice(LEAVE)]),
            node("slow", f"Ban {place} berjalan pelan dan membawa karung ke timbangan."),
            node("fast", f"Ban {place} berjalan cepat dan membawa karung ke timbangan."),
            node("stop", f"Ban {place} berhenti.")])
    nodes = [node("start", "Timbangan raksasa yang terhubung ke pintu besi di depan.", choices=[
        choice("Lihat jarumnya.", "state_0"), choice("Tarik tuasnya.", "right"), choice(LEAVE)])]
    combos = list(itertools.product(range(3), repeat=3))
    for n, combo in enumerate(combos):
        weight = sum(([0] + list(l))[k] for l, k in zip(loads, combo))
        nodes.append(node(f"state_{n}", f"Jarumnya menunjuk angka {weight}.", f"state_{n + 1}" if n + 1 < len(combos) else None, when(
            [b for b, k in zip(belts, combo) if k] + [f for f, k in zip(fast, combo) if k == 2],
            [b for b, k in zip(belts, combo) if not k] + [f for f, k in zip(fast, combo) if k == 1])))
    nodes += [node("right", f"Beratnya tepat {target} karung. Pintu besinya terbuka!", "wrong",
                   when(belts + [fast[1]], [fast[0], fast[2]]), on(opened)),
              node("wrong", "Beratnya salah. Timbangannya terguncang, dan ketiga ban berhenti.", None,
                   when(blocked=[opened]), off(*belts, *fast))]
    write("field_ch5_granary_scale", nodes)


def roots():
    """Keran kiri selalu berputar. Keran tengah hanya bila kolam kiri keruh. Keran kanan hanya bila kolam tengah keruh
    dan kolam kiri bening. Seperti cincin berantai: kadang kolam yang sudah bening harus dikeruhkan lagi."""
    clear_a, murky_b, clear_c, opened = "ch5_roots_pool_a", "ch5_roots_pool_b_murky", "ch5_roots_pool_c", "ch5_roots_open"

    def moves(s):  # (a, b, c) keruh
        out = [(not s[0], s[1], s[2])]
        if s[0]:
            out.append((s[0], not s[1], s[2]))
        if s[1] and not s[0]:
            out.append((s[0], s[1], not s[2]))
        return out
    always_solvable("Akar Willow", list(itertools.product((False, True), repeat=3)), moves,
                    lambda s: not any(s), (True, False, True))
    note("field_ch5_roots_note",
         "Papan petunjuk: \"Ada tiga keran dan tiga kolam. Kalau ketiga kolam bening, jalannya terbuka.\"",
         "\"Tiap keran mengubah kolam di belakangnya: yang keruh menjadi bening, dan yang bening menjadi keruh.\"",
         "\"Keran hanya berputar kalau didorong air keruh dari kolam di sebelah kirinya. Keran paling kiri selalu berputar.\"",
         "\"Keran kanan lebih lemah. Kolam paling kiri harus bening dulu, supaya arusnya tidak terbagi.\"")
    rules = ((1, "kiri", clear_a, [choice("Putar kerannya.", "go", actions=flip(clear_a))]),
             (2, "tengah", murky_b, [choice("Putar kerannya.", "go", when(blocked=[clear_a]), flip(murky_b)),
                                      choice("Putar kerannya.", "stuck", when([clear_a]))]),
             (3, "kanan", clear_c, [choice("Putar kerannya.", "go", when([clear_a, murky_b]), flip(clear_c)),
                                     choice("Putar kerannya.", "stuck", when([murky_b], [clear_a])),
                                     choice("Putar kerannya.", "stuck", when(blocked=[murky_b]))]))
    for n, place, _, options in rules:
        write(f"field_ch5_roots_valve_{n}", [
            node("start", f"Keran batu {place}.", choices=options + [choice(LEAVE)]),
            node("stuck", "Kerannya macet. Airnya tidak cukup kuat untuk mendorongnya."),
            node("go", f"Kerannya berputar, dan warna air kolam {place} berubah.", "open"),
            node("open", "Ketiga kolam sudah bening! Akar yang menutup jalan mulai terbuka.", None,
                 when([clear_a, clear_c], [murky_b]), on(opened))])


def ruins():
    order = "WPUBW"
    only_answer("Batu Jalan", "UWBP", 5, lambda q: (
        set(q) == set("UWBP") and q[0] == q[4] == "W" and "UW" not in q and "WU" not in q and q.index("P") < q.index("B")), order)
    note("field_ch5_ruins_note",
         "Tulisan di lantai: \"Setiap Batu Jalan punya pasangan. Pasangan terakhir masih padam, dan hanya inti kristal yang bisa menyalakannya.\"",
         "\"Sentuh lima gambar di inti kristal, seperti perjalanan kafilah. Semua gambar harus dipakai.\"",
         "\"Kafilah berangkat dari sumur dan pulang ke sumur. Unta tidak pernah berdiri di samping sumur.\"",
         "\"Kafilah melewati pasir lebih dulu, baru kemudian melihat bintang.\"")
    sequence = Sequence("ruins", order, ["ch5_ruins_heart_lit"], "Gambarnya menyala redup. ({n} dari {total})",
                        "Cahaya biru mengalir ke ruang sebelah. Pasangan Batu Jalan yang terakhir sekarang menyala!",
                        "Semua gambar padam. Urutannya salah.")
    buttons = {"U": "Sentuh gambar unta.", "W": "Sentuh gambar sumur.", "B": "Sentuh gambar bintang.", "P": "Sentuh gambar pasir."}
    write("field_ch5_ruins_heart", [
        node("start", "Inti kristal. Lambang di tangan Raiden terasa hangat. Ada empat gambar di permukaannya, dan semuanya padam.",
             choices=[choice("Sentuh gambarnya.", "menu"), choice(LEAVE)]),
        node("menu", "Gambar mana yang disentuh?", choices=[
            entry for symbol, label in buttons.items() for entry in sequence.press(symbol, label)]
            + sequence.reset() + [choice("Berhenti dulu.")])] + sequence.results("menu"))


def furnace():
    """Roda satu menukar saluran 1 dan 3, roda tiga menukar 1 dan 2, dan keduanya menggeser klep. Roda dua menukar 2 dan
    3 selama klepnya tertutup, atau 1 dan 2 selama terbuka. Ruang pemain ikut dihitung: lava menutup jalannya."""
    valve = "pz_furnace_valve"
    swaps = {(1, False): ((1, 3), True), (1, True): ((1, 3), True), (2, False): ((2, 3), False),
             (2, True): ((1, 2), False), (3, False): ((1, 2), True), (3, True): ((1, 2), True)}

    def turn(wheel, lava, is_open):
        (a, b), shifts = swaps[wheel, is_open]
        return {a: b, b: a}.get(lava, lava), is_open != shifts

    def moves(state):
        room, lava, is_open = state
        out = [(room, *turn(room, lava, is_open))]
        for step in (-1, 1):
            channel = room if step == 1 else room - 1
            if 1 <= channel <= 3 and channel != lava:
                out.append((room + step, lava, is_open))
        return out
    states = list(itertools.product((1, 2, 3), (1, 2, 3), (False, True)))
    assert always_solvable("Tungku Purba", states, moves, lambda s: s[0] == 4, (1, 1, False)) >= 12
    note("field_ch5_furnace_note",
         "Papan petunjuk: \"Lava selalu mengisi satu saluran. Tiap roda menukar isi dua saluran.\"",
         "\"Roda satu: saluran satu dan tiga. Roda tiga: saluran satu dan dua. Setiap kali diputar, keduanya ikut menggeser klep.\"",
         "\"Roda dua mengikuti klep. Klep tertutup: saluran dua dan tiga. Klep terbuka: saluran satu dan dua.\"",
         "\"Kadang kalian harus kembali ke roda sebelumnya untuk bisa maju.\"")
    cold, hot_2, hot_3 = "ch5_furnace_1_cold", "ch5_furnace_2_hot", "ch5_furnace_3_hot"
    lava_at = {1: ([], [cold]), 2: ([hot_2], []), 3: ([hot_3], [])}
    place = {1: "satu, di barat", 2: "dua, di tengah", 3: "tiga, di timur"}
    for wheel in (1, 2, 3):
        options, results = [], {}
        for lava, is_open in itertools.product((1, 2, 3), (False, True)):
            target, after = turn(wheel, lava, is_open)
            required, blocked = lava_at[lava]
            actions = (on(valve) if after else off(valve)) if after != is_open else []
            actions += (on if target != 1 else off)(cold) + (on if target == 2 else off)(hot_2) + (on if target == 3 else off)(hot_3)
            key = f"to_{target}" if target != lava else f"stay_{lava}"
            results[key] = (f"Lava pindah ke saluran {place[target]}." if target != lava
                            else f"Rodanya berputar, tetapi lavanya tetap di saluran {place[lava]}.")
            options.append(choice("Putar rodanya.", key, when(
                required + [valve] * is_open, blocked + [valve] * (not is_open)), actions))
        write(f"field_ch5_furnace_wheel_{wheel}", [
            node("start", f"Roda pengatur lava bernomor {['satu', 'dua', 'tiga'][wheel - 1]}.", "closed"),
            node("closed", "Penunjuk klepnya: TERTUTUP.", "open", when(blocked=[valve]), choices=options + [choice(LEAVE)]),
            node("open", "Penunjuk klepnya: TERBUKA.", None, when([valve]), choices=options + [choice(LEAVE)])]
            + [node(key, text) for key, text in results.items()])


def halls():
    """Angkanya dijaga `CounterweightLifts.gd`: keranjang harus seberat bawaan pemain ditambah badannya (satu besi)."""
    rack, lifts = 9, 3
    good = []
    for carried in range(rack + 1):
        left = carried
        for _ in range(lifts):
            # taruh p besi: p = (left - p) + 1
            if left < 0 or (left + 1) % 2:
                left = -1
                break
            left -= (left + 1) // 2
        if left >= 0:
            good.append(carried)
    assert good == [7], good
    print("Lorong Seribu Palu: hanya membawa tujuh besi yang berhasil")
    note("field_ch5_halls_note",
         "Papan petunjuk: \"Lift hanya rata kalau kedua sisinya sama berat: keranjang di satu sisi, orang dan bawaannya di sisi lain.\"",
         "\"Anggap satu rombongan seberat satu besi. Jadi, yang tidak membawa apa-apa pun tetap punya berat.\"",
         "\"Besi di keranjang tertinggal di sana. Hitung dari lift yang paling jauh, baru ambil besinya.\"")


def shipyard():
    note("field_ch5_shipyard_note",
         "Papan petunjuk: \"Saat air surut, jalan pasir bisa dilewati. Saat air pasang, rakit bisa dilewati.\"",
         "\"Lautnya cepat berubah. Perhatikan bandul merah sebelum menyeberang. Tuas penahan air ada di ujung timur.\"")


def fortress():
    """Hanya lonceng besar yang dipukul tiga kali yang mengosongkan pos dari barat ke timur."""
    note("field_ch5_fort_note",
         "Jadwal jaga: \"Lonceng yang suaranya paling berat memulai pergantian dari barat, yaitu dari pintu masuk.\"",
         "\"Pukul sebanyak pos yang dijaga. Kalau jumlahnya salah, penjaga mengira itu tanda lain dan urutannya berubah. V.\"")
    for key, name, sound in (("small", "Lonceng kecil. Suaranya nyaring.", "Ting"), ("medium", "Lonceng sedang. Suaranya jernih.", "Teng"),
                             ("large", "Lonceng besar. Suaranya berat.", "Dong")):
        options = []
        for count in (1, 2, 3, 4):
            order = ("large" if count == 3 else "medium") if key == "large" else key
            options.append(choice(f"Pukul {['satu', 'dua', 'tiga', 'empat'][count - 1]} kali.", f"ring_{count}"))
            options[-1]["order"] = order
        nodes = [node("start", name, choices=[{k: v for k, v in o.items() if k != "order"} for o in options] + [choice(LEAVE)])]
        for count, option in enumerate(options, start=1):
            nodes.append(node(f"ring_{count}", " ".join([f"{sound}!"] * count) + " Para penjaga mulai berganti. Perhatikan pos yang kosong lebih dulu.",
                              actions=on(f"ch5_fort_bell_{option['order']}")))
        write(f"field_ch5_fort_bell_{key}", nodes)


# --- Chapter 6 ---

def greenhouse():
    """Tiap kuali butuh dua bahan berurutan. Salah satu keliru baru ketahuan setelah ketiganya diisi."""
    names = {"A": "Air dingin.", "K": "Abu kayu.", "G": "Garam."}
    pairs = ["".join(p) for p in itertools.permutations("AKG", 2)]
    found = [(red, blue, green) for red, blue, green in itertools.product(pairs, repeat=3)
             if sorted(red[0] + blue[0] + green[0]) == sorted(red[1] + blue[1] + green[1]) == ["A", "G", "K"]
             and "G" not in red and green[0] == "A"]
    assert found == [("KA", "GK", "AG")], found
    print(f"Rumah Kaca: {len(pairs) ** 3} kemungkinan, satu jawaban")
    answers = dict(zip(("red", "blue", "green"), found[0]))
    flags = [f"ch6_kettle_{key}_off" for key in answers]
    wrong = "pz_kettle_wrong"
    note("field_ch6_glass_note",
         "Catatan Varnok: \"Kabut di pintu timur berasal dari tiga kuali. Tiap kuali padam dengan dua bahan yang berbeda, dan urutannya penting.\"",
         "\"Tiap bahan menjadi bahan pertama di satu kuali, dan menjadi bahan kedua di kuali yang lain.\"",
         "\"Kuali merah meledak kalau terkena garam. Kuali hijau harus disiram air dingin dulu.\"",
         "\"Hasilnya baru terlihat setelah ketiga kuali diisi. Kalau satu saja keliru, semuanya menyala lagi.\"")
    for key, color in (("red", "merah"), ("blue", "biru"), ("green", "hijau")):
        nodes = [node("start", f"Kuali berasap {color}. Di sampingnya ada air dingin, abu kayu, dan garam. Bahan pertamanya apa?",
                      choices=[choice(text, f"first_{k}") for k, text in names.items()] + [choice(LEAVE)])]
        for first in names:
            nodes.append(node(f"first_{first}", "Sekarang bahan keduanya apa?", choices=[
                choice(text, "poured", actions=on(f"ch6_kettle_{key}_off") + ([] if first + second == answers[key] else on(wrong)))
                for second, text in names.items() if second != first] + [choice("Batalkan.")]))
        nodes += [node("poured", f"Kedua bahan larut, dan asap {color}nya menghilang.", "clear"),
                  node("clear", "Ketiga kuali tetap padam. Kabut kelabu di pintu timur menghilang.", "relight", when(flags, [wrong]), on("ch6_glass_fog_clear")),
                  node("relight", "Kualinya mendidih, dan ketiga kuali menyala lagi. Ada racikan yang keliru.", None, when(flags + [wrong]), off(*flags, wrong))]
        write(f"field_ch6_kettle_{key}", nodes)


def tomb():
    """Logika patungnya tetap di dialog `field_ch6_horse_*`; hanya sumpahnya yang harus disimpulkan."""
    found = [c for c in itertools.product("TSB", repeat=3)  # putih, hitam, merah
             if len(set(c)) == 3 and c[2] not in "TB" and c[1] != "T"]
    assert found == [("T", "B", "S")], found
    print("Makam Penunggang: 27 kemungkinan, satu jawaban")
    note("field_ch6_tomb_note",
         "Sumpah penunggang tertulis di papan batu: \"Tiga kuda menjaga tiga arah. Tidak ada dua kuda yang menghadap arah yang sama.\"",
         "\"Kuda merah tidak pernah melihat matahari terbit, dan tidak pernah melihat matahari terbenam.\"",
         "\"Kuda hitam membelakangi fajar. Kuda putih menjaga arah yang tersisa.\"")


def workshop():
    """Dua tulisan di tiap peti. Satu peti selalu benar, satu selalu salah, dan satu campuran."""
    crates = {"merah": [("biru", False), ("hijau", False)], "biru": [("merah", True), ("biru", False)],
              "hijau": [("biru", True), ("hijau", False)]}
    found = [lens for lens in crates if sorted(sum((where == lens) == there for where, there in signs)
                                               for signs in crates.values()) == [0, 1, 2]]
    assert found == ["biru"], found
    print("Bengkel Dalam: tiga peti, satu jawaban")
    note("field_ch6_forge_note",
         "Papan perintah: \"Lensa meriam disimpan di salah satu dari tiga peti: merah, biru, atau hijau. Tiap peti punya dua tulisan.\"",
         "\"Di satu peti, kedua tulisannya benar. Di satu peti, kedua tulisannya salah.\"",
         "\"Di peti yang tersisa, satu tulisannya benar dan satu lagi salah. Tertanda, Falk.\"",
         "Di bawahnya tertulis: \"Peti yang salah akan membunyikan tanda bahaya.\"")
    for color, signs in crates.items():
        text = " ".join(f"Lensa {'ada' if there else 'tidak ada'} di peti {where}." for where, there in signs)
        PATCHES.append((f"field_ch6_crate_{dict(merah='red', biru='blue', hijau='green')[color]}", "start", f"Peti {color}. Tulisannya: \"{text}\""))


def canal():
    """Pintu bawah tertekan air tinggi, jadi airnya dibuang dulu; rakit masuk, pintu ditutup, lalu air dinaikkan."""
    low, touched, inside, wait, raised = "pz_lock_low", "ch6_lock_touched", "ch6_lock_inside", "ch6_lock_wait", "ch6_lock_raised"
    graph = {"high": {"low", "high"}, "low": {"in", "high", "low"}, "in": {"wait", "low"}, "wait": {"in", "up", "wait"}, "up": set()}
    always_solvable("Kanal Bawah", list(graph), lambda s: graph[s], lambda s: s == "up", "high")
    here = {"high": ([], [low, touched]), "low": ([low], [touched]), "in": ([inside], []), "wait": ([wait], [])}
    done = choice("Putar rodanya.", "raised", when([raised]))

    def wheel(dialogue_id, text, directions, results):
        options = [choice(label, to, when(*here[state]), actions) for label, cases in directions
                   for state, (to, actions) in cases.items()]
        write(dialogue_id, [node("start", text, choices=options + [done, choice(LEAVE)])]
              + [node(key, value) for key, value in results.items()]
              + [node("raised", "Rakitnya sudah setinggi jalan. Kalian bisa menyeberang ke timur.")])
    wheel("field_ch6_lock_red", "Roda merah. Roda ini membuka dan menutup pintu bawah kanal.", [("Putar rodanya.", {
        "high": ("pressed", []), "low": ("enter", on(touched, inside)), "in": ("shut", off(inside) + on(wait)),
        "wait": ("reopen", off(wait) + on(inside))})], {
        "pressed": "Pintunya tidak bergerak. Air yang tinggi di dalam kanal menekannya dari dalam.",
        "enter": "Pintu bawah terbuka, dan sebuah rakit masuk ke kanal terbawa arus.",
        "shut": "Pintu bawah menutup, dan rakitnya terkurung di dalam kanal.",
        "reopen": "Pintu bawah terbuka lagi. Rakitnya masih ada di dalam kanal."})
    wheel("field_ch6_lock_blue", "Roda biru. Roda ini mengatur air di dalam kanal, dan bisa diputar ke dua arah.", [
        ("Putar ke kiri.", {"high": ("drain", on(low)), "low": ("empty", []), "in": ("adrift", off(inside, touched) + on(low)),
                            "wait": ("empty", [])}),
        ("Putar ke kanan.", {"high": ("full", []), "low": ("fill", off(low)), "in": ("leak", off(inside, touched) + on(low)),
                             "wait": ("rise", off(wait) + on(raised))})], {
        "drain": "Air di dalam kanal turun sampai setinggi sungai.",
        "empty": "Airnya sudah serendah sungai dan tidak bisa turun lagi.",
        "full": "Kanalnya sudah penuh. Airnya tidak bisa naik lagi.",
        "fill": "Air mengalir masuk sampai kanalnya penuh. Tidak ada rakit yang ikut naik.",
        "adrift": "Arusnya menarik rakit keluar lewat pintu yang terbuka. Pintu bawahnya lalu menutup sendiri.",
        "leak": "Air masuk, lalu keluar lagi lewat pintu yang terbuka dan menghanyutkan rakitnya. Pintu bawahnya menutup sendiri.",
        "rise": "Air mengalir masuk. Pelan-pelan rakitnya naik sampai setinggi jalan!"})
    note("field_ch6_canal_note",
         "Papan juru kanal: \"Roda merah untuk pintu bawah, roda biru untuk air. Rakitnya menunggu di sungai, di luar pintu bawah.\"",
         "\"Pintu tidak akan terbuka selama air di dalam lebih tinggi daripada sungai.\"",
         "\"Air tidak akan naik selama masih ada jalan keluar, dan rakit selalu ikut arus.\"")


def moths():
    """Katup lentera saling terhubung. Keadaan = (barat, tengah, timur) menyala."""
    west, middle_out, east_out = "ch6_moth_west_lit", "ch6_moth_middle_out", "ch6_moth_east_out"
    opened = "ch6_split_forest_gate_open"

    def press(valve, s):
        w, m, e = s
        if valve == 0:
            return s if m else (not w, m, e)
        if valve == 1:
            return s if e else (not w, not m, e)
        return (w, not m, not e) if w else (w, not m, e)
    states = list(itertools.product((False, True), repeat=3))
    assert always_solvable("Suar Hutan", states, lambda s: [press(v, s) for v in range(3)],
                           lambda s: s == (True, False, False), (False, True, True)) >= 5
    flags = (west, middle_out, east_out)
    go, stuck = "Putar katupnya.", "stuck"
    valves = {
        "west": ("barat", [choice(go, stuck, when(blocked=[middle_out])), choice(go, "moved", when([middle_out]), flip(west))]),
        "middle": ("tengah", [choice(go, stuck, when(blocked=[east_out])), choice(go, "moved", when([east_out]), flip(west, middle_out))]),
        "east": ("timur", [choice(go, "moved", when([west]), flip(middle_out, east_out)),
                           choice(go, "moved", when(blocked=[west]), flip(middle_out))])}
    for key, (place, options) in valves.items():
        write(f"field_ch6_moth_{key}", [
            node("start", f"Katup minyak di bawah lentera {place}. Pipanya bercabang ke lentera lain.", choices=options + [choice(LEAVE)]),
            node("stuck", "Katupnya macet. Tekanan minyak dari lentera lain menahannya."),
            node("moved", "Minyak mengalir di dalam pipa. Lentera yang padam dan yang menyala sudah berubah.", "open"),
            node("open", "Semua ngengat berkumpul di lentera barat. Gerbang timur sekarang bersih, dan jalannya terbuka.", None,
                 when(flags), on(opened))])
    note("field_ch6_split_forest_note",
         "Catatan penjaga: \"Ngengat selalu terbang ke lentera yang menyala. Jauhkan semuanya dari gerbang timur.\"",
         "\"Cukup satu lentera yang menyala, yaitu yang paling jauh dari gerbang.\"",
         "\"Katup barat macet selama lentera tengah menyala. Katup tengah macet selama lentera timur menyala.\"",
         "\"Katup timur tidak pernah macet, tetapi hasilnya berbeda kalau lentera barat sedang menyala.\"")


def watch():
    order = "GMDMG"
    only_answer("Suar Bukit", "GDM", 5, lambda q: (
        (q.count("G"), q.count("M"), q.count("D")) == (2, 2, 1) and no_repeat(q) and q[0] != "M" and q[4] != "M"
        and "DM" in q and q.index("M") < q.index("D")), order)
    sequence = Sequence("watch", order, ["ch6_split_hill_gate_open"], "Klik! Tuasnya terkunci di bawah. ({n} dari {total})",
                        "Klik! Semua kunci terbuka, dan gerbang timur terangkat.",
                        "Semua tuas kembali ke atas, dan gerbangnya tidak bergerak. Urutannya salah.")
    sequence_buttons(sequence, {"G": ("field_ch6_watch_gate", "Tuas bertanda GERBANG."),
                                "D": ("field_ch6_watch_store", "Tuas bertanda GUDANG."),
                                "M": ("field_ch6_watch_tower", "Tuas bertanda MENARA.")}, "Tarik tuasnya.")
    note("field_ch6_split_hill_note",
         "Papan jaga: \"Semalam ada lima giliran jaga. Gerbang dijaga dua kali, menara dua kali, dan gudang satu kali.\"",
         "\"Tidak ada tempat yang dijaga dua giliran berturut-turut. Menara tidak pernah mendapat giliran pertama atau terakhir.\"",
         "\"Sebelum gudang dijaga, menara harus sudah pernah dijaga. Tepat sesudah gudang, kembali ke menara.\"",
         "Di bawahnya tertulis: \"Tarik tuas menurut giliran jaga.\"")


def floats():
    """Roda merah menggandakan air, roda biru menambah satu garis. Mesin hanya memeriksa pada putaran kelima."""
    turns, goal, top = 5, 3, 4
    counts = [f"pz_float_turn_{n}" for n in range(1, turns)]
    water, levels = "ch6_float_water", [f"ch6_float_{n}" for n in range(1, top + 1)]
    opened = "ch6_split_coast_gate_open"

    def turn(wheel, state):
        count, level = state
        level = level * 2 if wheel == "red" else level + 1
        if level > top:
            return "overflow"
        if count + 1 == turns:
            return "open" if level == goal else "dumped"
        return count + 1, level
    starts = [(0, level) for level in range(top + 1)]
    states, queue = set(starts), list(starts)
    while queue:
        state = queue.pop()
        for wheel in ("red", "blue"):
            target = turn(wheel, state)
            if isinstance(target, tuple) and target not in states:
                states.add(target)
                queue.append(target)
    resets = {"overflow": (0, 0), "dumped": (0, 0)}
    always_solvable("Suar Pesisir", sorted(states), lambda s: [
        resets.get(t, t) if not isinstance(t, tuple) else t for t in (turn(w, s) for w in ("red", "blue"))],
        lambda s: s == "open", (0, 0))
    words = ("kosong", "di garis satu", "di garis dua", "di garis tiga", "di garis empat")
    clear = off(*counts, water, *levels)
    for wheel, text in (("red", "Roda merah. Roda ini menggandakan air di dalam bak."), ("blue", "Roda biru. Roda ini menambah air satu garis.")):
        options, results = [], {}
        for count, level in sorted(states):
            target = turn(wheel, (count, level))
            condition = when(([counts[count - 1]] if count else []) + ([levels[level - 1]] if level else []),
                             ([] if count else counts) + ([] if level else [water]))
            if not isinstance(target, tuple):
                options.append(choice("Putar rodanya.", target, condition))
                continue
            actions = (off(counts[count - 1]) if count else []) + on(counts[count])
            if target[1] != level:
                actions += (off(levels[level - 1]) if level else on(water)) + on(levels[target[1] - 1])
            key = f"turn_{target[0]}_{target[1]}"
            results[key] = f"Putaran ke-{target[0]} dari {turns}. Baknya sekarang {words[target[1]]}."
            options.append(choice("Putar rodanya.", key, condition, actions))
        write(f"field_ch6_float_{wheel}", [node("start", text, choices=options + [choice(LEAVE)])]
              + [node(key, value) for key, value in results.items()] + [
            node("overflow", "Airnya meluap! Mesinnya menguras bak sampai kosong, dan hitungannya mulai dari awal.", actions=clear),
            node("dumped", "Putaran kelima. Airnya tidak tepat di garis emas, jadi mesinnya menguras bak sampai kosong.", actions=clear),
            node("open", "Putaran kelima. Airnya tepat di garis emas, dan gerbang timur terbuka!",
                 actions=clear + on(water, levels[goal - 1], opened))])
    note("field_ch6_split_coast_note",
         "Petunjuk mesin: \"Gerbang terbuka kalau air tepat di garis emas, yaitu garis ketiga, pada putaran kelima.\"",
         "\"Roda merah menggandakan air. Roda biru menambah satu garis. Baknya hanya muat empat garis.\"",
         "\"Setiap putaran dihitung, walaupun airnya tidak berubah.\"")


# Dialog yang hanya satu barisnya diganti: (dialog, node, teks).
PATCHES = [("inspect_ch6_split_hill_gate", "start", "Gerbang ini dikunci tiga tuas. Aturannya tertulis di papan sebelah barat.")]


def main():
    for build in (crown_bolt, salt_vault, sunken_pool, grey_mine, towers, dam, granary, roots, ruins, furnace, halls,
                  shipyard, fortress, greenhouse, tomb, workshop, canal, moths, watch, floats):
        build()
    data = json.loads(PATH.read_text(encoding="utf-8"))
    dialogues = data["dialogues"]
    for dialogue_id, nodes in DIALOGUES.items():
        assert dialogue_id in dialogues, dialogue_id
        dialogues[dialogue_id]["nodes"] = nodes
    for dialogue_id, node_id, text in PATCHES:
        next(n for n in dialogues[dialogue_id]["nodes"] if n["node_id"] == node_id)["text"] = text
    print(f"{len(DIALOGUES)} dialog")
    if "--check" in sys.argv:
        return
    with PATH.open("w", encoding="utf-8", newline="\n") as file:
        file.write(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
