extends Control

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$Center/Column/Return.pressed.connect(func() -> void: get_tree().change_scene_to_file("res://scenes/slice/Reception.tscn"))
