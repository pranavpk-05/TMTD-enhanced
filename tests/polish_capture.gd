extends "res://tests/memory_runtime.gd"

const AREAS = preload("res://tests/visual_capture.gd").VIEWS

func run() -> void:
	if DisplayServer.get_name() == "headless" or not OS.get_user_data_dir().replace("\\","/").contains("/audit/phase-3/"):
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
	root.size = Vector2i(1920,1080)
	player.set_physics_process(false)
	world.get_node("ThreatDirector").set_physics_process(false)
	var actor = world.get_node("ThreatDirector/Round")
	actor.set_physics_process(false)
	world.get_node("Atmosphere/Scares").set_process(false)
	world.get_node("Atmosphere/Mix").reduced_effects = false
	world.get_node("Atmosphere/Mix").apply_graphics()
	world.get_node("Court").state.power = true
	world.get_node("Court").apply_state()
	for view in AREAS:
		player.position = view[1]
		player.aim_at(view[2])
		actor.visible = view[0] == "round"
		actor.position = Vector3(0,.03,-19)
		actor.rotation.y = PI
		actor.state = "searching" if actor.visible else "dormant"
		world.hud.notice_time = 0
		world.hud.subtitle.text = ""
		await frames(20)
		await capture(view[0])
	actor.hide()
	for photo in [["staff",Vector3(2.5,.05,2),"Memories/Layout/staff"],
		["family",Vector3(-5.5,.05,-20.3),"Court/Layout/photo"],
		["annex-photo",Vector3(-10.5,.05,-20.2),"Memories/Layout/annex"]]:
		player.position = photo[1]
		var target: Node3D = world.get_node(photo[2])
		player.aim_at(target.global_position)
		await frames(12)
		await capture(photo[0]+"-world")
		await use_target(target,target.global_position)
		check(world.hud.picture.visible,"Photographic inspection shown: "+photo[0])
		await capture(photo[0]+"-inspection")
		world.hud.close_modal()
	player.position = Vector3(0,.05,-12.4)
	player.aim_at(Vector3(1.38,1.82,-12))
	await frames(12)
	await capture("103-signage")
	player.position = Vector3(5.5,.05,-20.8)
	player.aim_at(Vector3(6,1.2,-19.4))
	await frames(12)
	await capture("acceptance-record")
	world.queue_free()
	await frames(3)
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	print("POLISH_CAPTURE_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)
