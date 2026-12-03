class_name IslandTiles
extends RefCounted
## Pure rules that turn an IslandLayout grid into atlas tiles (assets/island/tiles-*.png).
##
## Each terrain has 13 edge pieces: a 3x3 block plus 4 inner corners. Shapes that would need any
## other piece (1-tile-wide strips, an edge touching an inner corner) are not drawn: they return
## INVALID and `unsupported_cells` lists them.

enum Terrain { SEA, SAND, GRASS }

const INVALID := Vector2i(-1, -1)
const GRASS_BLOCK := Vector2i(0, 0)
const SHORE_BLOCK := Vector2i(5, 0)
const STAIRS_LEFT := Vector2i(5, 4)
const STAIRS_RIGHT := Vector2i(6, 4)
## Hand-placed variants of the south grass edge (earth bank): layout char -> tile.
const BANK_VARIANTS := {"m": Vector2i(4, 4), "n": Vector2i(7, 4)}
const SEA_PLAIN := Vector2i(4, 2)
const SEA_DETAILS := "1234"
const SEA_ARC_LEFT := Vector2i(8, 2)
const SEA_ARC_RIGHT := Vector2i(9, 2)
const GRASS_DETAILS := "abcde"
const GRASS_DETAIL_ROW := Vector2i(4, 3)
const SEA_DETAIL_ROW := Vector2i(0, 4)
const PIER_RAMP_IN := Vector2i(0, 3)
const PIER_LEFT := Vector2i(1, 3)
const PIER_RIGHT := Vector2i(2, 3)
const PIER_RAMP_OUT := Vector2i(3, 3)

const _N := 1
const _E := 2
const _S := 4
const _W := 8
const _NE := 1
const _SE := 2
const _SW := 4
const _NW := 8
## Missing orthogonal neighbours -> [piece in the block, diagonals that must be present].
const _EDGES := {
	_N: [Vector2i(1, 0), _SE | _SW],
	_E: [Vector2i(2, 1), _SW | _NW],
	_S: [Vector2i(1, 2), _NE | _NW],
	_W: [Vector2i(0, 1), _NE | _SE],
	_N | _W: [Vector2i(0, 0), _SE],
	_N | _E: [Vector2i(2, 0), _SW],
	_S | _W: [Vector2i(0, 2), _NE],
	_S | _E: [Vector2i(2, 2), _NW],
}
## All orthogonal neighbours present: missing diagonals -> piece in the block.
const _INNER := {
	0: Vector2i(1, 1),
	_NW: Vector2i(3, 0),
	_NE: Vector2i(4, 0),
	_SW: Vector2i(3, 1),
	_SE: Vector2i(4, 1),
}


static func char_at(rows: PackedStringArray, cell: Vector2i) -> String:
	if cell.y < 0 or cell.y >= rows.size() or cell.x < 0 or cell.x >= rows[cell.y].length():
		return "~"
	return rows[cell.y][cell.x]


static func terrain_at(rows: PackedStringArray, cell: Vector2i) -> Terrain:
	var ch := char_at(rows, cell)
	if ch == "." or ch == "P":
		return Terrain.SAND
	if ch == "g" or ch == "S" or GRASS_DETAILS.contains(ch) or BANK_VARIANTS.has(ch):
		return Terrain.GRASS
	return Terrain.SEA


## Piece of the 13-piece block for `cell`, counting neighbours of terrain `level` or higher as
## the same ground. INVALID when the shape around the cell has no drawn piece.
static func edge_piece(rows: PackedStringArray, cell: Vector2i, level: Terrain) -> Vector2i:
	var orth := 0
	var diag := 0
	for pair: Array in [
		[Vector2i.UP, _N], [Vector2i.RIGHT, _E], [Vector2i.DOWN, _S], [Vector2i.LEFT, _W]
	]:
		if terrain_at(rows, cell + pair[0]) < level:
			orth |= pair[1]
	for pair: Array in [
		[Vector2i(1, -1), _NE],
		[Vector2i(1, 1), _SE],
		[Vector2i(-1, 1), _SW],
		[Vector2i(-1, -1), _NW]
	]:
		if terrain_at(rows, cell + pair[0]) < level:
			diag |= pair[1]
	if orth == 0:
		return _INNER.get(diag, INVALID)
	if not _EDGES.has(orth) or diag & _EDGES[orth][1] != 0:
		return INVALID
	return _EDGES[orth][0]


static func sea_tile(rows: PackedStringArray, cell: Vector2i) -> Vector2i:
	var ch := char_at(rows, cell)
	var tile := SEA_PLAIN
	if SEA_DETAILS.contains(ch):
		tile = SEA_DETAIL_ROW + Vector2i(SEA_DETAILS.find(ch), 0)
	elif ch == "5":
		tile = SEA_ARC_LEFT
	elif ch == "6":
		tile = SEA_ARC_RIGHT
	return tile


## Sand tile for a land cell (sand or grass): shore pieces on the rim, pier mouth around `P`.
static func shore_tile(rows: PackedStringArray, cell: Vector2i) -> Vector2i:
	var left := char_at(rows, cell + Vector2i.LEFT) == "P"
	var right := char_at(rows, cell + Vector2i.RIGHT) == "P"
	var tile := INVALID
	if char_at(rows, cell) == "P":
		tile = PIER_RIGHT if left else PIER_LEFT
	elif right:
		tile = PIER_RAMP_IN
	elif left:
		tile = PIER_RAMP_OUT
	else:
		var piece := edge_piece(rows, cell, Terrain.SAND)
		if piece != INVALID:
			tile = SHORE_BLOCK + piece
	return tile


static func grass_tile(rows: PackedStringArray, cell: Vector2i) -> Vector2i:
	var ch := char_at(rows, cell)
	var tile := INVALID
	if ch == "S":
		tile = STAIRS_RIGHT if char_at(rows, cell + Vector2i.LEFT) == "S" else STAIRS_LEFT
	elif BANK_VARIANTS.has(ch):
		tile = BANK_VARIANTS[ch]
	elif GRASS_DETAILS.contains(ch):
		tile = GRASS_DETAIL_ROW + Vector2i(GRASS_DETAILS.find(ch), 0)
	else:
		var piece := edge_piece(rows, cell, Terrain.GRASS)
		if piece != INVALID:
			tile = GRASS_BLOCK + piece
	return tile


## First `P` cell, where the pier sprite hangs; INVALID if the layout has no pier.
static func pier_cell(rows: PackedStringArray) -> Vector2i:
	for y in rows.size():
		var x := rows[y].find("P")
		if x >= 0:
			return Vector2i(x, y)
	return INVALID


## Cells whose surroundings have no drawn piece. Empty for a layout that can ship.
static func unsupported_cells(rows: PackedStringArray) -> Array[Vector2i]:
	var bad: Array[Vector2i] = []
	for y in rows.size():
		for x in rows[y].length():
			var cell := Vector2i(x, y)
			var terrain := terrain_at(rows, cell)
			if terrain >= Terrain.SAND and shore_tile(rows, cell) == INVALID:
				bad.append(cell)
			elif terrain == Terrain.GRASS and grass_tile(rows, cell) == INVALID:
				bad.append(cell)
			elif (
				terrain == Terrain.GRASS and edge_piece(rows, cell, Terrain.SAND) != Vector2i(1, 1)
			):
				bad.append(cell)  # grass needs sand all around it: both rims cannot share a tile
	return bad
