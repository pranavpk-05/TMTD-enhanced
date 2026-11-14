extends StaticBody3D

@export_enum("torch", "drawing", "board") var evidence_id: String = "drawing"
@export var caption: String = "Inspect"

func get_prompt() -> String:
	return caption
