extends SceneTree
var checks := 0
var failures := 0
func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
	print("PACK_", "PASS " if ok else "FAIL ", message)
func _initialize() -> void:
	run.call_deferred()
func run() -> void:
	for id in ["reception","corridor","apartment","maintenance","generator","annex","wind","pipe","creak","shift","knock","interruption","soft_step"]:
		check(ResourceLoader.exists("res://assets/audio/atmosphere/" + id + ".wav"), "Original sound in pack: " + id)
	check(ResourceLoader.exists("res://scripts/atmosphere/scare_catalog.gd"), "Catalogue in pack")
	var scene = load("res://scenes/threat/ThreatCourt.tscn")
	check(scene != null, "Integrated scene loads from pack")
	if scene != null:
		var world = scene.instantiate()
		root.add_child(world)
		for index in 15:
			await process_frame
		check(world.get_node("Atmosphere/Scares").events.size() == 11, "All authored events load")
		check(world.get_node("Atmosphere/Ambience").beds.size() == 6, "All room beds load")
		check(world.get_node("ThreatDirector/RouteGraph").rejected_edges.is_empty(), "Original navigation loads")
		world.queue_free()
		for index in 20:
			OS.delay_msec(20)
			await process_frame
	print("ATMOSPHERE_PACK_RESULT checks=",checks," failures=",failures)
	quit(0 if failures == 0 else 1)
