extends "res://tests/nightfall_walk.gd"
var capture_prefix: String = "input"

func shot(label: String, aim: Vector3) -> void:
	scene.player.aim_at(aim)
	for frame in range(8): await process_frame
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/"+capture_prefix+"-"+label+".png")

# Keep the established collision route, but activate through the viewport's
# normal unhandled-input pipeline and first-person interaction ray.
func use_item(target: Node3D, aim: Vector3 = Vector3.INF) -> void:
	if aim == Vector3.INF:
		aim = target.global_position
	scene.player.aim_at(aim)
	await physics_frame
	await physics_frame
	if scene.interactor.current_target() != target:
		failures += 1
		push_error("INPUT target unreachable: %s from %s collider=%s" % [target.name, scene.player.position, scene.interactor.get_collider()])
		return
	var press := InputEventKey.new()
	press.physical_keycode = KEY_E
	press.pressed = true
	Input.parse_input_event(press)
	await process_frame
	var release := InputEventKey.new()
	release.physical_keycode = KEY_E
	release.pressed = false
	Input.parse_input_event(release)
	await process_frame
	print("INPUT used ", target.name)

func run() -> void:
	var args := OS.get_cmdline_user_args()
	if not args.is_empty(): capture_prefix = args[0]
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"): quit(2); return
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	scene.checkpoint.reset()
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	start = Time.get_ticks_msec()
	await shot("entrance",Vector3(0,2,5))
	await walk(Vector3(0,0,7))
	await use_item(scene.get_node("Facility/Reconstruction/entry_open"),Vector3(0,1.4,5))
	await walk(Vector3(0,0,3.5))
	await shot("reception",Vector3(0,1,-2))
	await walk(Vector3(0,0,.4))
	await use_item(scene.get_node("TorchPickup"))
	await use_item(scene.get_node("Drawing"))
	scene.hud.close_modal()
	await walk(Vector3(-3,0,.4))
	await walk(Vector3(-3,0,-1))
	await use_item(scene.get_node("BoardTarget"))
	scene.hud.close_modal()
	await walk(Vector3(0,0,-3))
	await use_item(scene.door,Vector3(0,1.3,-4.9))
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-11))
	await shot("observation",Vector3(3.5,1,-11))
	await walk(Vector3(0,0,-14))
	await shot("corridor",Vector3(0,1,-22))
	await walk(Vector3(0,0,-20))
	await use_item(scene.get_node("Facility/Reconstruction/residential_open"),Vector3(-2,1.3,-20))
	await walk(Vector3(-4,0,-20))
	await shot("apartment",Vector3(-7,1,-21))
	await walk(Vector3(-5,0,-20))
	await use_item(scene.m2.get_node("fuse"))
	scene.hud.close_modal()
	await walk(Vector3(0,0,-20))
	await use_item(scene.get_node("Facility/Reconstruction/control_open"),Vector3(2,1.3,-20))
	await walk(Vector3(4,0,-20))
	await shot("control",Vector3(5,1.6,-22))
	await use_item(scene.m2.get_node("power"))
	await shot("powered",Vector3(5,1.6,-22))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(0,0,-26))
	await walk(Vector3(0,-2,-34.5))
	await shot("archive",Vector3(3,-.6,-38))
	await use_item(scene.m2.get_node("tape"))
	scene.hud.close_modal()
	await walk(Vector3(.8,-2,-35))
	await create_timer(3).timeout
	await shot("double",scene.m2.effects.figure.global_position+Vector3(0,1.3,0))
	await walk(Vector3(0,0,-26))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(4,0,-20))
	await walk(Vector3(5,0,-20))
	await use_item(scene.m2.get_node("relay"))
	scene.hud.close_modal()
	await walk(Vector3(4,0,-20))
	await use_item(scene.m2.get_node("local"))
	scene.hud.close_modal()
	await create_timer(20).timeout
	await walk(Vector3(6,0,-20))
	await use_item(scene.m2.get_node("isolate"))
	if not scene.m2.state.get("isolated",false): failures += 1
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-5.5,0,-20))
	await walk(Vector3(-5.5,0,-26))
	await use_item(scene.m2.get_node("session"))
	await create_timer(7).timeout
	await shot("final",Vector3(-5.5,1.6,-30))
	await create_timer(4).timeout
	if not scene.m2.state.get("finished",false): failures += 1
	scene.hud.close_modal()
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	if not scene.m2.state.get("finished",false): failures += 1
	if scene.get_node("Facility").layout.get_node("EscapeBarrier").collision_layer != 0: failures += 1
	await chapter_extension()
	print("NIGHTFALL INPUT WALK failures=",failures," route_seconds=",(Time.get_ticks_msec()-start)/1000.0)
	scene.queue_free()
	await process_frame
	OS.delay_msec(400)
	quit(1 if failures else 0)


func chapter_extension() -> void:
	pass
