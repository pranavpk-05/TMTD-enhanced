extends SceneTree
var checks := 0
var failures := 0
func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
	print("PACK_", "PASS " if ok else "FAIL ",message)
func _initialize() -> void:
	run.call_deferred()
func run() -> void:
	for name in ["plaster","terrazzo","timber","metal","cloth"]:
		for suffix in ["","_normal"]:
			var path: String = "res://assets/materials/"+name+suffix+".png"
			check(ResourceLoader.exists(path),"Material map in isolated pack: "+path)
	for name in ["visual_director","material_library","prop_kit","environment_dressing","prop_details","court_lighting","round_presentation","atmosphere_visuals"]:
		check(ResourceLoader.exists("res://scripts/visuals/"+name+".gd"),"Visual module in pack: "+name)
	check(ResourceLoader.exists("res://shaders/aged_surface.gdshader"),"Compatibility surface shader in pack")
	check(ResourceLoader.exists("res://assets/audio/atmosphere/annex.wav"),"Phase 6.5 audio retained")
	if failures == 0:
		var packed = load("res://scenes/threat/ThreatCourt.tscn")
		var world = packed.instantiate() if packed != null else null
		check(world != null,"Integrated scene instantiates from pack")
		if world != null:
			root.add_child(world)
			for index in 30:
				await process_frame
			check(world.get_node("Visuals").ready_for_qa,"Exported visual initialization completes")
			check(world.get_node("ThreatDirector/Round").has_node("Presentation"),"Original procedural coat builds from pack")
			check(world.get_node("Atmosphere/Scares").events.size() == 11,"Existing scares retained")
			check(world.get_node("ThreatDirector/RouteGraph").rejected_edges.is_empty(),"Existing navigation retained")
			world.queue_free()
			for index in 20:
				OS.delay_msec(20)
				await process_frame
	print("PHASE7_PACK_RESULT checks=",checks," failures=",failures)
	quit(0 if failures == 0 else 1)
