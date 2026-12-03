class_name IslandWalk
extends RefCounted
## Pure walkability of the island screen, in screen pixels: where the keeper's feet may stand.
##
## Land is walkable up to the foam; the sea is not, except on the pier deck. The earth bank on
## the south side of the grass is a wall, crossed only by the stairs. Props block their base.

const TILE := 16
## Half width of the keeper's feet: the point and both sides of it must be free.
const FEET_HALF_WIDTH := 2
## Outer strip of a shore tile that is water, not sand.
const SHORE_WATER := 5
## The earth bank fills the lower half of a south grass edge tile.
const BANK_TOP := 8
## Stairs inside the `SS` pair: last columns of the left tile, first columns of the right one.
const STAIRS_LEFT_FROM := 9
const STAIRS_RIGHT_TO := 6
## Pier deck relative to the top-left of the first `P` tile.
const PIER_DECK := Rect2i(4, 0, 24, 42)
## Blocking base of each prop, relative to its bottom-left pixel (`at` in the layout).
const FOOTPRINTS := {
	"lighthouse": Rect2i(1, -7, 26, 9),
	"tree": Rect2i(1, -4, 9, 4),
	"sapling": Rect2i(3, -3, 6, 3),
	"bush": Rect2i(1, -7, 15, 6),
	"rocks": Rect2i(0, -6, 24, 6),
	"rock-mid": Rect2i(0, -5, 10, 5),
}


static func can_stand(layout: IslandLayout, point: Vector2i) -> bool:
	for dx: int in [-FEET_HALF_WIDTH, 0, FEET_HALF_WIDTH]:
		if not _is_free(layout, point + Vector2i(dx, 0)):
			return false
	return true


static func on_pier(rows: PackedStringArray, point: Vector2i) -> bool:
	var cell := IslandTiles.pier_cell(rows)
	if cell == IslandTiles.INVALID:
		return false
	return Rect2i(cell * TILE + PIER_DECK.position, PIER_DECK.size).has_point(point)


static func _is_free(layout: IslandLayout, point: Vector2i) -> bool:
	var rows := layout.rows
	for prop in layout.props:
		if FOOTPRINTS.has(prop["id"]):
			var base: Rect2i = FOOTPRINTS[prop["id"]]
			if Rect2i(prop["at"] + base.position, base.size).has_point(point):
				return false
	if on_pier(rows, point):
		return true
	var cell := Vector2i(floori(point.x / float(TILE)), floori(point.y / float(TILE)))
	var local := point - cell * TILE
	var terrain := IslandTiles.terrain_at(rows, cell)
	var free := terrain != IslandTiles.Terrain.SEA
	if terrain == IslandTiles.Terrain.SAND:
		free = not _in_shore_water(rows, cell, local)
	elif terrain == IslandTiles.Terrain.GRASS and local.y >= BANK_TOP:
		free = not _in_bank(rows, cell, local)
	return free


static func _in_shore_water(rows: PackedStringArray, cell: Vector2i, local: Vector2i) -> bool:
	var sea := IslandTiles.Terrain.SEA
	return (
		(local.y < SHORE_WATER and IslandTiles.terrain_at(rows, cell + Vector2i.UP) == sea)
		or (
			local.y >= TILE - SHORE_WATER
			and IslandTiles.terrain_at(rows, cell + Vector2i.DOWN) == sea
		)
		or (local.x < SHORE_WATER and IslandTiles.terrain_at(rows, cell + Vector2i.LEFT) == sea)
		or (
			local.x >= TILE - SHORE_WATER
			and IslandTiles.terrain_at(rows, cell + Vector2i.RIGHT) == sea
		)
	)


static func _in_bank(rows: PackedStringArray, cell: Vector2i, local: Vector2i) -> bool:
	if IslandTiles.terrain_at(rows, cell + Vector2i.DOWN) == IslandTiles.Terrain.GRASS:
		return false
	if IslandTiles.char_at(rows, cell) != "S":
		return true
	if IslandTiles.char_at(rows, cell + Vector2i.LEFT) == "S":
		return local.x > STAIRS_RIGHT_TO
	return local.x < STAIRS_LEFT_FROM
