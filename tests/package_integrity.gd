extends SceneTree
var checks: int = 0
var failures: int = 0
func check(value: bool, text: String) -> void:
	checks += 1
	if not value:
		failures += 1
	print("PACK_", "PASS: " if value else "FAIL: ", text)
func _initialize() -> void:
	run.call_deferred()
func run() -> void:
	for name in ["listening","investigating","searching","pursuing","lost","cooldown","attack"]:
		check(ResourceLoader.exists("res://assets/audio/threat/"+name+".wav"),"Pack contains threat cue " + name)
	check(ResourceLoader.exists("res://scripts/memory/hazard.gd"),"Pack contains preloaded Phase 5 hazard script")
	if failures == 0:
		var scene = load("res://scenes/threat/ThreatCourt.tscn")
		var world = scene.instantiate() if scene != null else null
		check(world != null,"Pack main scene instantiates")
		if world != null:
			root.add_child(world)
			for index in 10:
				await physics_frame
			check(world.has_node("ThreatDirector") and world.get_node("ThreatDirector/RouteGraph").rejected_edges.is_empty(),"Pack runtime builds validated threat route")
			world.queue_free()
			for index in 4:
				await process_frame
			for index in 10:
				OS.delay_msec(20)
				await process_frame
	print("PACK_QA_RESULT checks=",checks," failures=",failures)
	quit(0 if failures == 0 else 1)
