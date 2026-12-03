class_name InputSetup
extends RefCounted
## Registers the game's input actions: WASD, arrows and gamepad (brief: controls).

const MOVES := {
	"move_left": [KEY_A, KEY_LEFT, JOY_BUTTON_DPAD_LEFT, JOY_AXIS_LEFT_X, -1.0],
	"move_right": [KEY_D, KEY_RIGHT, JOY_BUTTON_DPAD_RIGHT, JOY_AXIS_LEFT_X, 1.0],
	"move_up": [KEY_W, KEY_UP, JOY_BUTTON_DPAD_UP, JOY_AXIS_LEFT_Y, -1.0],
	"move_down": [KEY_S, KEY_DOWN, JOY_BUTTON_DPAD_DOWN, JOY_AXIS_LEFT_Y, 1.0],
}


static func ensure_actions() -> void:
	for action: String in MOVES:
		if InputMap.has_action(action):
			continue
		InputMap.add_action(action, 0.3)
		var spec: Array = MOVES[action]
		for keycode: Key in [spec[0], spec[1]]:
			var key := InputEventKey.new()
			key.physical_keycode = keycode
			InputMap.action_add_event(action, key)
		var button := InputEventJoypadButton.new()
		button.button_index = spec[2]
		InputMap.action_add_event(action, button)
		var axis := InputEventJoypadMotion.new()
		axis.axis = spec[3]
		axis.axis_value = spec[4]
		InputMap.action_add_event(action, axis)
