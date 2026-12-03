"""Cut the approved keeper base sheet into the idle texture. Export only (see pack_island.py).

Source: production/qa/evidence/art-bible/keeper-v2-1x.png (front, right profile, back; 24x24 cells
with a 2 px gap, on flat sand). Output: assets/keeper/keeper-idle.png (72x24, transparent).

Run: uv run --with pillow python tools/pack_keeper.py
"""

from PIL import Image

from pack_island import ROOT, SAND, flood_mask, sheet

CELL = 24


def main():
    out = Image.new("RGBA", (CELL * 3, CELL), (0, 0, 0, 0))
    for i in range(3):
        cell = sheet("keeper-v2").crop((i * (CELL + 2), 0, i * (CELL + 2) + CELL, CELL))
        mask = flood_mask(cell, SAND)
        px = cell.load()
        for y in range(CELL):
            for x in range(CELL):
                if mask[y][x]:
                    px[x, y] = (0, 0, 0, 0)
        out.paste(cell, (i * CELL, 0))
    (ROOT / "assets/keeper").mkdir(parents=True, exist_ok=True)
    out.save(ROOT / "assets/keeper/keeper-idle.png")


if __name__ == "__main__":
    main()
