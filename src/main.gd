extends Node2D
## Boot scene placeholder: shows the localized title until the real title screen exists.

@onready var _title: Label = $Title


func _ready() -> void:
	_title.text = tr("GAME_TITLE")
