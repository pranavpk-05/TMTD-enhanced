extends SceneTree
var scene: Node3D
var mix: Node
var failures: int = 0
var checks: int = 0
var capture: AudioEffectCapture
var recorder: AudioEffectRecord
var peak: float = 0
var steering: Vector3 = Vector3.INF
func _initialize() -> void:
	call_deferred("run")
func check(value: bool, label: String) -> void:
	checks += 1
	if not value: failures += 1; push_error(label)
func frames(count: int) -> void:
	for frame in range(count):
		if steering != Vector3.INF: scene.player.aim_at(steering)
		await physics_frame
		if capture:
			var audio: PackedVector2Array = capture.get_buffer(capture.get_frames_available())
			for sample in audio: peak = maxf(peak,maxf(absf(sample.x),absf(sample.y)))
func place(point: Vector3, aim: Vector3) -> void:
	Input.action_release("move_forward")
	Input.action_release("run")
	scene.player.position = point
	scene.player.velocity = Vector3.ZERO
	scene.player.aim_at(aim)
	await frames(20)
	mix.contacts.clear()
	mix.stride = 0
func median_interval(entries: Array) -> float:
	var gaps: Array[float] = []
	for index in range(1,entries.size()): gaps.append(entries[index].time-entries[index-1].time)
	gaps.sort()
	return gaps[gaps.size()/2] if not gaps.is_empty() else 0.0
func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"): quit(2); return
	var packed = load(ProjectSettings.get_setting("application/run/main_scene"))
	scene = packed.instantiate(); root.add_child(scene); await process_frame
	scene.checkpoint.reset(); scene.queue_free(); await process_frame
	scene = packed.instantiate(); root.add_child(scene); await process_frame
	mix = scene.get_node("Atmosphere/Ambience")
	mix.stop_dialogue()
	scene.m2.director.set_process(false)
	if DisplayServer.get_name() != "headless":
		capture = AudioEffectCapture.new()
		capture.buffer_length = 1
		AudioServer.add_bus_effect(AudioServer.get_bus_index("PlayerFoley"),capture)
		recorder = AudioEffectRecord.new()
		AudioServer.add_bus_effect(0,recorder)
		recorder.set_recording_active(true)
	await place(Vector3(-3,.05,10),Vector3(4,1.62,10))
	Input.action_press("move_forward"); await frames(110)
	Input.action_release("move_forward")
	var walk: Array = mix.contacts.duplicate(true)
	check(walk.size() >= 3,"walk input produces grounded contacts")
	check(mix.boots is AudioStreamPlayer and mix.boots.bus == "PlayerFoley","own Foley has no positional attenuation or occlusion")
	check(mix.surface == "concrete","outside ground resolves concrete")
	await frames(35)
	var count: int = mix.contacts.size()
	await frames(35)
	check(mix.contacts.size() == count and not mix.boots.playing,"standing still stops footfalls and releases samples")
	await place(Vector3(-3,.05,10),Vector3(4,1.62,10))
	Input.action_press("run"); Input.action_press("move_forward"); await frames(100)
	Input.action_release("move_forward"); Input.action_release("run")
	var run_steps: Array = mix.contacts.duplicate(true)
	var walk_gap := median_interval(walk)
	var run_gap := median_interval(run_steps)
	check(run_steps.size() >= 4 and run_gap < walk_gap*.85,"running has a faster cadence")
	check(run_gap >= 260,"running cannot machine-gun contacts")
	await place(Vector3(-2,.05,10),Vector3(3,1.62,10))
	Input.action_press("move_forward")
	Input.action_press("jump"); await frames(2); Input.action_release("jump")
	var airborne := false
	var air_contacts := 0
	for frame in range(65):
		await frames(1)
		if not scene.player.is_on_floor():
			airborne = true
			for entry in mix.contacts:
				if entry.kind == "step" and entry.point.y > .15: air_contacts += 1
	Input.action_release("move_forward")
	check(airborne and air_contacts == 0,"jump input has no airborne footfalls")
	check(mix.contacts.any(func(entry: Dictionary) -> bool: return entry.kind == "land"),"landing produces its own contact")
	await place(Vector3(-2,.05,1.5),Vector3(3,1.62,1.5))
	Input.action_press("move_forward"); await frames(80); Input.action_release("move_forward")
	check(mix.contacts.size() >= 2 and mix.surface == "tile","reception floor resolves a distinct tile sample")
	# Temporary fixtures outside the level test all supported material tags.
	for index in range(5):
		var body := StaticBody3D.new()
		body.position = Vector3(20+index*4,-.1,0)
		body.set_meta("foot_surface",mix.Footsteps.SURFACES[index])
		var shape := CollisionShape3D.new(); var box := BoxShape3D.new()
		box.size = Vector3(2,.2,12); shape.shape = box; body.add_child(shape); root.add_child(body)
		await place(Vector3(20+index*4,.04,4),Vector3(20+index*4,1.6,-4))
		steering = Vector3(20+index*4,1.6,-4)
		Input.action_press("move_forward"); await frames(80); Input.action_release("move_forward")
		steering = Vector3.INF
		check(scene.player.is_on_floor() and absf(scene.player.position.x-body.position.x) < .6,"material fixture stays on its actual platform")
		if mix.contacts.size() < 2 or mix.surface != mix.Footsteps.SURFACES[index]:
			print("FOLEY fixture diagnostics contacts=",mix.contacts.size()," surface=",mix.surface," position=",scene.player.position," floor=",scene.player.is_on_floor()," locked=",scene.player.locked)
		check(mix.contacts.size() >= 2 and mix.surface == mix.Footsteps.SURFACES[index],"surface input fixture: "+mix.Footsteps.SURFACES[index])
		body.queue_free()
	await place(Vector3(-3,.05,10),Vector3(4,1.62,10))
	var still: int = mix.contacts.size()
	for frame in range(60):
		scene.player.yaw_target += .035
		await frames(1)
	check(mix.contacts.size() == still,"turning in place produces no phantom contacts")
	scene.save()
	scene.queue_free(); await process_frame
	scene = packed.instantiate(); root.add_child(scene); await process_frame
	mix = scene.get_node("Atmosphere/Ambience")
	mix.stop_dialogue(); scene.m2.director.set_process(false)
	await place(Vector3(-3,.05,10),Vector3(4,1.62,10))
	Input.action_press("move_forward"); await frames(100); Input.action_release("move_forward")
	check(mix.contacts.size() >= 3 and mix.surface == "concrete","reload reconnects locomotion Foley")
	if recorder:
		await frames(15)
		recorder.set_recording_active(false)
		recorder.get_recording().save_to_wav("res://qa/nightfall/m28-native-foley.wav")
		check(peak > .02,"native player Foley produces measurable PCM above -34dBFS")
		AudioServer.remove_bus_effect(AudioServer.get_bus_index("PlayerFoley"),0)
		AudioServer.remove_bus_effect(0,1)
	print("FOLEY walk_gap_ms=",walk_gap," run_gap_ms=",run_gap," native_peak=",peak)
	print("NIGHTFALL FOOTSTEPS checks=",checks," failures=",failures)
	scene.queue_free(); await process_frame; await create_timer(.4).timeout
	quit(1 if failures else 0)
