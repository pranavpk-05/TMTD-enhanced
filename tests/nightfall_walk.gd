extends SceneTree
var scene: Node3D
var failures: int = 0
var start: int
func _initialize() -> void:
	call_deferred("run")
func shot(name: String, aim: Vector3) -> void:
	scene.player.aim_at(aim)
	for frame in range(8): await process_frame
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/rebuild-"+name+".png")
func walk(point: Vector3) -> void:
	var frames := 0
	while Vector2(scene.player.position.x-point.x,scene.player.position.z-point.z).length() > .35 and frames < 900:
		if scene.player.locked: scene.hud.close_modal()
		scene.player.aim_at(Vector3(point.x,scene.player.camera.global_position.y,point.z))
		Input.action_press("move_forward")
		await physics_frame
		frames += 1
	Input.action_release("move_forward")
	if frames >= 900:
		failures += 1
		push_error("WALK BLOCKED %s at %s" % [point,scene.player.position])
	print("WALK ",point," frames=",frames)
func run() -> void:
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
	await shot("reception",Vector3(0,1,-2))
	for id in ["TorchPickup","Drawing","BoardTarget"]:
		scene.interact(scene.get_node(id))
		scene.hud.close_modal()
	scene.interact(scene.door)
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-14))
	await shot("corridor",Vector3(0,1,-22))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-4,0,-20))
	await shot("apartment",Vector3(-7,1,-21))
	scene.interact(scene.m2.get_node("fuse"))
	scene.hud.close_modal()
	await walk(Vector3(0,0,-20))
	await walk(Vector3(4,0,-20))
	await shot("control",Vector3(5,1.6,-22))
	scene.interact(scene.m2.get_node("power"))
	await shot("powered",Vector3(5,1.6,-22))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(0,0,-26))
	await walk(Vector3(0,-2,-35))
	await shot("archive",Vector3(3,-.6,-38))
	scene.interact(scene.m2.get_node("tape"))
	scene.hud.close_modal()
	await walk(Vector3(.8,-2,-35))
	await create_timer(3).timeout
	await shot("double",Vector3(0,-.5,-34))
	await walk(Vector3(0,0,-26))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(4,0,-20))
	scene.interact(scene.m2.get_node("local"))
	scene.hud.close_modal()
	await create_timer(20).timeout
	scene.interact(scene.m2.get_node("isolate"))
	if not scene.m2.state.get("isolated",false): failures += 1
	await walk(Vector3(0,0,-20))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(3,0,3))
	if not scene.m2.state.get("finished",false): failures += 1
	print("NIGHTFALL WALK failures=",failures," route_seconds=",(Time.get_ticks_msec()-start)/1000.0)
	scene.queue_free()
	await process_frame
	OS.delay_msec(400)
	quit(1 if failures else 0)

