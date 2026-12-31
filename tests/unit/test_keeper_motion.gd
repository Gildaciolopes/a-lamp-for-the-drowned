extends GdUnitTestSuite
## KeeperMotion: facing, sliding step, walk frames.

const F := KeeperMotion.Facing


func _open(_point: Vector2i) -> bool:
	return true


func _left_half_only(point: Vector2i) -> bool:
	return point.x < 10


func test_facing_follows_input_and_keeps_last_when_idle() -> void:
	assert_int(KeeperMotion.facing(Vector2.RIGHT, F.DOWN)).is_equal(F.RIGHT)
	assert_int(KeeperMotion.facing(Vector2.LEFT, F.DOWN)).is_equal(F.LEFT)
	assert_int(KeeperMotion.facing(Vector2.UP, F.DOWN)).is_equal(F.UP)
	assert_int(KeeperMotion.facing(Vector2.DOWN, F.UP)).is_equal(F.DOWN)
	assert_int(KeeperMotion.facing(Vector2.ZERO, F.LEFT)).is_equal(F.LEFT)
	assert_int(KeeperMotion.facing(Vector2(1, 1), F.UP)).is_equal(F.RIGHT)


func test_step_moves_speed_times_delta() -> void:
	var to := KeeperMotion.step(Vector2(0, 0), Vector2.RIGHT, 48.0, 0.5, _open)
	assert_vector(to).is_equal(Vector2(24, 0))


func test_diagonal_is_not_faster() -> void:
	var to := KeeperMotion.step(Vector2.ZERO, Vector2(1, 1), 48.0, 1.0, _open)
	assert_float(to.length()).is_equal_approx(48.0, 0.01)


func test_step_slides_along_a_wall() -> void:
	var to := KeeperMotion.step(
		Vector2(8, 0), Vector2(1, 1).normalized(), 48.0, 0.25, _left_half_only
	)
	assert_float(to.x).is_equal(8.0)
	assert_float(to.y).is_greater(8.0)


func test_walk_frames_loop() -> void:
	assert_int(KeeperMotion.walk_frame(0.0, 8.0)).is_equal(0)
	assert_int(KeeperMotion.walk_frame(0.13, 8.0)).is_equal(1)
	assert_int(KeeperMotion.walk_frame(0.5, 8.0)).is_equal(0)


func test_left_uses_the_right_row() -> void:
	assert_int(KeeperMotion.sheet_row(F.LEFT)).is_equal(1)
	assert_int(KeeperMotion.sheet_row(F.UP)).is_equal(2)


func test_sheet_with_four_facings_has_its_own_left_row() -> void:
	assert_int(KeeperMotion.sheet_row(F.LEFT, 4)).is_equal(3)
	assert_bool(KeeperMotion.mirrored(F.LEFT, 4)).is_false()
	assert_bool(KeeperMotion.mirrored(F.LEFT)).is_true()
	assert_bool(KeeperMotion.mirrored(F.RIGHT)).is_false()
