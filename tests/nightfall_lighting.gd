extends SceneTree
## Paired native captures and comparable warmed frame-time samples. QA profile only.
var scene: Node3D
var failures: int = 0
var prefix: String = "m26"
var results: Dictionary = {}

func _initialize() -> void:
	call_deferred("run")

func toggle(on: bool) -> void:
	if scene.torch.switched_on == on: return
	var press := InputEventKey.new()
	press.physical_keycode = KEY_F
	press.pressed = true
	Input.parse_input_event(press)
	await physics_frame
	await physics_frame
	var release := InputEventKey.new()
	release.physical_keycode = KEY_F
	Input.parse_input_event(release)
	await physics_frame
	await physics_frame
	await process_frame
	if scene.torch.switched_on != on:
		failures += 1
		push_error("F toggle did not change torch state")

func capture(id: String) -> float:
	for frame in range(10): await process_frame
	await RenderingServer.frame_post_draw
	var picture := root.get_texture().get_image()
	picture.save_png("res://qa/nightfall/%s-%s.png" % [prefix,id])
	var sum := 0.0
	var count := 0
	# Exclude HUD and subtitles from the luminance measurement.
	for y in range(140,560,4):
		for x in range(240,1040,4):
			sum += picture.get_pixel(x,y).get_luminance()
			count += 1
	return sum/count

func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/") or DisplayServer.get_name() == "headless":
		quit(2)
		return
	var args := OS.get_cmdline_user_args()
	if not args.is_empty(): prefix = args[0]
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	scene.checkpoint.reset()
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	scene.player.set_physics_process(false)
	scene.m2.set_process(false)
	scene.m2.director.set_process(false)
	scene.m2.effects.set_process(false)
	scene.get_node("Facility/Reconstruction").set_process(false)
	scene.torch.acquired = true
	scene.torch.charge = 70
	scene.m2.state.facility_power = true
	scene.get_node("Facility").apply_power()
	if "sway_amount" in scene.torch: scene.torch.sway_amount = 0.0
	var stations := [
		["reception",Vector3(0,0,2),Vector3(0,1,-2)],
		["corridor",Vector3(0,0,-10),Vector3(0,1,-20)],
		["apartment",Vector3(-4,0,-20),Vector3(-7,1,-21)],
		["archive",Vector3(0,-2,-34),Vector3(2,-.7,-38)]]
	for station in stations:
		scene.player.position = station[1]
		scene.player.aim_at(station[2])
		scene.hud.close_modal()
		await toggle(false)
		var camera_pose: Transform3D = scene.player.camera.global_transform
		var off := await capture(station[0]+"-off")
		await toggle(true)
		var on := await capture(station[0]+"-on")
		if not camera_pose.is_equal_approx(scene.player.camera.global_transform):
			failures += 1
			push_error("Paired camera moved: "+station[0])
		for frame in range(120): await process_frame
		var times: Array[float] = []
		var previous: int = Time.get_ticks_usec()
		for frame in range(240):
			await process_frame
			var now: int = Time.get_ticks_usec()
			times.append((now-previous)/1000.0)
			previous = now
		times.sort()
		results[station[0]] = {"off":off,"on":on,"ratio":on/maxf(off,.00001),"median_ms":times[120],"p95_ms":times[228],"camera":str(camera_pose)}
		print("LIGHTING ",station[0]," ",JSON.stringify(results[station[0]]))
		if prefix == "m26" and on < off*2:
			failures += 1
			push_error("Insufficient OFF/ON difference: "+station[0])
	if prefix == "m26":
		# Final suite glass must transmit the torch rather than cast an opaque
		# shadow in Compatibility. Presentation fixture; route tested separately.
		scene.player.position = Vector3(-5.5,0,-26)
		scene.player.aim_at(Vector3(-5.5,1.5,-30))
		scene.m2.state.isolated = true
		var suite: Node3D = scene.get_node("Facility/Reconstruction")
		suite.apply_state()
		suite.begin_final()
		suite._process(7.2)
		await toggle(false)
		var final_off := await capture("final-off")
		await toggle(true)
		var final_on := await capture("final-on")
		print("LIGHTING finale off=",final_off," on=",final_on)
		if final_on <= final_off: failures += 1
		for cycle in range(5):
			await toggle(false)
			await toggle(true)
		scene.torch.charge = 0
		await physics_frame
		await physics_frame
		if not scene.torch.visible:
			failures += 1
			push_error("Nightfall exploration beam must work at zero saved charge")
		var shadows := 0
		for light in scene.find_children("*","Light3D",true,false):
			if light.shadow_enabled: shadows += 1
		print("LIGHTING shadow_lights=",shadows)
		if shadows > 1: failures += 1
	var file := FileAccess.open("res://qa/nightfall/"+prefix+"-metrics.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(results,"\t"))
	file.close()
	print("NIGHTFALL LIGHTING failures=",failures)
	scene.queue_free()
	await process_frame
	await create_timer(.4).timeout
	quit(1 if failures else 0)
