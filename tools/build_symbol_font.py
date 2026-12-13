"""Membuat assets/fonts/symbols.ttf: simbol yang tidak ada di font bawaan Godot.

Di Windows simbol itu dipinjam dari font sistem, tetapi ekspor Web tidak punya font sistem.
GameTheme.tres memakai font ini sebagai cadangan. Tambahkan simbol baru di GLYPHS, lalu jalankan:
    python tools/build_symbol_font.py
"""
import struct
from pathlib import Path

OUTPUT = Path(__file__).resolve().parent.parent / "assets/fonts/symbols.ttf"
UNITS = 1000
ASCENT, DESCENT = 1069, -293
# Karakter: (lebar, kontur). Titik kontur searah jarum jam, satuan 1/1000 em.
GLYPHS = {
    "\u2192": (1000, [(80, 310), (80, 410), (640, 410), (640, 600), (920, 360), (640, 120), (640, 310)]),
    "\u25bc": (900, [(80, 640), (820, 640), (450, 40)]),
}


def glyph(points):
    xs, ys = zip(*points)
    data = struct.pack(">5h", 1, min(xs), min(ys), max(xs), max(ys))
    data += struct.pack(">HH", len(points) - 1, 0) + b"\x01" * len(points)
    for axis in (xs, ys):
        data += b"".join(struct.pack(">h", b - a) for a, b in zip((0, *axis), axis))
    return data + b"\0" * (-len(data) % 4)


def build():
    chars = sorted(GLYPHS)
    shapes = [glyph([(80, 0), (80, 700), (520, 700), (520, 0)])] + [glyph(GLYPHS[c][1]) for c in chars]
    widths = [600] + [GLYPHS[c][0] for c in chars]
    offsets = [sum(map(len, shapes[:i])) for i in range(len(shapes) + 1)]
    points = [p for _, contour in GLYPHS.values() for p in contour] + [(80, 0), (520, 700)]
    xs, ys = zip(*points)
    count = len(shapes)

    segments = [(ord(c), i + 1) for i, c in enumerate(chars)] + [(0xFFFF, 0)]
    n = len(segments)
    power = 2 ** (n.bit_length() - 1)
    codes = struct.pack(f">{n}H", *(code for code, _ in segments))
    deltas = [(index - code) % 65536 if index else 1 for code, index in segments]
    body = struct.pack(">4H", n * 2, power * 2, power.bit_length() - 1, (n - power) * 2)
    body += codes + b"\0\0" + codes + struct.pack(f">{n}H", *deltas) + b"\0\0" * n
    cmap = struct.pack(">HHHHI", 0, 1, 3, 1, 12) + struct.pack(">3H", 4, len(body) + 6, 0) + body

    names = [(1, "Aulantasia Symbols"), (2, "Regular"), (4, "Aulantasia Symbols"), (6, "AulantasiaSymbols")]
    records, text = b"", b""
    for name_id, value in names:
        raw = value.encode("utf-16-be")
        records += struct.pack(">6H", 3, 1, 0x409, name_id, len(raw), len(text))
        text += raw

    tables = {
        "cmap": cmap,
        "glyf": b"".join(shapes),
        "head": struct.pack(">IIIIHHqqhhhhHHhhh", 0x10000, 0x10000, 0, 0x5F0F3CF5, 3, UNITS, 0, 0,
                            min(xs), min(ys), max(xs), max(ys), 0, 8, 2, 1, 0),
        "hhea": struct.pack(">IhhhHhhhhhhhhhhhH", 0x10000, ASCENT, DESCENT, 0, max(widths), 80, 80,
                            max(xs), 1, 0, 0, 0, 0, 0, 0, 0, count),
        "hmtx": b"".join(struct.pack(">Hh", w, 80) for w in widths),
        "loca": struct.pack(f">{count + 1}I", *offsets),
        "maxp": struct.pack(">IH13H", 0x10000, count, 16, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0),
        "name": struct.pack(">3H", 0, len(names), 6 + len(records)) + records + text,
        "post": struct.pack(">IIhhIIIII", 0x30000, 0, -100, 50, 0, 0, 0, 0, 0),
    }

    def checksum(data):
        data += b"\0" * (-len(data) % 4)
        return sum(struct.unpack(f">{len(data) // 4}I", data)) % 2**32

    power = 2 ** (len(tables).bit_length() - 1)
    font = struct.pack(">I4H", 0x10000, len(tables), power * 16, power.bit_length() - 1,
                       (len(tables) - power) * 16)
    offset, payload = 12 + 16 * len(tables), b""
    for tag, data in tables.items():
        font += tag.encode() + struct.pack(">3I", checksum(data), offset + len(payload), len(data))
        payload += data + b"\0" * (-len(data) % 4)
    font += payload
    head = offset + sum(len(d) + -len(d) % 4 for t, d in tables.items() if t < "head")
    adjustment = (0xB1B0AFBA - checksum(font)) % 2**32
    OUTPUT.write_bytes(font[:head + 8] + struct.pack(">I", adjustment) + font[head + 12:])


if __name__ == "__main__":
    build()
