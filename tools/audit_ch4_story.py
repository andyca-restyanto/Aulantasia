"""Audit statis story Chapter 4, 5, atau 6: flag, pemicu scene, tujuan pintu, spawn, dan missable.

Jalankan dari root proyek: python tools/audit_ch4_story.py [--chapter 5|6] (bawaannya Chapter 4).
Tidak mengubah file apa pun. "Dibaca tetapi tidak pernah dinyalakan" berarti tahap yang
menunggu flag itu belum bisa dicapai: kontennya belum dibuat, atau namanya salah ketik.
"""
import json, os, re, sys, glob
ARGS = sys.argv[1:]
CHAPTER = 4
if '--chapter' in ARGS:
    at = ARGS.index('--chapter')
    CHAPTER = int(ARGS[at + 1])
    del ARGS[at:at + 2]
CH = f'ch{CHAPTER}'
CONTINENT = {4: 'eastern_map', 5: 'southern_map', 6: 'central_map'}[CHAPTER]
ROOT = ARGS[0] if ARGS else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
J = lambda n: json.load(open(os.path.join(ROOT, 'data/json', n), encoding='utf-8'))

dialogues = J('dialogue.json')['dialogues']
maps_raw = J('maps.json')
maps = maps_raw.get('maps', maps_raw)

set_flags = {}      # flag -> [sumber]
read_flags = {}     # flag -> [sumber]
FLAG_SET_KEYS = {'victory_flag', 'defeated_flag', 'arrived_flag', 'moved_flag', 'locked_flag', 'flag'}
FLAG_READ_KEYS = {'required_flag', 'required_flags', 'blocked_by_flag', 'blocked_by_flags', 'locked_by_flag', 'reopen_flag'}


def add(d, flag, src):
    if isinstance(flag, str) and flag:
        d.setdefault(flag, []).append(src)


def walk(obj, src):
    if isinstance(obj, dict):
        t = obj.get('type')
        if t in ('set_flag', 'toggle_flag') and 'flag_name' in obj:
            if obj.get('value', True):
                add(set_flags, obj['flag_name'], src)
        for k, v in obj.items():
            if k in FLAG_SET_KEYS and isinstance(v, str):
                add(set_flags, v, src)
            if k in FLAG_READ_KEYS:
                for f in (v if isinstance(v, list) else [v]):
                    add(read_flags, f, src)
            walk(v, src)
    elif isinstance(obj, list):
        for x in obj:
            walk(x, src)


for fn in glob.glob(os.path.join(ROOT, 'data/json/*.json')):
    data = json.load(open(fn, encoding='utf-8'))
    base = os.path.basename(fn)
    if base == 'dialogue.json':
        for did, d in data['dialogues'].items():
            walk(d, f'dialogue:{did}')
    else:
        walk(data, base)

# Flag yang dinyalakan GameState lewat missables (locked_flag sudah lewat FLAG_SET_KEYS).
# Flag di scene
scene_files = glob.glob(os.path.join(ROOT, 'scenes/**/*.tscn'), recursive=True)
issues = []
for fn in scene_files:
    rel = os.path.relpath(fn, ROOT).replace('\\', '/')
    txt = open(fn, encoding='utf-8').read()
    for m in re.finditer(r'^(\w+) = "([^"]*)"', txt, re.M):
        k, v = m.groups()
        if k in FLAG_READ_KEYS:
            add(read_flags, v, rel)
        if k in FLAG_SET_KEYS or k.endswith('_flag') and k not in FLAG_READ_KEYS:
            add(set_flags, v, rel)
    # Flag lewat array (part_flags dst.)
    for m in re.finditer(r'^(\w*flags?) = Array\[String\]\(\[([^\]]*)\]\)', txt, re.M):
        for f in re.findall(r'"([^"]+)"', m.group(2)):
            add(read_flags, f, rel)
# Flag yang dinyalakan kode GDScript
for fn in glob.glob(os.path.join(ROOT, 'scripts/**/*.gd'), recursive=True):
    txt = open(fn, encoding='utf-8').read()
    for f in re.findall(r'set_flag\(\s*"([^"]+)"', txt):
        add(set_flags, f, os.path.relpath(fn, ROOT))

ch4_read = {f: s for f, s in read_flags.items() if f.startswith(CH + '_')}
ch4_set = {f: s for f, s in set_flags.items() if f.startswith(CH + '_')}
never_set = sorted(f for f in ch4_read if f not in ch4_set)

print(f'== Flag {CH} yang dibaca tetapi tidak pernah dinyalakan ==')
for f in never_set:
    srcs = sorted(set(ch4_read[f]))
    print(f'  {f}: {", ".join(srcs[:6])}{" ..." if len(srcs) > 6 else ""}')
print(f'== Flag {CH} yang dinyalakan tetapi tidak pernah dibaca ==')
for f in sorted(f for f in ch4_set if f not in ch4_read):
    print(f'  {f}: {", ".join(sorted(set(ch4_set[f]))[:3])}')

# Dialog: next_node dan referensi
print(f'== Dialog {CH}: node putus / pemicu tanpa penjaga ==')
for did, d in dialogues.items():
    if CH not in did:
        continue
    nodes = {n['node_id'] for n in d.get('nodes', [])}
    for n in d.get('nodes', []):
        nx = n.get('next_node')
        if nx and nx not in nodes:
            print(f'  {did}.{n["node_id"]}: next_node {nx} tidak ada')
        for c in n.get('choices', []) or []:
            if c.get('next_node') and c['next_node'] not in nodes:
                print(f'  {did}.{n["node_id"]}: choice -> {c["next_node"]} tidak ada')
    tc = d.get('trigger_condition')
    if did.startswith(CH + '_s') and tc is not None and not tc.get('blocked_by_flag') and not tc.get('blocked_by_flags') and not tc.get('not_recruited'):
        print(f'  {did}: trigger_condition tanpa blocked_by_flag (bisa terulang)')

# Scene chapter 4: dialogue id, tujuan pintu, spawn
print(f'== Scene Chapter {CHAPTER}: referensi ==')
def map_id_of(scene_txt):
    m = re.search(r'^map_id = "([^"]+)"', scene_txt, re.M)
    return m.group(1) if m else None

scene_map = {}
for fn in scene_files:
    rel = 'res://' + os.path.relpath(fn, ROOT).replace('\\', '/')
    scene_map[rel] = map_id_of(open(fn, encoding='utf-8').read())

def spawns_of(map_id):
    if map_id is None:
        return None
    m = maps.get(map_id)
    if not m:
        return None
    return set((m.get('spawns') or {}).keys())

ch4_scenes = [f for f in scene_files if f'chapter{CHAPTER}' in f.replace('\\', '/')]
for fn in ch4_scenes:
    rel = os.path.relpath(fn, ROOT).replace('\\', '/')
    txt = open(fn, encoding='utf-8').read()
    for did in re.findall(r'^dialogue_id = "([^"]+)"', txt, re.M):
        if did not in dialogues:
            print(f'  {rel}: dialogue_id {did} tidak ada')
    for arr in re.findall(r'^dialogue_ids = Array\[String\]\(\[([^\]]*)\]\)', txt, re.M):
        for did in re.findall(r'"([^"]+)"', arr):
            if did not in dialogues:
                print(f'  {rel}: dialogue_ids {did} tidak ada')
    # Node blocks: target_scene_path + spawn
    for block in re.split(r'\n(?=\[node )', txt):
        tm = re.search(r'^(?:target_scene_path|scene_path) = "([^"]+)"', block, re.M)
        if not tm:
            continue
        target = tm.group(1)
        sm = re.search(r'^(?:target_spawn_id|spawn_id) = "([^"]+)"', block, re.M)
        name = re.search(r'\[node name="([^"]+)"', block)
        name = name.group(1) if name else '?'
        if not os.path.exists(os.path.join(ROOT, target.replace('res://', ''))):
            print(f'  {rel}:{name}: scene tujuan {target} tidak ada')
            continue
        if sm:
            sp = spawns_of(scene_map.get(target))
            if sp is not None and sm.group(1) not in sp:
                print(f'  {rel}:{name}: spawn {sm.group(1)} tidak ada di {scene_map.get(target)}')

# Lokasi peta Timur
print(f'== Lokasi {CONTINENT} ==')
em = maps[CONTINENT]
for lid, loc in em['locations'].items():
    for dst in loc.get('destinations', []):
        sp = spawns_of(scene_map.get(dst['scene_path']))
        ok = sp is not None and dst['spawn_id'] in sp
        cond = dst.get('condition', {})
        flag = cond.get('required_flag')
        settable = flag is None or flag in ch4_set
        print(f'  {lid} -> {dst["scene_path"].split("/")[-1]}:{dst["spawn_id"]} spawn_ok={ok} cond={cond} flag_bisa_menyala={settable}')
    if lid not in (em.get('spawns') or {}):
        print(f'  {lid}: tidak ada spawn kembali di {CONTINENT}.spawns')

# Missables
print(f'== Missables {CH} ==')
for k, v in J('missables.json').items():
    if not k.startswith(CH):
        continue
    open_flag = v['close_flags'][0]
    print(f'  {k}: open={open_flag} dinyalakan={open_flag in ch4_set} done_dinyalakan={k in ch4_set} kunci={v["locked_by_flag"]} kunci_dinyalakan={v["locked_by_flag"] in ch4_set}')

# Yang berjalan wajib punya gambar menyamping sendiri. Sheet yang semua arahnya meminjam gambar depan
# membuat tokohnya berjalan menyamping sambil menghadap kamera ("jalan kepiting").
from PIL import Image  # noqa: E402

actors = {n['id']: n for n in J('npcs.json')['npcs']}
for table in ('characters.json', 'monsters.json'):
    data = J(table)
    entries = data.get(table[:-5], data)
    if isinstance(entries, dict):
        entries = [dict(v, id=k) for k, v in entries.items() if isinstance(v, dict)]
    actors.update({entry['id']: entry for entry in entries})


def has_side_art(npc_id):
    assets = actors.get(npc_id, {}).get('assets', {})
    path = (assets.get('overworld_sprite') or '').replace('res://', '')
    rows, front, side = 15, 1, 7
    if not path or not os.path.exists(os.path.join(ROOT, path)):
        path, rows, front, side = (assets.get('sprite_sheet') or '').replace('res://', ''), 8, 0, 2
    if not path or not os.path.exists(os.path.join(ROOT, path)):
        return False
    with Image.open(os.path.join(ROOT, path)) as image:
        sheet = image.convert('RGBA')
    height = sheet.height // rows
    row = lambda index: sheet.crop((0, index * height, sheet.width, (index + 1) * height)).tobytes()
    return row(front) != row(side)


crabs = []
for town, citizens in J('ambient_npcs.json')['towns'].items():
    for citizen in citizens:
        if 'waypoints' in citizen and not has_side_art(citizen['sprite_id']):
            crabs.append(f"{town}: warga {citizen['sprite_id']}")
for fn in glob.glob(os.path.join(ROOT, f'scenes/world/chapter{CHAPTER}/**/*.tscn'), recursive=True):
    for block in open(fn, encoding='utf-8').read().split('\n[node ')[1:]:
        npc = re.search(r'^npc_id = "([^"]+)"', block, re.M)
        moves = [m for m in re.findall(r'^(?:enter|exit)_offset = Vector3\(([^)]*)\)', block, re.M)
                 # Yang terutama naik-turun layar memakai gambar depan atau belakang, bukan samping.
                 if abs(float(m.split(',')[0])) > abs(float(m.split(',')[2])) * 0.5]
        if npc and moves and not has_side_art(npc.group(1)):
            crabs.append(f"{os.path.basename(fn)}: {block.split(chr(34))[1]} ({npc.group(1)})")


def walker_problem(npc_id):
    """Warga berjalan wajib punya gambar asli untuk semua arah, dan tidak meminjam sprite tokoh Gema."""
    assets = actors.get(npc_id, {}).get('assets', {})
    paths = [(assets.get(key) or '').replace('res://', '') for key in ('overworld_sprite', 'sprite_sheet')]
    path = next((p for p in paths if p and os.path.exists(os.path.join(ROOT, p))), '')
    if not path:
        return 'tidak punya sheet'
    if npc_id.startswith('char_') or os.path.basename(path).startswith(('char_', 'hero_')):
        return 'sprite tokoh Gema'
    with Image.open(os.path.join(ROOT, path)) as image:
        notes = dict(image.info)
    if notes.get('aulantasia_recolor', '').startswith(('char_', 'hero_')):
        return 'recolor tokoh Gema'
    # Sheet peta yang sebagian arahnya dipinjam atau dihitung dari gambar depan ditandai pembuatnya.
    return notes.get('aulantasia_placeholder', '')


for town, citizens in J('ambient_npcs.json')['towns'].items():
    for citizen in citizens:
        problem = walker_problem(citizen['sprite_id']) if 'waypoints' in citizen else ''
        if problem:
            crabs.append(f"{town}: warga {citizen['sprite_id']} ({problem})")
print('\n== Berjalan tanpa gambar lengkap semua arah ==')
print('\n'.join('  ' + c for c in crabs) or '  tidak ada')
if crabs:
    sys.exit(1)
