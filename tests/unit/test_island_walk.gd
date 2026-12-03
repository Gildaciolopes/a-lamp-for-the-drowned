extends GdUnitTestSuite
## IslandWalk on the shipped island: where the keeper may stand.

var _layout: IslandLayout = load("res://data/island.tres")


func _can(x: int, y: int) -> bool:
	return IslandWalk.can_stand(_layout, Vector2i(x, y))


func test_start_position_is_walkable() -> void:
	var stats: KeeperStats = load("res://data/keeper.tres")
	assert_bool(IslandWalk.can_stand(_layout, stats.start)).is_true()


func test_sea_is_blocked_and_sand_is_free() -> void:
	assert_bool(_can(20, 20)).is_false()
	assert_bool(_can(100, 104)).is_true()


func test_shore_water_strip_is_blocked() -> void:
	assert_bool(_can(120, 18)).is_false()
	assert_bool(_can(120, 26)).is_true()


func test_bank_is_a_wall_except_at_the_stairs() -> void:
	assert_bool(_can(100, 84)).is_true()
	assert_bool(_can(100, 92)).is_false()
	assert_bool(_can(160, 92)).is_true()
	assert_bool(_can(150, 92)).is_false()
	assert_bool(_can(170, 92)).is_false()


func test_pier_deck_is_walkable_over_the_sea() -> void:
	assert_bool(_can(160, 140)).is_true()
	assert_bool(_can(160, 153)).is_true()
	assert_bool(_can(160, 158)).is_false()
	assert_bool(_can(140, 140)).is_false()


func test_props_block_their_base() -> void:
	assert_bool(_can(160, 78)).is_false()
	assert_bool(_can(160, 82)).is_true()
	assert_bool(_can(210, 75)).is_false()
