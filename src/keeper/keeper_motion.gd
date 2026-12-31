class_name KeeperMotion
extends RefCounted
## Pure movement rules of the keeper.

enum Facing { DOWN, RIGHT, UP, LEFT }

const WALK_FRAMES := 4


## Facing for an input vector. Sideways wins on diagonals; no input keeps the current facing.
static func facing(input: Vector2, current: Facing) -> Facing:
	var result := current
	if input.x > 0.0:
		result = Facing.RIGHT
	elif input.x < 0.0:
		result = Facing.LEFT
	elif input.y > 0.0:
		result = Facing.DOWN
	elif input.y < 0.0:
		result = Facing.UP
	return result


## New feet position after `delta` seconds. Each axis moves only if `can_stand` (Vector2i -> bool)
## accepts the destination, so the keeper slides along walls. Diagonals are not faster.
static func step(
	from: Vector2, input: Vector2, speed: float, delta: float, can_stand: Callable
) -> Vector2:
	var move := input.limit_length(1.0) * speed * delta
	var to := from
	if move.x != 0.0 and can_stand.call(Vector2i((to + Vector2(move.x, 0.0)).round())):
		to.x += move.x
	if move.y != 0.0 and can_stand.call(Vector2i((to + Vector2(0.0, move.y)).round())):
		to.y += move.y
	return to


static func walk_frame(seconds_walking: float, fps: float) -> int:
	return int(seconds_walking * fps) % WALK_FRAMES


## Row of a sheet for a facing. Sheets draw 3 facings (down, right, up: left reuses the right
## row, mirrored) or 4 (left has its own row, for looks with a fixed light side).
static func sheet_row(facing_now: Facing, facings_drawn := 3) -> int:
	return 1 if mirrored(facing_now, facings_drawn) else int(facing_now)


static func mirrored(facing_now: Facing, facings_drawn := 3) -> bool:
	return facing_now == Facing.LEFT and facings_drawn < 4
