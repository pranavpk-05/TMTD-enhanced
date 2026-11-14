extends "res://scripts/memory/memory_flow.gd"

func interact(target: Node) -> void:
	var had_power: bool = $Court.state.get("power",false)
	if has_node("Finale") and $Finale.handle(target):
		return
	super.interact(target)
	$ThreatDirector.after_interaction(target,had_power)
	$Atmosphere/Scares.after_interaction(target)

func restart() -> void:
	checkpoint.reset()
	get_tree().change_scene_to_file("res://scenes/threat/ThreatCourt.tscn")
