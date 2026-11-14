extends "res://tests/memory_runtime.gd"

# Repeatable rendered comparison, deliberately separate from gameplay regression.
# Fixed viewpoints and frozen AI are photographic fixtures, not a survival test.
const VIEWS = [
	["reception", Vector3(0,.05,3.5), Vector3(0,1.5,-2)],
	["corridor", Vector3(0,.05,-10), Vector3(0,1.5,-22)],
	["apartment", Vector3(-4.4,.05,-19.5), Vector3(-7,1.3,-22)],
	["maintenance", Vector3(3.3,.05,-20), Vector3(6,1.4,-19)],
	["generator", Vector3(0,-1.95,-36), Vector3(0,-.2,-39)],
	["annex", Vector3(-10,.05,-19.5), Vector3(-12,1.1,-21.3)],
	["round", Vector3(0,.05,-12.5), Vector3(0,1.3,-19)]]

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
	player = world.player
	await frames(12)
	if DisplayServer.get_name() == "headless":
		push_error("Visual capture requires a rendered native run")
		quit(2)
		return
	root.size = Vector2i(1280,720)
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0
	player.set_physics_process(false)
	world.get_node("ThreatDirector").set_physics_process(false)
	world.get_node("ThreatDirector/Round").set_physics_process(false)
	world.get_node("Atmosphere/Scares").set_process(false)
	world.hud.notice_time = 0
	world.hud.subtitle.text = ""
	world.get_node("Court").state.power = true
	world.get_node("Court").apply_state()
	var results: Array[Dictionary] = []
	var modes := [false, true] if world.has_node("Visuals") else [false]
	for reduced in modes:
		world.get_node("Atmosphere/Mix").reduced_effects = reduced
		world.get_node("Atmosphere/Mix").apply_graphics()
		for view in VIEWS:
			player.position = view[1]
			player.aim_at(view[2])
			var actor = world.get_node("ThreatDirector/Round")
			actor.visible = view[0] == "round"
			actor.position = Vector3(0,.03,-19)
			actor.rotation.y = PI
			actor.state = "searching" if actor.visible else "dormant"
			for index in 45:
				await process_frame
			var timings: Array[float] = []
			var previous := Time.get_ticks_usec()
			for index in 120:
				await process_frame
				var now := Time.get_ticks_usec()
				timings.append((now-previous)/1000.0)
				previous = now
			timings.sort()
			var record := {"view":view[0], "reduced":reduced,
				"median_frame_ms":timings[60], "p95_frame_ms":timings[114],
				"max_frame_ms":timings[119],
				"draw_calls":Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME),
				"primitives":Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME),
				"reported_video_bytes":Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)}
			results.append(record)
			print("VISUAL_SAMPLE ", JSON.stringify(record))
			await capture(view[0] + ("-reduced" if reduced else ""))
			world.torch.acquired = true
			world.torch.charge = 70
			world.torch.switched_on = true
			await frames(3)
			await capture(view[0] + "-torch" + ("-reduced" if reduced else ""))
			world.torch.acquired = false
	# Close pose evidence complements the required distant first-sighting composition.
	world.get_node("Atmosphere/Mix").reduced_effects = false
	world.get_node("Atmosphere/Mix").apply_graphics()
	if world.has_node("Visuals"):
		var actor = world.get_node("ThreatDirector/Round")
		actor.visible = true
		player.position = Vector3(0,.05,-15.2)
		player.aim_at(Vector3(0,1.1,-19))
		for state in ["investigating","searching","pursuing","attack_warning"]:
			actor.state = "pursuing" if state == "attack_warning" else state
			actor.windup = .4 if state == "attack_warning" else 0
			actor.velocity = Vector3(0,0,3.1) if state == "pursuing" else Vector3.ZERO
			for index in 40:
				await process_frame
			await capture("round-"+state+"-close")
	var destination := OS.get_environment("TMTD_QA_CAPTURE")
	if not destination.is_empty():
		var output := FileAccess.open(destination.path_join("measurements.json"), FileAccess.WRITE)
		output.store_string(JSON.stringify({"resolution":"1280x720", "samples_per_view":120,
			"warmup_frames":45, "vsync":false, "fixture":"static camera / frozen AI / powered",
			"renderer":RenderingServer.get_current_rendering_method(), "results":results}, "\t"))
	world.queue_free()
	await frames(3)
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	quit()
