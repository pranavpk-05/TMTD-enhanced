extends "res://scripts/memory/memory_flow.gd"

const SIX = preload("res://scripts/story/six_evidence.gd")

func _ready() -> void:
	super._ready()
	install_photos.call_deferred()

func install_photos() -> void:
	var photos = preload("res://scripts/story/physical_photos.gd").new()
	photos.name = "SixPhotos"
	add_child(photos)
	photos.setup(self)

func interact(target: Node) -> void:
	if player.locked:
		return
	var had_power: bool = $Court.state.get("power",false)
	if has_node("Finale") and $Finale.handle(target):
		SIX.inspect(self, str(target.get("evidence_id")))
		return
	super.interact(target)
	SIX.inspect(self, str(target.get("evidence_id")))
	$ThreatDirector.after_interaction(target,had_power)
	$Atmosphere/Scares.after_interaction(target)

func restart() -> void:
	checkpoint.reset()
	get_tree().change_scene_to_file("res://scenes/threat/ThreatCourt.tscn")


