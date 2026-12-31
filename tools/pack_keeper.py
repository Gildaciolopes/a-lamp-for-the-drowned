"""Cut the approved keeper base sheet into the idle texture. Export only (see pack_island.py).

Source: production/qa/evidence/art-bible/keeper-v2-1x.png (front, right profile, back; 24x24 cells
with a 2 px gap, on flat sand). Output: assets/keeper/keeper-idle.png (72x24, transparent).
Night: production/qa/evidence/keeper/keeper-night-1x.png (96x120, transparent; row 0 idle, rows 1-4
walk; facings down, right, up, left) -> keeper-idle-night.png (96x24), keeper-walk-night.png (96x96).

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
    night = Image.open(ROOT / "production/qa/evidence/keeper/keeper-night-1x.png").convert("RGBA")
    assert night.size == (CELL * 4, CELL * 5), night.size
    night.crop((0, 0, CELL * 4, CELL)).save(ROOT / "assets/keeper/keeper-idle-night.png")
    night.crop((0, CELL, CELL * 4, CELL * 5)).save(ROOT / "assets/keeper/keeper-walk-night.png")


if __name__ == "__main__":
    main()
