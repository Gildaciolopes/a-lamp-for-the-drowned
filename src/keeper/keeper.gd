extends Node2D
## The keeper on the island screen. `position` is the feet (bottom centre of the sprite).

const IDLE := preload("res://assets/keeper/keeper-idle.png")
const WALK := preload("res://assets/keeper/keeper-walk.png")

@export var stats: KeeperStats
## Vector2i -> bool: may the feet stand there? Set by the screen that owns the keeper.
var can_stand := func(_point: Vector2i) -> bool: return true

var _facing := KeeperMotion.Facing.DOWN
var _walking_for := 0.0

@onready var _sprite: Sprite2D = $Sprite


func _ready() -> void:
	InputSetup.ensure_actions()
	_show(false)


func _physics_process(delta: float) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var before := position
	_facing = KeeperMotion.facing(input, _facing)
	position = KeeperMotion.step(position, input, stats.walk_speed, delta, can_stand)
	var moving := position != before
	_walking_for = _walking_for + delta if moving else 0.0
	_show(moving)


func _show(moving: bool) -> void:
	var row := KeeperMotion.sheet_row(_facing)
	_sprite.flip_h = _facing == KeeperMotion.Facing.LEFT
	if moving:
		_sprite.texture = WALK
		_sprite.hframes = KeeperMotion.WALK_FRAMES
		_sprite.vframes = 3
		_sprite.frame_coords = Vector2i(KeeperMotion.walk_frame(_walking_for, stats.walk_fps), row)
	else:
		_sprite.texture = IDLE
		_sprite.hframes = 3
		_sprite.vframes = 1
		_sprite.frame_coords = Vector2i(row, 0)
