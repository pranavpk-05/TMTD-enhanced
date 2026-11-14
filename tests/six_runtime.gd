extends "res://tests/memory_runtime.gd"

func run() -> void:
	if not OS.get_user_data_dir().replace("\\", "/").contains("/audit/phase-3/"):
		quit(2)
		return
	var fixture = load("res://scripts/systems/checkpoint.gd").new()
	fixture.reset()
	fixture.free()
	world = load("res://scenes/threat/ThreatCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	await frames(15)
	var story = load("res://scripts/story/six_evidence.gd")
	var memory = world.get_node("Memories")
	var photos = world.get_node("SixPhotos")
	check(photos.prints.size() == 7, "Seven world portrait mounts exist")
	check(photos.prints["Court/Layout/sealed"].get_node("Portrait").visible, "Mishal initially visible")
	for portrait in story.PORTRAITS.values():
		check(portrait.get_width() > 0, "Supplied portrait loads")
	world.get_node("Court").show_text("fixture", "Original Tara evidence")
	story.inspect(world, "map")
	check(not memory.state.get("six_reconstructed", false), "Missing evidence cannot reconstruct")
	story.inspect(world, "sealed")
	check(not memory.state.get("six_address", false), "Address needs torch")
	world.torch.acquired = true
	world.torch.switched_on = true
	world.torch.charge = 20
	story.inspect(world, "sealed")
	check(memory.state.get("six_address", false), "Torch reveals address")
	story.inspect(world, "trace")
	story.inspect(world, "archive")
	check(not memory.state.get("six_negatives", false), "Unpowered recorder cannot grant negatives")
	memory.state.record = true
	story.inspect(world, "archive")
	story.inspect(world, "map")
	check(memory.state.get("six_reconstructed", false), "Three characters unlock reconstruction")
	check(world.hud.description.text.contains("Original Tara evidence"), "Original evidence retained")
	check(world.checkpoint.valid(world.checkpoint.data), "Extended checkpoint validates")
	world.hud.inspect("drawing")
	check(world.hud.picture.texture.resource_path.ends_with("tara_drawing.svg"), "Portrait cannot replace Tara drawing")
	memory.state.six_note = true
	photos.refresh()
	check(not photos.prints["Court/Layout/sealed"].get_node("Portrait").visible, "Trace removes Mishal from print")
	check(photos.prints["Court/Layout/photo"].get_node("Portrait").rotation.z < 0, "Romance shifts Mathew print")
	check(photos.prints["Memories/Layout/annex"].has_node("Imprint"), "Negatives reveal photographic imprint")
	photos.refresh()
	check(photos.prints["Memories/Layout/annex"].get_child_count() == 4, "Refresh never duplicates imprint")
	var scares = world.get_node("Atmosphere/Scares")
	var effects = world.get_node("Atmosphere/Effects")
	var mix = world.get_node("Atmosphere/Mix")
	scares.set_process(false)
	for event in scares.events:
		if not event.id.begins_with("six_"):
			continue
		world.player.position = event.zone
		memory.state.erase(event.source)
		check(not scares.eligible(event), "Character beat requires discovery: " + event.id)
		memory.state[event.source] = true
		check(scares.eligible(event), "Character beat unlocked: " + event.id)
		scares.cooldown = 38
		check(not scares.start_event(event), "Character beat respects cooldown: " + event.id)
		effects.begin(event)
		effects.advance(.8)
		check(effects.audio.bus == "Effects" and effects.audio.stream != null, "Spatial character audio: " + event.id)
		effects.cleanup()
		check(not effects.audio.playing and not effects.figure.visible, "Character cleanup: " + event.id)
		mix.reduced_effects = true
		effects.begin(event)
		effects.advance(.8)
		check(not effects.figure.visible, "Reduced character reveal: " + event.id)
		effects.cleanup()
		mix.reduced_effects = false
	print("SIX_QA_RESULT checks=%d failures=%d" % [checks, failures.size()])
	# Release scene references before shutdown.
	world.queue_free()
	await frames(30)
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	world = null
	memory = null
	quit(0 if failures.is_empty() else 1)



