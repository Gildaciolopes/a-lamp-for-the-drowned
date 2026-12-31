extends Node2D
## Boot scene: the island screen. `-- --night` on the command line shows the night tiles
## (used for evidence captures until the night cycle exists); `-- --demo` and `-- --demo-behind`
## walk the keeper along a fixed route for evidence GIFs.

## Evidence routes: flag -> legs of [actions held together, seconds].
const DEMOS := {
	"--demo":
	[
		[["move_up"], 0.7],
		[["move_left"], 1.2],
		[["move_right"], 1.2],
		[["move_down"], 1.7],
		[[], 0.3]
	],
	"--demo-behind":
	[
		[["move_up"], 0.7],
		[["move_left"], 1.2],
		[["move_up"], 0.7],
		[["move_right"], 1.6],
		[["move_right", "move_down"], 1.6],
		[["move_left", "move_down"], 1.4],
		[[], 0.3]
	],
}
const KEEPER := preload("res://src/keeper/keeper.tscn")

@onready var _island: Node2D = $Island


func _ready() -> void:
	_island.night = "--night" in OS.get_cmdline_user_args()
	var keeper := KEEPER.instantiate()
	keeper.position = keeper.stats.start
	keeper.night = _island.night
	keeper.can_stand = _island.can_stand
	_island.add_actor(keeper)
	for flag: String in DEMOS:
		if flag in OS.get_cmdline_user_args():
			_run_demo(DEMOS[flag])


func _run_demo(legs: Array) -> void:
	for leg: Array in legs:
		for action: String in leg[0]:
			Input.action_press(action)
		await get_tree().create_timer(leg[1], true, true).timeout
		for action: String in leg[0]:
			Input.action_release(action)
