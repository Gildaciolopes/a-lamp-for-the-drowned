class_name IslandLayout
extends Resource
## The island screen as data (design/art/island-screen-plan.md).
##
## `rows` is the 16 px tile grid, one string per row:
## `~` sea, `1`-`4` sea with a detail, `56` sea arc pair,
## `.` sand, `P` sand under the pier (two side by side; the pier hangs from the first),
## `g` grass, `a`-`e` grass with a detail, `m` `n` south grass edge (earth bank) variants,
## `SS` south grass edge with the stone stairs (two side by side, stairs centred on the seam).

## Tile grid, top row first.
@export var rows: PackedStringArray
## Sprites standing on the island: `{"id": name in Island.SPRITES, "at": bottom-left pixel}`.
@export var props: Array[Dictionary]
