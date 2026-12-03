extends Node2D
## Boot scene: the island screen. `-- --night` on the command line shows the night tiles
## (used for evidence captures until the night cycle exists).

@onready var _island: Node2D = $Island


func _ready() -> void:
	_island.night = "--night" in OS.get_cmdline_user_args()
