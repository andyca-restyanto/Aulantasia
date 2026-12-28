"""Mengganti balok, silinder, dan prisma polos di scene dengan mesh berdetail dari `assets/meshes/detail/`.

    python tools/prop_details.py [scene ...]

Tanpa argumen semua prop, peta, dan interior diperiksa; yang sudah diganti dilewati. Node, posisi, tabrakan,
dan cahayanya tidak berubah. Sesudahnya jalankan `tools/build_prop_details.gd` untuk membuat mesh yang belum ada.
Di peta (bukan prop) hanya dinding, tiang, balok, dan tangga yang diganti; tanah dan lantai dibiarkan rata.
`Scene.text()` di `build_ch4_scenes.py` memanggil `apply()` sendiri, jadi skrip pembuat scene cukup menulis balok biasa.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROPS = ROOT / "scenes/world/props"
MAPS = (ROOT / "scenes/world", ROOT / "scenes/castle")
FOLDER = "res://assets/meshes/detail/"

# Prop yang batunya batu alam, bukan tembok susunan.
NATURAL = ("Cliff", "CaveCliff", "CaveRock", "MineEntrance", "TunnelMouth", "CollapsedTunnel")
SHUTTERED = ("House", "HouseSlate", "Tavern", "VillageHall")
FRAMED = ("Tavern", "ShopArmor", "ShopItem", "ShopRune", "VillageHall")
# Papan nama di dinding: lambangnya menurut isi bangunannya.
SIGNS = {"Tavern": "signmug", "ShopItem": "signbag", "ShopRune": "signrune", "ShopArmor": "signshield", "Forge": "signanvil"}
# Bahan tulisan scene sendiri yang boleh dibentuk; sisanya (gelap, ukiran, cahaya) dibiarkan.
SOLID_COLORS = ("Wood", "FrameKeel", "Pole", "PoleWood", "PoleStone", "Tread", "Riser", "Stone", "BaseStone", "NisanStone",
                "Iron", "Material_iron", "Silver")


# Bagian peta yang diinjak atau hanya hamparan: tetap rata.
FLAT_PARTS = ("Land", "Floor", "RoomFloor", "Street", "Surface", "FrontEarth", "CliffBase", "Print", "Rug", "Threshold",
              "Quay", "Meadow", "Bed", "Carpet", "Dark")


def map_style(name, material, kind, size, node):
    """Seperti `style()`, untuk bagian yang ditulis langsung di peta dan interior."""
    if name.startswith(FLAT_PARTS) or (kind == "BoxMesh" and min(size[0], size[2]) > 2.5):
        return None
    low = min(size)
    if kind == "BoxMesh":
        if material in ("wood", "planks") and name.startswith("Wainscot"):
            return "wainscot", size, False
        if material in ("wood", "planks", "charred"):
            return style("", name, material, kind, size, node) if low >= 0.02 else None
        if material in ("stone_brick", "rock"):
            if low <= 0.08 or max(size) <= 0.45:
                return ("chamfer", size, True) if low >= 0.02 else None
            return ("slabs" if size[1] <= 0.32 else "masonry" if material == "stone_brick" else "rubble"), size, False
        if material == "plaster" and name.startswith("Wall"):
            return "plaster", size, False
        if material in ("iron", "gold"):
            return ("chamfer", size, True) if low >= 0.02 else None
    if kind == "CylinderMesh" and material in ("wood", "bark") and size[2] > 0.3:
        return ("pole" if material == "wood" else "trunk"), size, False
    return None


def number(text):
    return float(text)


def sizes_of(kind, body):
    if kind in ("BoxMesh", "PrismMesh"):
        found = re.search(r"^size = Vector3\(([^)]+)\)", body, re.M)
        return tuple(number(v) for v in found[1].split(",")) if found else (1.0, 1.0, 1.0)
    get = lambda key, default: float(m[1]) if (m := re.search(rf"^{key} = ([-\d.e]+)", body, re.M)) else default
    if kind == "CylinderMesh":
        return get("bottom_radius", 0.5), get("top_radius", 0.5), get("height", 2.0)
    return get("radius", 0.5), get("height", 1.0)


def slopes_down(node):
    """Benar bila sumbu +Z setempat menurun: genteng harus menghadap ke bawah lereng."""
    found = re.search(r"^transform = Transform3D\(([^)]+)\)", node, re.M)
    if not found:
        return True
    row = [float(v) for v in found[1].split(",")]
    return row[5] <= 0


def style(prop, name, material, kind, size, node):
    """(gaya, ukuran, pakai bahan scene) atau None bila bentuknya dibiarkan."""
    low = min(size)
    down = "s" if slopes_down(node) else "n"
    if prop == "Windmill" and name.startswith(("Blade", "Spar")):
        return ("sail" if name.startswith("Blade") else "beam"), size, False
    if (prop, name) == ("Furnace", "Hood"):
        return "hood", size, False
    if prop == "ArcheryTarget" and name.endswith("Feather"):
        return "fletch", size, False
    if name == "SignBoard" and prop in SIGNS:
        return SIGNS[prop], size, False
    if (prop, name.rstrip("0123456789")) in (("SongStone", "Line"), ("Waystone", "Rune")):
        return "glyphs", size, True
    if prop == "SongStone" and name == "Slab":
        return "stele", size, False
    if prop == "Waystone" and name in ("Obelisk", "Tip"):
        return "obelisk", size, False
    if kind == "BoxMesh":
        middle = sorted(size)[1]
        if material in ("roof_red", "roof_slate") or (material == "cloth_purple" and "Roof" in name):
            return f"tiles_{material.split('_')[1]}_{down}", size, False
        if material == "hay":
            return (f"thatch_{down}", size, False) if "Roof" in name else None
        if material == "charred":
            if "Roof" in name:
                return f"ruin_{down}", size, True
            return ("cladding" if low > 0.35 else "boards" if low <= 0.12 and middle > 0.3 else "beam"), size, True
        if material in ("wood", "planks"):
            if name.startswith("Door") and material == "planks":
                return "door", size, False
            if name in ("Leaf", "Lid"):
                return "leaf", size, False
            if name == "Walls":
                return ("logs" if material == "planks" else "siding"), size, False
            if low > 0.9:
                return "siding", size, False
            if low > 0.24 and middle > 0.3:
                return "cladding", size, False
            return ("boards" if low <= 0.16 and middle >= 0.25 and name != "Beam" else "beam"), size, False
        if material == "stone_brick":
            return ("masonry" if low > 0.08 and max(size) > 0.45 else "chamfer"), size, max(size) <= 0.45 or low <= 0.08
        if material in ("rock", "cave"):
            if prop in NATURAL:
                return "crag", size, True
            return ("slabs" if size[1] <= 0.32 else "rubble"), size, False
        if material == "plaster":
            if name == "Pillow":
                return "pillow", size, True
            return ("framed" if name == "Walls" and prop in FRAMED else "plaster"), size, False
        if material == "window_glow":
            if low > 0.2 or max(size) < 0.6:
                return None
            return ("shuttered" if prop in SHUTTERED else "window"), size, False
        if material == "iron" or material in SOLID_COLORS:
            return ("chamfer", size, True) if low >= 0.02 else None
        if material == "cloth_purple" and name == "Books":
            return "books", size, False
        if material.startswith("cloth_"):
            if name in ("Mattress", "Cushion"):
                return "pillow", size, True
            if name == "Blanket":
                return "blanket", size, True
            if name.startswith("Banner") or prop == "RedMarker":
                return "banner", size, True
            if prop == "Stall":
                return "awning", size, False
            return None
        if material in ("WallMaterial", "NightCloth"):
            return "drape", size, True
    if kind == "PrismMesh":
        if material in ("cloth_cream", "ClothMaterial"):
            return "camptent", size, True
        if material in ("RoofMaterial", "NightCloth"):
            return "tent", size, True
        if name == "Gable":
            return {"plaster": ("gable_plaster", size, False), "stone_brick": ("gable_stone", size, False)}.get(
                material, ("gable_wood", size, material == "charred"))
    if kind == "CylinderMesh":
        bottom, top, height = size
        if material in ("roof_red", "roof_slate"):
            paint = material.split("_")[1]
            if top <= 0.06 and bottom > 0.5:
                return f"cone_{paint}", (bottom, height), False
            return (f"jar_{paint}", (bottom, height), False) if bottom < 0.2 else None
        if material == "gold":
            return ("jar_gold", (bottom, height), False) if prop == "Shelf" else None
        if material in ("bark", "charred"):
            return "trunk", size, material == "charred"
        if material == "wood":
            return "pole", size, False
        if material in ("PoleWood", "Pole"):
            return "pole", size, True
        if material in ("stone_brick", "rock"):
            return ("drum", size, False) if height > 0.15 else None
        if material in ("Red", "White") and height > 0.5:
            return "painted", size, True
        if material == "iron" and height > 1.2 and bottom < 0.12:
            return "post", size, True
    if kind == "SphereMesh":
        if material in ("rock", "cave", "EdgeStone"):
            return "boulder", size, material == "cave"
        if material == "hay":
            return ("pumpkin" if name.startswith("Pumpkin") else "loaf"), size, False
        if prop == "Stall" and material == "gold":
            return "pumpkin", size, False
    return None


def file_name(gaya, size):
    return gaya + "".join(f"_{round(v * 1000)}" for v in size)


def apply(text, prop=None):
    """Scene yang sudah diganti mesh-nya, dan jumlah node yang berubah. Tanpa `prop` scene dianggap peta."""
    ext = {i: p for p, i in re.findall(r'\[ext_resource [^\]]*path="([^"]+)"[^\]]* id="([^"]+)"', text)}
    subs = {i: (kind, body) for kind, i, body in
            re.findall(r'\[sub_resource type="(\w+)" id="([^"]+)"\]\n(.*?)(?=\n\[|\Z)', text, re.S)}
    added, count = {Path(p).stem: i for i, p in ext.items() if p.startswith(FOLDER)}, 0
    known = len(added)

    def swap(match):
        nonlocal count
        head, body = match[1], match[2]
        mesh = re.search(r'^mesh = SubResource\("([^"]+)"\)$', body, re.M)
        if not mesh or mesh[1] not in subs or ("type=" in head and 'type="MeshInstance3D"' not in head):
            return match[0]
        kind, shape = subs[mesh[1]]
        name = re.search(r'name="([^"]+)"', head)[1]
        is_well = prop == "Well" and name == "Ring"
        if re.search(r"^cap_top = false|^flip_faces = true", shape, re.M) and not is_well:
            return match[0]
        own = re.search(r'^(?:material_override|surface_material_override/0) = (\w+\("[^"]+"\))$', body, re.M)
        inner = re.search(r'^material = (\w+\("[^"]+"\))$', shape, re.M)
        reference = own[1] if own else inner[1] if inner else None
        if reference is None:
            return match[0]
        key = re.search(r'"([^"]+)"', reference)[1]
        path = ext.get(key, "") if reference.startswith("Ext") else ""
        material = Path(path).stem.removeprefix("mat_") if path else key
        if kind not in ("BoxMesh", "PrismMesh", "CylinderMesh", "SphereMesh"):
            return match[0]
        size = sizes_of(kind, shape)
        chosen = (("ringwall", size, False) if is_well else style(prop, name, material, kind, size, body) if prop
                  else map_style(name, material, kind, size, body))
        if chosen is None:
            return match[0]
        gaya, size, keeps_material = chosen
        file = file_name(gaya, size)
        added.setdefault(file, f"detail_{len(added) + 1}")
        count += 1
        if own:
            body = body.replace(own[0] + "\n", "").replace("\n" + own[0], "")
        line = f'mesh = ExtResource("{added[file]}")'
        if keeps_material:
            line += f"\nsurface_material_override/0 = {reference}"
        body = re.sub(r'^mesh = SubResource\("[^"]+"\)$', lambda _: line, body, flags=re.M)
        return f"[node {head}]\n{body}"

    text = re.sub(r"\[node ([^\]]+)\]\n(.*?)(?=\n\[|\Z)", swap, text, flags=re.S)
    if not count:
        return text, 0
    # Resource yang tidak dipakai lagi dibuang, supaya tidak ikut dimuat.
    while True:
        unused = [i for i in re.findall(r'\[sub_resource type="\w+" id="([^"]+)"\]', text) if f'SubResource("{i}")' not in text]
        if not unused:
            break
        for i in unused:
            text = re.sub(rf'\[sub_resource type="\w+" id="{re.escape(i)}"\]\n.*?\n(?=\[)', "", text, flags=re.S)
    for i in ext:
        if f'ExtResource("{i}")' not in text:
            text = re.sub(rf'\[ext_resource [^\]]* id="{re.escape(i)}"\]\n', "", text)
    lines = "".join(f'[ext_resource type="ArrayMesh" path="{FOLDER}{file}.res" id="{i}"]\n' for file, i in list(added.items())[known:])
    head, rest = text.split("\n", 1)
    head = re.sub(r"load_steps=\d+ ", "", head)
    return head + "\n\n" + lines + rest.lstrip("\n"), count


def main(paths):
    total = 0
    for path in paths:
        text = path.read_text(encoding="utf-8")
        text, count = apply(text, path.stem if path.resolve().parent == PROPS else None)
        if count:
            path.write_text(text, encoding="utf-8", newline="\n")
            total += count
    print(f"{total} bagian diganti")


if __name__ == "__main__":
    main([Path(p) for p in sys.argv[1:]] or sorted(path for folder in MAPS for path in folder.rglob("*.tscn")))
