extends "res://scripts/interaction/door.gd"
var caption: String = "security door"
func get_prompt() -> String:
	return ("Close " if opened else "Open ") + caption
