"""Cut the approved island sheets into game textures. Export only: it copies pixels and removes
the flat presentation background; it never draws, recolours or generates art.

Source: 1x exports of design/art/bible/*.aseprite in production/qa/evidence/art-bible/.
Output: assets/island/tiles-{day,night}.png (16 px grid) and assets/island/<sprite>-{day,night}.png.
Night uses the transparency mask of the day image (night is a strict 1:1 recolour of day).

Run: uv run --with pillow python -I tools/pack_island.py
"""

from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "production/qa/evidence/art-bible"
OUT = ROOT / "assets/island"
T = 16
GRASS = (0x5F, 0x6E, 0x48)
SEA = (0x3E, 0x4F, 0x6E)
SAND = (0xD6, 0xBC, 0x8E)

_cache = {}


def sheet(name):
    if name not in _cache:
        _cache[name] = Image.open(SRC / f"{name}-1x.png").convert("RGBA")
    return _cache[name]


# --- tiles -------------------------------------------------------------------------------
# (atlas col, atlas row): (sheet, tile col, tile row, x of day block, x of night block, y day, y night)
def block(dst_c, dst_r, name, cells, night_dx=0, night_dy=0, x0=0, y0=0):
    return {
        (dst_c + i, dst_r + j): (name, x0 + c * T, y0 + r * T, night_dx, night_dy)
        for (i, j), (c, r) in cells.items()
    }


GRID3 = {(c, r): (c, r) for c in range(3) for r in range(3)}
INNER = {(0, 0): (1, 1), (1, 0): (2, 1), (0, 1): (1, 2), (1, 1): (2, 2)}

TILES = {}
TILES |= block(0, 0, "edge-grass", GRID3, night_dx=50)
TILES |= block(3, 0, "edge-grass-inner", INNER, night_dx=66)
TILES |= block(4, 2, "ground-v3", {(0, 0): (1, 0)}, night_dy=50, x0=66)  # plain sea
TILES |= block(5, 0, "edge-shore", GRID3, night_dx=50)
TILES |= block(8, 0, "edge-shore-inner", INNER, night_dx=66)
TILES |= block(8, 2, "ground-v3", {(0, 0): (2, 1), (1, 0): (3, 1)}, night_dy=50, x0=66)  # sea arc pair
TILES |= block(0, 3, "edge-shore-pier", {(i, 0): (i + 1, 1) for i in range(4)}, night_dx=98)
TILES |= block(
    4, 3, "ground-v3", {(i, 0): c for i, c in enumerate([(0, 0), (2, 0), (3, 0), (1, 1), (3, 2)])}, night_dy=50
)  # grass details
TILES |= block(
    0, 4, "ground-v3", {(i, 0): c for i, c in enumerate([(0, 0), (2, 0), (1, 1), (0, 2)])}, night_dy=50, x0=66
)  # sea details
# bank variants A and C, and the 2-tile stairs centred on the seam (sheet: B | A | SL | SR | C | B)
TILES |= block(4, 4, "edge-grass-bank", {(0, 0): (1, 0), (1, 0): (2, 0), (2, 0): (3, 0), (3, 0): (4, 0)}, night_dx=98)
ATLAS_COLS, ATLAS_ROWS = 10, 5


def pack_tiles():
    for night in (False, True):
        atlas = Image.new("RGBA", (ATLAS_COLS * T, ATLAS_ROWS * T), (0, 0, 0, 0))
        for (c, r), (name, x, y, ndx, ndy) in TILES.items():
            if night:
                x, y = x + ndx, y + ndy
            atlas.paste(sheet(name).crop((x, y, x + T, y + T)), (c * T, r * T))
        atlas.save(OUT / f"tiles-{'night' if night else 'day'}.png")


# --- sprites -----------------------------------------------------------------------------
def flood_mask(img, bg):
    """True where the pixel is background: `bg` colour connected to the image border."""
    w, h = img.size
    px = img.load()
    mask = [[False] * w for _ in range(h)]
    stack = [(x, y) for x in range(w) for y in (0, h - 1)] + [(x, y) for y in range(h) for x in (0, w - 1)]
    while stack:
        x, y = stack.pop()
        if not (0 <= x < w and 0 <= y < h) or mask[y][x] or px[x, y][:3] != bg:
            continue
        mask[y][x] = True
        stack += [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]
    return mask


def components(mask):
    """Bounding boxes of the 8-connected groups of non-background pixels, left to right."""
    h, w = len(mask), len(mask[0])
    seen = [[False] * w for _ in range(h)]
    boxes = []
    for y0 in range(h):
        for x0 in range(w):
            if mask[y0][x0] or seen[y0][x0]:
                continue
            stack, xs, ys = [(x0, y0)], [], []
            while stack:
                x, y = stack.pop()
                if not (0 <= x < w and 0 <= y < h) or mask[y][x] or seen[y][x]:
                    continue
                seen[y][x] = True
                xs.append(x)
                ys.append(y)
                stack += [(x + dx, y + dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1) if dx or dy]
            boxes.append((min(xs), min(ys), max(xs) + 1, max(ys) + 1))
    return sorted(boxes)


def cut(day, night, mask, box, name):
    for img, tag in ((day, "day"), (night, "night")):
        out = img.crop(box)
        px = out.load()
        for y in range(box[1], box[3]):
            for x in range(box[0], box[2]):
                if mask[y][x]:
                    px[x - box[0], y - box[1]] = (0, 0, 0, 0)
        out.save(OUT / f"{name}-{tag}.png")
    print(f"{name}: {box[2] - box[0]}x{box[3] - box[1]}")


def pack_flood(name, day_box, night_box, bg, names):
    day, night = sheet(name).crop(day_box), sheet(name).crop(night_box)
    mask = flood_mask(day, bg)
    boxes = components(mask)
    assert len(boxes) == len(names), f"{name}: found {len(boxes)} sprites {boxes}, expected {names}"
    for box, sprite in zip(boxes, names):
        if sprite:
            cut(day, night, mask, box, sprite)


def pack_pier():
    day, night = sheet("pier").crop((0, 0, 32, 48)), sheet("pier").crop((54, 0, 86, 48))
    px = day.load()
    # outside the deck (side columns, and below the last plank) the sheet shows sand and sea
    mask = [
        [(x < 3 or x > 28 or y > 42) and px[x, y][:3] in (SAND, SEA) for x in range(32)] for y in range(48)
    ]
    cut(day, night, mask, (0, 0, 32, 48), "pier")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    pack_tiles()
    pack_pier()
    pack_flood("lighthouse-a", (0, 0, 32, 64), (34, 0, 66, 64), GRASS, ["lighthouse"])
    pack_flood("island-tree", (0, 0, 32, 34), (34, 0, 66, 34), GRASS, ["tree"])
    pack_flood("island-props", (0, 0, 68, 26), (0, 28, 68, 54), GRASS, ["bush", None, "rocks"])
    pack_flood("island-props", (68, 0, 100, 26), (68, 28, 100, 54), SEA, ["sea-rock"])
    pack_flood("island-props-b", (0, 0, 40, 24), (0, 26, 40, 50), GRASS, ["sapling", "rock-mid", "rock-tiny"])


if __name__ == "__main__":
    main()
