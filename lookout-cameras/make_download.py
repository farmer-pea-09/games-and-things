"""Draw Lookout Cameras textures and pack the download zips."""

import json
import struct
import zlib
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def write_png(path: Path, width: int, height: int, pixels):
    raw = bytearray()
    for y in range(height):
        raw.append(0)
        for x in range(width):
            raw.extend(pixels[y * width + x])
    def chunk(tag, data):
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)
    png = b"".join([
        b"\x89PNG\r\n\x1a\n",
        chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)),
        chunk(b"IDAT", zlib.compress(bytes(raw), 9)),
        chunk(b"IEND", b""),
    ])
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def blank(w, h, color=(0, 0, 0, 0)):
    return [color] * (w * h)


def put(pixels, w, x, y, color):
    if 0 <= x < w and 0 <= y < (len(pixels) // w):
        pixels[y * w + x] = color


def rect(pixels, w, x0, y0, x1, y1, color):
    for y in range(y0, y1):
        for x in range(x0, x1):
            put(pixels, w, x, y, color)


def circle(pixels, w, cx, cy, r, color):
    for y in range(cy - r, cy + r + 1):
        for x in range(cx - r, cx + r + 1):
            if (x - cx) ** 2 + (y - cy) ** 2 <= r * r:
                put(pixels, w, x, y, color)


def icon_dome(lens):
    w = 16
    p = blank(w, 16)
    metal = (58, 68, 78, 255)
    dark = (32, 38, 46, 255)
    rect(p, w, 3, 9, 13, 14, metal)
    rect(p, w, 4, 14, 12, 15, dark)
    circle(p, w, 8, 7, 4, lens)
    circle(p, w, 8, 7, 2, (230, 245, 255, 255))
    put(p, w, 6, 6, (255, 255, 255, 180))
    return p


def icon_night(lens):
    p = icon_dome(lens)
    rect(p, 16, 7, 1, 9, 4, (40, 48, 40, 255))
    put(p, 16, 8, 0, lens)
    return p


def icon_spy():
    w = 16
    p = blank(w, 16)
    body = (22, 24, 28, 255)
    rect(p, w, 2, 5, 14, 11, body)
    rect(p, w, 3, 4, 13, 12, body)
    circle(p, w, 8, 8, 2, (180, 24, 32, 255))
    put(p, w, 7, 7, (255, 80, 80, 255))
    return p


def icon_tablet():
    w = 16
    p = blank(w, 16)
    frame = (28, 34, 42, 255)
    screen = (18, 48, 72, 255)
    scan = (48, 140, 170, 255)
    rect(p, w, 3, 1, 13, 15, frame)
    rect(p, w, 4, 2, 12, 13, screen)
    rect(p, w, 4, 6, 12, 7, scan)
    put(p, w, 8, 14, (70, 220, 140, 255))
    return p


def shade(color, delta):
    return tuple(max(0, min(255, c + delta)) if i < 3 else c for i, c in enumerate(color))


def paint_box(pixels, width, u, v, bw, bh, bd, body, front):
    # Standard box unwrap used by Java and Bedrock cube UVs.
    height = len(pixels) // width
    def fill(x, y, rw, rh, color):
        rect(pixels, width, x, y, min(width, x + rw), min(height, y + rh), color)
    fill(u + bd, v, bw, bd, shade(body, 18))          # top
    fill(u + bd + bw, v, bw, bd, shade(body, -28))    # bottom
    fill(u, v + bd, bd, bh, shade(body, -8))          # west
    fill(u + bd, v + bd, bw, bh, front)               # north / lens side
    fill(u + bd + bw, v + bd, bd, bh, shade(body, -8))
    fill(u + bd + bw + bd, v + bd, bw, bh, shade(body, -16))


def entity_texture(body, lens):
    w, h = 64, 32
    p = blank(w, h, body)
    paint_box(p, w, 0, 0, 8, 5, 8, body, shade(body, -20))
    paint_box(p, w, 0, 16, 6, 4, 6, lens, shade(lens, 30))
    rect(p, w, 32, 0, 36, 6, lens)
    return p


def spy_texture():
    w, h = 64, 32
    body = (24, 26, 30, 255)
    lens = (170, 28, 36, 255)
    p = blank(w, h, body)
    paint_box(p, w, 0, 0, 6, 3, 2, body, shade(body, -10))
    paint_box(p, w, 0, 16, 2, 2, 1, lens, (255, 90, 90, 255))
    return p


def pack_icon():
    w = 128
    p = blank(w, w, (14, 22, 32, 255))
    for y in range(w):
        for x in range(w):
            edge = min(x, y, w - 1 - x, w - 1 - y)
            if edge < 4:
                p[y * w + x] = (8, 12, 18, 255)
    circle(p, w, 64, 58, 28, (36, 170, 210, 255))
    circle(p, w, 64, 58, 16, (210, 245, 255, 255))
    circle(p, w, 52, 48, 5, (255, 255, 255, 200))
    rect(p, w, 40, 84, 88, 104, (48, 58, 68, 255))
    rect(p, w, 46, 104, 82, 110, (28, 34, 40, 255))
    circle(p, w, 96, 36, 8, (40, 190, 90, 255))
    circle(p, w, 28, 40, 5, (190, 40, 48, 255))
    return p


def save_pair(name, pixels, size):
    write_png(ROOT / "java-resource" / "assets" / "lookout" / "textures" / "item" / f"{name}.png", size, size, pixels)
    write_png(ROOT / "bedrock" / "LookoutCamerasRP" / "textures" / "lookout" / f"{name}.png", size, size, pixels)


def draw_all():
    metal = (62, 72, 82, 255)
    save_pair("dome_camera", icon_dome((40, 190, 220, 255)), 16)
    save_pair("night_camera", icon_night((50, 200, 90, 255)), 16)
    save_pair("spy_camera", icon_spy(), 16)
    save_pair("tablet", icon_tablet(), 16)
    rigs = {
        "dome_rig": entity_texture(metal, (36, 176, 214, 255)),
        "night_rig": entity_texture((48, 58, 52, 255), (46, 186, 84, 255)),
        "spy_rig": spy_texture(),
    }
    for name, pixels in rigs.items():
        write_png(ROOT / "bedrock" / "LookoutCamerasRP" / "textures" / "lookout" / f"{name}.png", 64, 32, pixels)
    icon = pack_icon()
    write_png(ROOT / "java-resource" / "pack.png", 128, 128, icon)
    write_png(ROOT / "java-data" / "pack.png", 128, 128, icon)
    write_png(ROOT / "bedrock" / "LookoutCamerasBP" / "pack_icon.png", 128, 128, icon)
    write_png(ROOT / "bedrock" / "LookoutCamerasRP" / "pack_icon.png", 128, 128, icon)


def check_json():
    bad = []
    for path in ROOT.rglob("*.json"):
        if "dist" in path.parts:
            continue
        try:
            json.loads(path.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            bad.append(f"{path}: {exc}")
    if bad:
        raise SystemExit("Invalid JSON:\n" + "\n".join(bad))


def zip_tree(destination: Path, folder: Path):
    if destination.exists():
        destination.unlink()
    with zipfile.ZipFile(destination, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        for path in sorted(folder.rglob("*")):
            if path.is_file():
                archive.write(path, path.relative_to(folder).as_posix())


def zip_addon(destination: Path):
    if destination.exists():
        destination.unlink()
    packs = [
        ROOT / "bedrock" / "LookoutCamerasBP",
        ROOT / "bedrock" / "LookoutCamerasRP",
    ]
    with zipfile.ZipFile(destination, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        for folder in packs:
            for path in sorted(folder.rglob("*")):
                if path.is_file():
                    rel = Path(folder.name) / path.relative_to(folder)
                    archive.write(path, rel.as_posix())


def main():
    draw_all()
    check_json()
    dist = ROOT / "dist"
    dist.mkdir(exist_ok=True)
    resource_zip = dist / "Lookout-Cameras-Java-Resource-Pack.zip"
    data_zip = dist / "Lookout-Cameras-Java-Data-Pack.zip"
    addon = dist / "Lookout-Cameras-Bedrock.mcaddon"
    download = dist / "Lookout-Cameras-Download.zip"
    zip_tree(resource_zip, ROOT / "java-resource")
    zip_tree(data_zip, ROOT / "java-data")
    zip_addon(addon)
    if download.exists():
        download.unlink()
    with zipfile.ZipFile(download, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        archive.write(ROOT / "INSTALL.txt", "INSTALL.txt")
        archive.write(resource_zip, resource_zip.name)
        archive.write(data_zip, data_zip.name)
        archive.write(addon, addon.name)
    for path in (resource_zip, data_zip, addon, download):
        print(f"{path.name}: {path.stat().st_size} bytes")


if __name__ == "__main__":
    main()
