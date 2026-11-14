extends "res://tests/memory_runtime.gd"

func run() -> void:
	if not OS.get_user_data_dir().replace("\\", "/").contains("/audit/phase-3/"):
		quit(2)
		return
	var checkpoint = load("res://scripts/systems/checkpoint.gd").new()
	checkpoint.reset()
	checkpoint.free()
	world = load("res://scenes/threat/ThreatCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	await frames(12)
	player = world.player
	var scares = world.get_node("Atmosphere/Scares")
	var effects = world.get_node("Atmosphere/Effects")
	var ambience = world.get_node("Atmosphere/Ambience")
	var mix = world.get_node("Atmosphere/Mix")
	var threat = world.get_node("ThreatDirector")
	# Controlled fixtures isolate presentation rules; the separate progression suite
	# covers real movement, interactions, all five encounters and checkpoint retry.
	scares.set_process(false)
	check(ambience.started and ambience.beds.size() == 6, "Six ambience beds started in native runtime")
	for pair in [[Vector3(0,0,0),"reception"], [Vector3(0,0,-11),"corridor"], [Vector3(-6,0,-20),"apartment"], [Vector3(6,0,-20),"maintenance"], [Vector3(0,-2,-39),"generator"], [Vector3(-11,0,-20),"annex"]]:
		check(ambience.room_at(pair[0]) == pair[1], "Distinct acoustic zone: " + pair[1])
	player.position = Vector3(0,0,-11)
	world.hud.notice_time = 0
	world.get_node("WarningAudio").stop()
	scares.cooldown = 0
	var event: Dictionary = scares.events[0]
	check(not scares.start_event(event), "Drawing scare requires actual discovery")
	world.checkpoint.data.drawing = true
	player.aim_at(Vector3(0,1,-20))
	check(scares.start_event(event), "Pass-under light starts after discovery and looking away")
	check(not scares.start_event(event), "Concurrent scare refused")
	var energy: float = world.get_node("CorridorLight").light_energy
	effects.advance(1.5)
	check(world.get_node("CorridorLight").light_energy < energy, "Authored slow light dip changes existing light")
	await capture("corridor-dip")
	scares.cancel("test cancellation")
	check(not effects.audio.playing and is_equal_approx(world.get_node("CorridorLight").light_energy,energy), "Cancellation stops audio and restores light")
	check(scares.cooldown == 38 and ambience.hush == 7, "Cooldown and quiet aftermath applied")
	scares.cooldown = 0
	check(not scares.start_event(event), "Consumed scare cannot repeat")
	for point in [Vector3(0,0,2),Vector3(-11,0,-20),Vector3(0,-2,-39)]:
		player.position = point
		check(not scares.permitted(), "Safe branch excludes scare: " + str(point))
	player.position = Vector3(0,0,-11)
	world.set_modal(true)
	check(not scares.permitted(), "Clue inspection excludes scare")
	await frames(2)
	check(ambience.beds.corridor.stream_paused, "Inspection pauses bed playback")
	world.set_modal(false)
	threat.actor.state = "pursuing"
	check(not scares.permitted(), "Real pursuit excludes ambient misdirection")
	threat.actor.state = "dormant"
	world.hud.notice_time = 0
	var shadow: Dictionary = scares.events.filter(func(e: Dictionary) -> bool: return e.id == "service_shadow")[0]
	world.get_node("Court").state.power = true
	for flag in ["fuse", "link", "fitted", "selector"]:
		world.get_node("Court").state[flag] = true
	world.checkpoint.data.court = world.get_node("Court").state.duplicate()
	player.position = shadow.zone
	scares.cooldown = 0
	check(scares.start_event(shadow), "SERVICE restoration gates shadow crossing")
	player.aim_at(Vector3(1,1,-19.5))
	effects.advance(.5)
	await capture("service-shadow")
	check(effects.visual.visible, "Brief shadow exists during authored interval")
	effects.advance(2)
	check(not effects.visual.visible, "Shadow disappears within bounded interval")
	scares.cancel("test complete")
	var step: Dictionary = scares.events.filter(func(e: Dictionary) -> bool: return e.id == "empty_room_steps")[0]
	effects.begin(step)
	player.velocity = Vector3(1,0,0)
	effects.advance(1)
	check(effects.audio.playing, "Domestic scuffs follow movement")
	player.velocity = Vector3.ZERO
	effects.advance(1.1)
	check(not effects.audio.playing, "Domestic scuffs stop when player stops")
	effects.cleanup()
	mix.set_level("Ambience", 0)
	check(AudioServer.is_bus_mute(AudioServer.get_bus_index("Ambience")), "Ambience slider supports true mute")
	mix.set_level("Ambience", .75)
	check(checkpoint_valid(world.checkpoint.data), "Scare history passes checkpoint validation")
	var invalid: Dictionary = world.checkpoint.data.duplicate(true)
	invalid.scares = {"bad": 2}
	check(not checkpoint_valid(invalid), "Malformed scare history rejected")
	check(world.checkpoint.read_checkpoint() and world.checkpoint.data.scares.get(event.id,false), "Consumed event survives checkpoint read")
	check(threat.bus.events.is_empty(), "Presentation emits no AI hearing stimuli")
	# Exercise every shipped event through the same trigger API; fixtures provide
	# discovery flags, while real objective acquisition is covered by progression.
	world.get_node("Memories").state.annex = true
	world.get_node("Memories").state.walker = true
	world.checkpoint.data.memory = world.get_node("Memories").state.duplicate()
	for beat in scares.events:
		scares.history.erase(beat.id)
		if beat.source == "drawing":
			world.checkpoint.data.drawing = true
		elif beat.source == "power":
			world.get_node("Court").state.power = true
		elif beat.source == "replay":
			scares.history.heard_intercom = true
		else:
			world.get_node("Memories").state[beat.source] = true
		player.position = beat.zone
		player.aim_at(Vector3(0,1,-30))
		world.hud.notice_time = 0
		scares.cooldown = 0
		check(scares.start_event(beat), "Authored event trigger: " + beat.id)
		scares.cancel("catalogue test")
		check(not effects.audio.playing and not effects.visual.visible, "Authored event cleans up: " + beat.id)
	# Exercise automatic arbitration rather than just calling cancellation directly.
	scares.history.erase(event.id)
	player.position = event.zone
	player.aim_at(Vector3(0,1,-30))
	scares.cooldown = 0
	check(scares.start_event(event), "Cancellation fixture starts")
	threat.actor.state = "pursuing"
	scares._process(.1)
	check(scares.active.is_empty() and not effects.audio.playing, "Threat escalation automatically cancels active event")
	threat.actor.state = "dormant"
	var saved: Dictionary = world.checkpoint.data.duplicate(true)
	scares.history.erase(event.id)
	scares.history.erase("staff_return")
	player.position = Vector3(0,0,-10.5)
	world.get_node("Memories").state.staff = true
	scares.cooldown = 0
	scares.resume_grace = 0
	scares._process(.1)
	check(scares.active.get("id", "") == "staff_return", "Highest-priority eligible event wins arbitration")
	scares.cancel("priority test")
	world.checkpoint.data = saved
	world.queue_free()
	await frames(3)
	# Fixed-fps headless simulation can outrun the audio worker's disposal queue.
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	print("ATMOSPHERE_QA_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)

func checkpoint_valid(data: Dictionary) -> bool:
	return world.checkpoint.valid(data)
