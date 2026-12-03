extends GdUnitTestSuite
## IslandTiles: the 13-piece edge rule and the shipped island layout.

const SAND := IslandTiles.Terrain.SAND
const GRASS := IslandTiles.Terrain.GRASS


func test_terrain_outside_the_grid_is_sea() -> void:
	var rows := PackedStringArray(["g"])
	assert_int(IslandTiles.terrain_at(rows, Vector2i(-1, 0))).is_equal(IslandTiles.Terrain.SEA)
	assert_int(IslandTiles.terrain_at(rows, Vector2i(0, 5))).is_equal(IslandTiles.Terrain.SEA)
	assert_int(IslandTiles.terrain_at(rows, Vector2i(0, 0))).is_equal(GRASS)


func test_block_of_three_uses_the_nine_block_pieces() -> void:
	var rows := PackedStringArray(["...", "...", "..."])
	for y in 3:
		for x in 3:
			assert_vector(IslandTiles.edge_piece(rows, Vector2i(x, y), SAND)).is_equal(
				Vector2i(x, y)
			)


func test_cross_uses_the_four_inner_corners() -> void:
	var rows := PackedStringArray(["~..~", "....", "....", "~..~"])
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(1, 1), SAND)).is_equal(Vector2i(3, 0))
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(2, 1), SAND)).is_equal(Vector2i(4, 0))
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(1, 2), SAND)).is_equal(Vector2i(3, 1))
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(2, 2), SAND)).is_equal(Vector2i(4, 1))
	assert_array(IslandTiles.unsupported_cells(rows)).is_empty()


func test_grass_counts_as_land_for_the_shore() -> void:
	var rows := PackedStringArray(["...", ".g.", "..."])
	assert_vector(IslandTiles.shore_tile(rows, Vector2i(1, 1))).is_equal(
		IslandTiles.SHORE_BLOCK + Vector2i(1, 1)
	)
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(1, 1), GRASS)).is_equal(IslandTiles.INVALID)


func test_one_tile_wide_strip_has_no_piece() -> void:
	var rows := PackedStringArray(["..."])
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(1, 0), SAND)).is_equal(IslandTiles.INVALID)
	assert_array(IslandTiles.unsupported_cells(rows)).has_size(3)


func test_edge_next_to_inner_corner_has_no_piece() -> void:
	var rows := PackedStringArray(["~~~~", "....", "~..."])
	assert_vector(IslandTiles.edge_piece(rows, Vector2i(1, 1), SAND)).is_equal(IslandTiles.INVALID)


func test_grass_on_the_shore_rim_is_unsupported() -> void:
	var rows := PackedStringArray(["gg.", "gg.", "..."])
	assert_array(IslandTiles.unsupported_cells(rows)).contains([Vector2i(0, 0)])


func test_pier_mouth_tiles() -> void:
	var rows := PackedStringArray(["......", "......", "..PP.."])
	assert_vector(IslandTiles.shore_tile(rows, Vector2i(1, 2))).is_equal(IslandTiles.PIER_RAMP_IN)
	assert_vector(IslandTiles.shore_tile(rows, Vector2i(2, 2))).is_equal(IslandTiles.PIER_LEFT)
	assert_vector(IslandTiles.shore_tile(rows, Vector2i(3, 2))).is_equal(IslandTiles.PIER_RIGHT)
	assert_vector(IslandTiles.shore_tile(rows, Vector2i(4, 2))).is_equal(IslandTiles.PIER_RAMP_OUT)
	assert_vector(IslandTiles.pier_cell(rows)).is_equal(Vector2i(2, 2))


func test_detail_and_stair_tiles() -> void:
	var rows := PackedStringArray(["~3~56", "gSScm"])
	assert_vector(IslandTiles.sea_tile(rows, Vector2i(0, 0))).is_equal(IslandTiles.SEA_PLAIN)
	assert_vector(IslandTiles.sea_tile(rows, Vector2i(1, 0))).is_equal(Vector2i(2, 4))
	assert_vector(IslandTiles.sea_tile(rows, Vector2i(3, 0))).is_equal(IslandTiles.SEA_ARC_LEFT)
	assert_vector(IslandTiles.sea_tile(rows, Vector2i(4, 0))).is_equal(IslandTiles.SEA_ARC_RIGHT)
	assert_vector(IslandTiles.grass_tile(rows, Vector2i(1, 1))).is_equal(IslandTiles.STAIRS_LEFT)
	assert_vector(IslandTiles.grass_tile(rows, Vector2i(2, 1))).is_equal(IslandTiles.STAIRS_RIGHT)
	assert_vector(IslandTiles.grass_tile(rows, Vector2i(3, 1))).is_equal(Vector2i(6, 3))
	assert_vector(IslandTiles.grass_tile(rows, Vector2i(4, 1))).is_equal(Vector2i(4, 4))
	assert_int(IslandTiles.terrain_at(rows, Vector2i(4, 1))).is_equal(GRASS)


func test_shipped_island_layout_is_drawable() -> void:
	var layout: IslandLayout = load("res://data/island.tres")
	assert_int(layout.rows.size()).is_equal(12)
	for row in layout.rows:
		assert_int(row.length()).is_equal(20)
	assert_array(IslandTiles.unsupported_cells(layout.rows)).is_empty()
	assert_vector(IslandTiles.pier_cell(layout.rows)).is_equal(Vector2i(9, 7))
