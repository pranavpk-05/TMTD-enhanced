extends SceneTree
var checks: int = 0
var failures: int = 0
func check(value: bool, label: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(label)
func _initialize() -> void:
	call_deferred("run")
func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"):
		quit(2)
		return
	var packed = load(ProjectSettings.get_setting("application/run/main_scene"))
	var scene = packed.instantiate()
	root.add_child(scene)
	await process_frame
	scene.checkpoint.reset()
	scene.queue_free()
	await process_frame
	scene = packed.instantiate()
	root.add_child(scene)
	await process_frame
	var mix = scene.get_node("Atmosphere/Ambience")
	mix.set_process(false)
	check(mix.has_group("call"),"fresh call queued")
	check(not mix.enqueue(["call_1"],Vector3.ZERO,"call","audio_call"),"one-shot call cannot duplicate")
	check(not mix.enqueue(["call_1"],Vector3.ZERO,"call"),"repeated input cannot backlog the same line")
	mix._process(.1)
	check(mix.speaking.id == "call_1" and scene.hud.dialogue_active,"opening caption and transport start together")
	check(not mix.handset.playing,"missing actor is not replaced with synthetic speech")
	scene.hud.notify("incidental noise",2)
	check(scene.hud.subtitle.text.contains("I'm still here"),"dialogue is not masked by incidental notices")
	scene.hud.inspect("pause")
	var before: float = mix.dialogue_time
	mix._process(2)
	check(is_equal_approx(before,mix.dialogue_time),"pause freezes subtitle timeline")
	check(mix.controls_scroll.visible,"mix controls are available in pause")
	if DisplayServer.get_name() != "headless":
		await process_frame
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/m27-audio-settings.png")
	scene.hud.close_modal()
	for tick in range(24): mix._process(1)
	check(mix.heard.slice(0,3) == ["call_1","call_2","call_3"],"opening lines play in authored order")
	check(not mix.is_speaking(),"subtitle-only fallback completes without a progression lock")
	check(AudioServer.get_bus_effect_count(AudioServer.get_bus_index("Phone")) == 2,"telephone band-pass wired")
	check(AudioServer.get_bus_effect_count(AudioServer.get_bus_index("Tape")) == 1,"tape filtering wired")
	check(AudioServer.get_bus_effect(AudioServer.get_bus_index("Master"),0) is AudioEffectHardLimiter,"master limiter present")
	mix.set_level("Effects",0)
	check(AudioServer.is_bus_mute(AudioServer.get_bus_index("Effects")),"zero slider mutes effects")
	mix.set_level("Effects",.6)
	check(not AudioServer.is_bus_mute(AudioServer.get_bus_index("Effects")),"restored slider unmutes")
	# Exercise real stream playback with an original project SFX, never a fake actor.
	var line: Dictionary = mix.lines.local.duplicate()
	line.id = "test_stream"
	line.group = "recording"
	line.point = Vector3(4,1.5,-21)
	line.approved = true
	line.rights = "Project-original synthetic SFX; transport test only"
	line.file = "res://assets/audio/atmosphere/soft_step.wav"
	line.seconds = .1
	line.approved = false
	mix.start_line(line)
	check(not mix.voice.playing,"existing but unapproved file stays silent")
	line.approved = true
	line.rights = ""
	mix.start_line(line)
	check(not mix.voice.playing,"approval without documented rights stays silent")
	line.rights = "Project-original synthetic SFX; transport test only"
	mix.start_line(line)
	await physics_frame
	await physics_frame
	check(mix.voice.playing and mix.voice.bus == "Tape","approved stream routes and plays")
	mix._process(.1)
	check(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("NightfallBed")) < 0,"dialogue ducks ambience")
	scene.hud.inspect("pause")
	mix._process(.1)
	check(mix.voice.stream_paused,"pause freezes real voice stream")
	scene.hud.close_modal()
	mix._process(.01)
	await create_timer(.85).timeout
	mix._process(1)
	check(mix.speaking.is_empty(),"finished stream releases transport")
	scene.player.position = Vector3(5,0,-20)
	mix.voice.global_position = Vector3(-6,1.5,-20)
	await physics_frame
	check(mix.occluded(mix.voice),"adjacent-room wall occludes sound")
	mix.voice.stream = preload("res://assets/audio/atmosphere/generator.wav")
	mix.track(mix.voice,"RoomVoice")
	mix.voice.play()
	await physics_frame
	await physics_frame
	mix._physics_process(.3)
	check(mix.voice.bus == "OccludedVoice","occluded voice uses the filtered dialogue route")
	mix.voice.global_position = Vector3(5,1.5,-21)
	check(not mix.occluded(mix.voice),"nearby clear source is not occluded")
	mix._physics_process(.3)
	check(mix.voice.bus == "RoomVoice","clear source restores the original room route")
	mix.voice.stop()
	mix.pulse("door",Vector3(5,1,-20),-22)
	check(mix.pool[0].playing and mix.pool[0].global_position.is_equal_approx(Vector3(5,1,-20)),"door cue has a local world emitter")
	var fx = scene.m2.effects
	fx.event = {"effect":"steps"}
	fx.record_footfall(scene.player.position)
	check(fx.pending_steps.size() == 1 and fx.pending_steps[0].at > fx.time,"Double copies an actual footfall with delay")
	check((fx.pending_steps[0].point-scene.player.position).dot(scene.player.global_basis.z) > 1,"copy is behind the player")
	scene.player.velocity = Vector3(0,0,2)
	fx.advance(6)
	check(not fx.tail_sent,"after-stop footfalls wait until movement actually stops")
	scene.player.velocity = Vector3.ZERO
	fx.advance(6.1)
	check(fx.tail_sent and fx.pending_steps.size() == 2,"two footsteps replace pending echoes after stopping")
	check(is_equal_approx(fx.pending_steps[0].at-fx.time,.22) and is_equal_approx(fx.pending_steps[1].at-fx.time,.95),"stopped tail retains uneven timing")
	fx.advance(6.2)
	check(fx.pending_steps.size() == 2,"stopped tail is scheduled once")
	fx.cleanup()
	check(fx.pending_steps.is_empty(),"cleanup cancels stopped tail")
	mix.enqueue(["address"],Vector3(5,1.6,-21.2),"broadcast")
	mix.enqueue(["answer"],Vector3(-6,1.5,-20),"broadcast")
	mix._process(.5)
	check(mix.speaking.id == "address" and mix.pending[0].id == "answer","radio address precedes the adjacent-room reply")
	mix._process(4)
	mix._process(.5)
	check(mix.speaking.id == "answer" and mix.speaking.point.x < 0,"reply moves to 101 after the address ends")
	mix.stop_dialogue()
	check(not mix.voice.playing and not mix.handset.playing,"cancellation stops dialogue players")
	scene.player.position = Vector3(0,0,3.5)
	mix.state.facility_power = true
	mix._process(.1)
	check(not mix.state.get("audio_movement",false),"loading far from a cue does not consume it inaudibly")
	scene.queue_free()
	await process_frame
	scene = packed.instantiate()
	root.add_child(scene)
	await process_frame
	mix = scene.get_node("Atmosphere/Ambience")
	check(not mix.has_group("call"),"reload does not repeat consumed call")
	check(is_equal_approx(mix.levels.Effects,.6),"volume settings survive reload")
	scene.queue_free()
	await process_frame
	await create_timer(.4).timeout
	print("NIGHTFALL AUDIO checks=",checks," failures=",failures)
	quit(1 if failures else 0)
