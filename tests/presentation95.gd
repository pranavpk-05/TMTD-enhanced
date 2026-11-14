extends "res://tests/memory_runtime.gd"
func run() -> void:
	if not OS.get_user_data_dir().replace("\\","/").contains("/audit/phase-3/"):
		quit(2)
		return
	world = load("res://scenes/threat/ThreatCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	await frames(15)
	player = world.player
	root.size = Vector2i(1280,720)
	world.get_node("ThreatDirector").set_physics_process(false)
	world.get_node("ThreatDirector/Round").set_physics_process(false)
	world.get_node("Atmosphere/Scares").set_process(false)
	player.set_physics_process(false)
	world.torch.acquired = true
	world.torch.charge = 70
	for view in [["annex-labels",Vector3(-10,0,-19),Vector3(-11,1.2,-20)],["recorder-labels",Vector3(0,-2,-37),Vector3(3,-.6,-37)]]:
		player.position = view[1]
		player.aim_at(view[2])
		await frames(4)
		await capture(view[0])
	player.position = Vector3(0,0,-12)
	player.aim_at(Vector3(.65,1.5,-16.5))
	var effects = world.get_node("Atmosphere/Effects")
	var event = world.get_node("Atmosphere/Scares").events.filter(func(e: Dictionary) -> bool: return e.id == "intercom_break")[0]
	effects.begin(event)
	effects.advance(.8)
	await frames(2)
	await capture("intercom-reveal")
	check(effects.figure.visible,"Rendered reveal fixture exists")
	effects.cleanup()
	world.queue_free()
	await frames(4)
	print("PRESENTATION95_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)
