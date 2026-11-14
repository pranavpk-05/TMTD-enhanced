extends "res://scripts/systems/slice_flow.gd"

func interact(target: Node) -> void:
	if target.is_in_group("court"):
		if not player.locked:
			$Court.use(target)
	else:
		super.interact(target)

func update_objective() -> void:
	super.update_objective()
	if is_instance_valid(hud) and checkpoint.data.event and has_node("Court"):
		$Court.update_status()

func exit_entered(_body: Node3D) -> void:
	pass # The original corridor endpoint now leads into the connected building.

func restart() -> void:
	checkpoint.reset()
	get_tree().change_scene_to_file("res://scenes/court/MarigoldCourt.tscn")
