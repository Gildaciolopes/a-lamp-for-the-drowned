extends Node2D
## Boot scene: the island screen. `-- --night` on the command line shows the night tiles
## (used for evidence captures until the night cycle exists); `-- --demo` walks the keeper along
## a fixed route for evidence GIFs.

## Evidence route: [action, seconds].
const DEMO := [
	["move_up", 0.7], ["move_left", 1.2], ["move_right", 1.2], ["move_down", 1.7], ["", 0.3]
]
const KEEPER := preload("res://src/keeper/keeper.tscn")

@onready var _island: Node2D = $Island


func _ready() -> void:
	_island.night = "--night" in OS.get_cmdline_user_args()
	var keeper := KEEPER.instantiate()
	keeper.position = keeper.stats.start
	keeper.can_stand = _island.can_stand
	_island.add_actor(keeper)
	if "--demo" in OS.get_cmdline_user_args():
		_run_demo()


func _run_demo() -> void:
	for leg: Array in DEMO:
		if leg[0] != "":
			Input.action_press(leg[0])
		await get_tree().create_timer(leg[1], true, true).timeout
		if leg[0] != "":
			Input.action_release(leg[0])
