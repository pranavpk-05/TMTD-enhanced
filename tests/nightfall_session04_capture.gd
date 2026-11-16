extends "res://tests/nightfall_input_walk.gd"
## Presentation/replay fixture; restores only an engine-generated QA backup.
func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"): quit(2); return
	var checkpoint := preload("res://scripts/systems/nightfall_checkpoint.gd").new()
	var previous: Variant = JSON.parse_string(FileAccess.get_file_as_string(checkpoint.PATH+".bak"))
	if not checkpoint.valid(previous) or not previous.get("nightfall",{}).get("s04_choice",false) or previous.nightfall.get("s04_done",false):
		push_error("Capture requires a supported pre-ending QA backup")
		checkpoint.free()
		quit(2)
		return
	checkpoint.data = previous
	if not checkpoint.write_checkpoint(): quit(2); return
	checkpoint.free()
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	capture_prefix = "s04-final"
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-5.5,0,-20))
	await walk(Vector3(-5.5,0,-26))
	await walk(Vector3(-11,0,-26))
	await walk(Vector3(-13,0,-26.3))
	var chapter: Node3D = scene.m2.session04
	await use_item(scene.m2.get_node("s04_message"))
	var last_x: float = chapter.actor.position.x
	var last_pose_clock: float = chapter.actor.last_clock
	for frame in range(1500):
		if chapter.flag("s04_done"): break
		scene.player.aim_at(chapter.actor.global_position+Vector3(0,1.4,0))
		await physics_frame
		# Screenshot waits advance gameplay too; bound travel by elapsed actor time.
		if absf(chapter.actor.position.x-last_x) > absf(chapter.actor.last_clock-last_pose_clock)*.6+.015:
			failures += 1
			push_error("Actor moved faster than authored walking speed")
		last_x = chapter.actor.position.x
		last_pose_clock = chapter.actor.last_clock
		if frame in [30,240,600]: await shot(str(frame),chapter.actor.global_position+Vector3(0,1.4,0))
	if not chapter.flag("s04_done"):
		failures += 1
		push_error("Playback did not reach ending")
	if chapter.actor.visible: failures += 1
	print("SESSION04 CAPTURE movement/ending failures=",failures)
	scene.queue_free()
	await process_frame
	await create_timer(.4).timeout
	quit(1 if failures else 0)
