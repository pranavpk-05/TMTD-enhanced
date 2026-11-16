extends "res://tests/double_preview.gd"
var failures: int = 0
func check(value: bool, label: String) -> void:
	if not value: failures += 1; push_error(label)
func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"): quit(2); return
	var scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene); await process_frame
	scene.get_node("Atmosphere/Ambience").stop_dialogue()
	scene.m2.director.set_process(false)
	scene.player.set_physics_process(false)
	scene.torch.acquired = true
	var actor = load("res://scenes/characters/Double.tscn").instantiate()
	scene.add_child(actor); actor.position = Vector3(-1.25,-2,-34)
	scene.player.position = Vector3(-1.25,-2,-37.5)
	scene.player.aim_at(actor.position+Vector3(0,1.3,0))
	var clock: float = 0
	actor.imitate(-1)
	for frame in range(70):
		clock += 1.0/60
		actor.pose(clock,scene.player.camera.global_position,false)
		await process_frame
	check(actor.get_node("Pelvis/Chest/ArmL").rotation.x > .3,"left imitation visibly raises arm")
	await shot("polish-imitation")
	for frame in range(200):
		clock += 1.0/60
		actor.pose(clock,scene.player.camera.global_position,true)
		await process_frame
	check(actor.contact_count >= 2,"walk emits planted foot contacts")
	await shot("polish-walk")
	for frame in range(80):
		clock += 1.0/60
		actor.pose(clock,scene.player.camera.global_position,false)
		await process_frame
	check(absf(actor.get_node("Pelvis/Chest/ArmL/Elbow").rotation.x+.06) < .02,"idle clears imitation elbow")
	check(absf(actor.get_node("Pelvis/Chest").rotation.z) < .02,"idle clears walking torso roll")
	var previous: float = actor.rotation.y
	actor.turn_toward(PI,1.0/60)
	check(absf(angle_difference(previous,actor.rotation.y)) <= .015,"turn speed is bounded without snapping")
	print("DOUBLE POLISH checks=5 failures=",failures)
	scene.queue_free(); await process_frame; await create_timer(.4).timeout
	quit(1 if failures else 0)
