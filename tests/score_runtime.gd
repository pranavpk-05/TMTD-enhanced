extends "res://tests/memory_runtime.gd"

func run() -> void:
	if not OS.get_user_data_dir().replace("\\","/").contains("/audit/phase-3/"):
		quit(2)
		return
	var fixture = load("res://scripts/systems/checkpoint.gd").new()
	fixture.reset()
	fixture.free()
	world = load("res://scenes/threat/ThreatCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	player = world.player
	await frames(15)
	var score = world.get_node("Atmosphere/Score")
	var mix = world.get_node("Atmosphere/Mix")
	var actor = world.get_node("ThreatDirector/Round")
	world.get_node("ThreatDirector").set_physics_process(false)
	actor.set_physics_process(false)
	world.get_node("Atmosphere/Scares").set_process(false)
	world.get_node("Atmosphere/Scares").cooldown = 99
	check(score.layers.size()==3 and score.started,"Three gameplay stems start after audio unlock")
	for layer in score.layers:
		check(layer.bus == "Music" and layer.stream.loop_mode == AudioStreamWAV.LOOP_FORWARD,"Music bus and native loop enabled")
		layer.play(layer.stream.get_length()-.1)
	await frames(30)
	for layer in score.layers: check(layer.playing,"Playback continues over loop boundary")
	player.position = Vector3(0,0,-15)
	score.set_process(false)
	for state in ["dormant","listening","investigating","searching","pursuing","lost","cooldown"]:
		actor.state = state
		var before: float = score.layers[2].volume_db
		score._process(.1)
		check(score.current_state == state and actor.state == state,"Read-only score mapping: "+state)
		check(absf(score.layers[2].volume_db-before)<=.901,"Gain changes bounded during state transition")
	mix.set_level("Music",0,false)
	check(AudioServer.is_bus_mute(AudioServer.get_bus_index("Music")),"Existing Music slider mutes score")
	mix.set_level("Music",.75,false)
	world.set_modal(true)
	var paused_gain: float = score.layers[0].volume_db
	score._process(.1)
	check(score.layers[0].stream_paused,"Inspection pauses score")
	check(is_equal_approx(score.layers[0].volume_db,paused_gain),"Inspection preserves mix for a smooth resume")
	world.set_modal(false)
	var scares = world.get_node("Atmosphere/Scares")
	actor.state = "dormant"
	actor.grace = 0
	world.hud.notice_time = 0
	world.get_node("WarningAudio").stop()
	player.position = Vector3(-6,0,-20)
	world.get_node("Memories").state.receipts = true
	scares.cooldown = 0
	scares.resume_grace = 4
	score.layers[0].volume_db = -9
	score._process(.1)
	check(is_equal_approx(score.layers[0].volume_db,-9),"Resume grace does not prematurely silence score")
	scares.resume_grace = 0
	score._process(.1)
	check(score.layers[0].volume_db < -9,"Eligible scare receives anticipatory silence after grace")
	world.get_node("Atmosphere/Scares").active = {"id":"fixture"}
	score._process(4)
	check(score.layers[0].volume_db <= -79,"Authored scare receives silence")
	world.get_node("Atmosphere/Scares").active = {}
	var effects = world.get_node("Atmosphere/Effects")
	var event = world.get_node("Atmosphere/Scares").events[2]
	effects.begin(event)
	effects.audio.stop()
	effects.advance(2.2)
	check(not effects.response_pending and effects.audio.global_position != event.point,"Knock receives one spatial response")
	effects.cleanup()
	check(not effects.audio.playing and not effects.response_pending,"Cancellation clears response and sound")
	var shadow = scares.events.filter(func(e: Dictionary) -> bool: return e.id == "service_shadow")[0]
	effects.begin(shadow)
	player.aim_at(player.camera.global_position * 2 - shadow.point)
	effects.advance(.7)
	check(effects.looked_away and not effects.visual.visible,"Shadow vanishes when the player looks away")
	player.aim_at(shadow.point)
	effects.advance(.8)
	check(not effects.visual.visible,"Looking back cannot restore the vanished shadow")
	effects.cleanup()
	# Phase 9.5 regional identity and recovery share the same persistent voices.
	scares.cooldown = 99
	for area in [[Vector3(0,-2,-38),"generator"],[Vector3(-11,0,-20),"annex"]]:
		player.position = area[0]
		score._process(1)
		check(score.region == area[1],"Regional music arrangement: " + area[1])
	player.position = Vector3(0,0,-15)
	score._process(8)
	check(score.layers[0].playing and score.layers[0].volume_db >= -14,"Theme returns after scare silence")
	world.get_node("Finale").state.mapped = true
	score._process(1)
	check(score.region == "climax","Climax develops existing arrangement")
	var reveal_event = scares.events.filter(func(e: Dictionary) -> bool: return e.id == "intercom_break")[0]
	effects.begin(reveal_event)
	check(not effects.audio.playing and not effects.figure.visible,"Reveal begins with silence")
	effects.advance(.8)
	check(effects.audio.playing and effects.figure.visible,"Timed directional reveal")
	player.aim_at(effects.figure.global_position + Vector3(0,1.5,0))
	effects.advance(1.1)
	check(not effects.figure.visible,"Figure vanishes under direct observation")
	effects.cleanup()
	check(not effects.audio.playing and not effects.figure.visible,"Reveal cancellation restores presentation")
	mix.reduced_effects = true
	effects.begin(reveal_event)
	effects.advance(.8)
	check(not effects.figure.visible,"Reduced effects suppress silhouette reveal")
	effects.cleanup()
	mix.reduced_effects = false
	world.get_node("Finale").state.isolated = true
	score._process(4)
	check(score.stopped,"Isolation stops every gameplay stem")
	score._process(4)
	check(not score.layers[0].playing,"Stopped score cannot restart after isolation")
	world.queue_free()
	await frames(4)
	# Allow the audio worker to release voices when fixed-fps simulation outruns it.
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	print("SCORE_QA_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)
