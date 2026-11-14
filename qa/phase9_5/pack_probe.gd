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
	for name in ["finish_mesh","evidence_art","furniture_finish","signage_finish","visual_director","round_presentation"]:
		check(ResourceLoader.exists("res://scripts/visuals/"+name+".gd"),"Visual module: "+name)
	for name in ["family_2007","staff_2008"]:
		var texture = load("res://assets/art/"+name+".png")
		check(texture != null and texture.get_width() <= 512,"Bounded photograph: "+name)
	for name in ["plaster","terrazzo","timber","metal","cloth"]:
		check(ResourceLoader.exists("res://assets/materials/"+name+".png"),"Material: "+name)
	check(ResourceLoader.exists("res://shaders/aged_surface.gdshader"),"Compatibility shader")
	check(ResourceLoader.exists("res://assets/audio/atmosphere/annex.wav"),"Atmosphere audio")
	check(ResourceLoader.exists("res://scripts/finale/finale.gd"),"Final component packed")
	check(ResourceLoader.exists("res://assets/audio/finale/dawn.wav"),"Ending music packed")
	for stem in ["theme","tension","pulse"]:
		check(ResourceLoader.exists("res://assets/audio/score95/"+stem+".wav"),"Score stem packed: "+stem)
	if failures == 0:
		var scene = load("res://scenes/threat/ThreatCourt.tscn")
		var world = scene.instantiate() if scene != null else null
		check(world != null,"Main scene instantiates")
		if world != null:
			root.add_child(world)
			for index in 30:
				await process_frame
			check(world.has_node("Finale/isolate"),"Final controls built from pack")
			check(world.get_node("Atmosphere/Score").layers.size()==3,"Score initializes from pack")
			var visuals = world.get_node("Visuals")
			check(visuals.ready_for_qa,"Visual initialization completes")
			check(visuals.evidence_art.photo_count == 3,"Three framed photographs")
			check(visuals.furniture_finish.replaced == 8,"Eight furniture bodies refined")
			check(world.get_node("ThreatDirector/Round").has_node("Presentation"),"Round presentation retained")
			check(world.get_node("Atmosphere/Scares").events.size() == 11,"Eleven scares retained")
			check(world.get_node("ThreatDirector/RouteGraph").rejected_edges.is_empty(),"Navigation retained")
			world.queue_free()
			for index in 20:
				OS.delay_msec(20)
				await process_frame
	print("PHASE95_PACK_RESULT checks=",checks," failures=",failures)
	quit(0 if failures == 0 else 1)
