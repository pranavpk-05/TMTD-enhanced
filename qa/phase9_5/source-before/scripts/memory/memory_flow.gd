extends "res://scripts/court/court_flow.gd"

func interact(target: Node) -> void:
	if target.is_in_group("memory"):
		if not player.locked:
			$Memories.use(target)
	else:
		super.interact(target)

func restart() -> void:
	checkpoint.reset()
	get_tree().change_scene_to_file("res://scenes/memory/RememberingCourt.tscn")
