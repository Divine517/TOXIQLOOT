"""Build Media/TOXIQLOOT_Icon.tga (+ _128, + .png) from the user's Toxiq_Icon PNG.

Square center crop -> outer black background made transparent by flood fill from the image
edge (only near-black pixels connected to the border; black inside the ring stays opaque) ->
LANCZOS resize -> uncompressed 32-bit TGA.
Usage: py tools/build_icon_tga_2026_11_22.py [source_png]
"""
import collections
import pathlib
import sys

from PIL import Image

root = pathlib.Path(__file__).resolve().parents[1]
src = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else root / "_backup_ui_preise_icon_2026-11-22" / "Toxiq_Icon_source.png"
media = root / "Media"
media.mkdir(exist_ok=True)

BG_MAX = 22    # max(r,g,b) treated as background black (conservative)
SOFT_MAX = 48  # anti-alias band next to background: partial alpha

img = Image.open(src).convert("RGB")
w, h = img.size
side = min(w, h)
left, top = (w - side) // 2, (h - side) // 2
img = img.crop((left, top, left + side, top + side))
px = img.load()

FILL_MIN_R = side * 0.44  # flood never enters the disc inside the ring (ring has small gaps)
c0 = (side - 1) / 2


def fillable(x, y):
    return max(px[x, y]) <= BG_MAX and (x - c0) ** 2 + (y - c0) ** 2 >= FILL_MIN_R ** 2


bg = bytearray(side * side)
q = collections.deque()
for i in range(side):
    for x, y in ((i, 0), (i, side - 1), (0, i), (side - 1, i)):
        if fillable(x, y) and not bg[y * side + x]:
            bg[y * side + x] = 1
            q.append((x, y))
while q:
    x, y = q.popleft()
    for nx, ny in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
        if 0 <= nx < side and 0 <= ny < side and not bg[ny * side + nx] and fillable(nx, ny):
            bg[ny * side + nx] = 1
            q.append((nx, ny))

rgba = Image.new("RGBA", (side, side))
out = rgba.load()
cx = cy = (side - 1) / 2
inner_r2 = (side * 0.40) ** 2
transparent = inner_transparent = 0
for y in range(side):
    for x in range(side):
        r, g, b = px[x, y]
        m = max(r, g, b)
        if bg[y * side + x]:
            a = 0
        else:
            a = 255
            near_bg = any(
                0 <= x + dx < side and 0 <= y + dy < side and bg[(y + dy) * side + x + dx]
                for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))
            )
            if near_bg and m < SOFT_MAX:
                a = int(255 * (m - BG_MAX) / (SOFT_MAX - BG_MAX))
        if a == 0:
            transparent += 1
            if (x - cx) ** 2 + (y - cy) ** 2 < inner_r2:
                inner_transparent += 1
        out[x, y] = (r, g, b, a)

for size, name in ((64, "TOXIQLOOT_Icon.tga"), (128, "TOXIQLOOT_Icon_128.tga")):
    im = rgba.resize((size, size), Image.LANCZOS)
    im.save(media / name, compression=None)
rgba.resize((64, 64), Image.LANCZOS).save(media / "TOXIQLOOT_Icon.png")

print(f"source={src} size={w}x{h} crop={side}x{side}")
print(f"transparent_px={transparent} ({transparent / side / side:.1%}) inside_ring_transparent={inner_transparent}")
for n in ("TOXIQLOOT_Icon.tga", "TOXIQLOOT_Icon_128.tga", "TOXIQLOOT_Icon.png"):
    im = Image.open(media / n)
    raw = (media / n).read_bytes()
    extra = f" tga_type={raw[2]} bpp={raw[16]}" if n.endswith(".tga") else ""
    print(f"{n}: {im.size} {im.mode} bytes={len(raw)}{extra}")
