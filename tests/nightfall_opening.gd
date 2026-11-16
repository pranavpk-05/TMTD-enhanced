extends SceneTree
var failures: int = 0
var checks: int = 0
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
	var scene = load("res://scenes/slice/NightfallOpening.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	scene.checkpoint.reset()
	scene.queue_free()
	await process_frame
	scene = load("res://scenes/slice/NightfallOpening.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	scene.get_node("Atmosphere/Ambience").stop_dialogue()
	check(not scene.checkpoint.data.event, "fresh opening")
	check(scene.player.position.z > 5, "fresh visit spawns at outer checkpoint")
	scene.interact(scene.m2.get_node("session"))
	check(scene.get_node("Facility/Reconstruction").final_clock < 0, "restricted session cannot start before isolation")
	scene.interact(scene.get_node("TorchPickup"))
	scene.interact(scene.get_node("Drawing"))
	check(scene.hud.title.text.contains("RECOVERED CALL"), "new call evidence")
	scene.hud.close_modal()
	scene.interact(scene.get_node("BoardTarget"))
	scene.hud.close_modal()
	check(scene.checkpoint.data.event, "log unlock")
	scene.interact(scene.door)
	check(scene.door.opened, "door progression")
	for id in ["entry_open","residential_open","control_open"]:
		scene.interact(scene.get_node("Facility/Reconstruction/"+id))
		check(scene.get_node("Facility/Reconstruction/"+id).opened,"working room door: "+id)
	for entry in [["tape",Vector3(0,-2,-34.5)], ["local",Vector3(4,0,-19.8)], ["relay",Vector3(5,0,-19.8)], ["isolate",Vector3(6,0,-19.8)]]:
		scene.player.position = entry[1]
		scene.player.aim_at(scene.m2.get_node(entry[0]).global_position)
		await physics_frame
		check(scene.interactor.current_target() == scene.m2.get_node(entry[0]), "reachable ray: " + entry[0])
	var slice = scene.m2
	var director = slice.director
	scene.player.position = Vector3(0,0,-10)
	slice._process(.1)
	scene.hud.notice_time = 0
	check(director.start_event(director.events[0]), "footsteps eligible")
	slice.effects.advance(6)
	check(slice.effects.pending_steps.size() == 2, "two steps continue after stop")
	director._process(9.1)
	director.cooldown = 0
	scene.interact(slice.get_node("tape"))
	check(scene.hud.title.text.contains("LOCAL"), "tape clue")
	scene.hud.close_modal()
	scene.hud.notice_time = 0
	scene.player.position = Vector3(0,-2,-36)
	check(director.start_event(director.events[1]), "door apparition eligible")
	slice.effects.advance(3)
	check(slice.effects.figure.visible, "Double visible")
	await capture(scene, "doorway")
	slice.effects.advance(3.1)
	check(slice.effects.seen_in_beam,"directed beam discovers the Double")
	scene.player.aim_at(scene.player.position+Vector3(0,1.3,-8))
	slice.effects.advance(3.2)
	check(slice.effects.shifted_after_glance,"Double changes position only after beam discovery and looking away")
	director._process(9.1)
	check(not slice.effects.figure.visible, "Double cleanup")
	director.cooldown = 0
	scene.interact(slice.get_node("local"))
	check(not slice.state.get("decoded",false), "source cannot be committed before comparing relay")
	scene.hud.close_modal()
	scene.interact(slice.get_node("relay"))
	check(not slice.state.get("decoded",false), "wrong testimony does not solve")
	scene.hud.close_modal()
	scene.interact(slice.get_node("local"))
	scene.hud.close_modal()
	scene.player.position = Vector3(4,0,-20)
	scene.hud.notice_time = 0
	drain_dialogue(scene)
	check(director.start_event(director.events[2]), "broadcast eligible")
	scene.get_node("Facility")._process(.01)
	check(scene.get_node("Facility").interference.get_shader_parameter("strength") > .7, "broadcast drives CCTV interference")
	scene.interact(slice.get_node("isolate"))
	check(not slice.state.get("isolated",false), "cannot isolate during broadcast")
	slice.effects.advance(3)
	check(slice.effects.figure.visible, "broadcast appearance")
	check(slice.effects.audio.playing, "broadcast stream started")
	slice.effects.pending_steps.append({"at":slice.effects.time,"point":scene.player.position})
	slice.effects._process(.01)
	check(slice.effects.footsteps.playing, "spatial footstep stream started")
	await capture(scene, "broadcast")
	drain_dialogue(scene)
	director._process(9.1)
	scene.interact(slice.get_node("isolate"))
	check(slice.state.get("isolated",false), "isolator succeeds after broadcast")
	scene.player.position = Vector3(-5.5,0,-26)
	scene.player.aim_at(Vector3(0,1.5,-26))
	scene.interact(slice.get_node("session"))
	drain_dialogue(scene)
	scene.get_node("Facility/Reconstruction")._process(10.1)
	check(not slice.state.get("finished",false),"ending waits for visible reveal")
	scene.player.aim_at(Vector3(-5.5,1.5,-30))
	scene.get_node("Facility/Reconstruction")._process(2)
	check(slice.state.get("finished",false), "slice endpoint")
	scene.queue_free()
	await process_frame
	scene = load("res://scenes/slice/NightfallOpening.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	check(scene.m2.state.get("finished",false) and scene.door.opened, "reload preserves progression")
	for id in ["entry_open","residential_open","control_open"]:
		check(scene.get_node("Facility/Reconstruction/"+id).opened,"reload preserves room door: "+id)
	check(scene.get_node("Facility/Reconstruction").final_figure.visible,"reload preserves suite reveal")
	check(scene.m2.director.history.get("echo_broadcast",false), "scare history persists")
	check(not scene.m2.director.start_event(scene.m2.director.events[2]), "finished save cannot replay scare")
	check(scene.event_count == 0, "broadcast does not repeat")
	scene.queue_free()
	await process_frame
	OS.delay_msec(400)
	print("NIGHTFALL opening: ",checks," checks, failures=", failures)
	quit(1 if failures else 0)


func capture(scene: Node3D, label: String) -> void:
	var fx = scene.m2.effects
	var camera: Camera3D = scene.player.camera
	scene.player.aim_at(fx.figure.global_position + Vector3(0,1.3,0))
	await physics_frame
	var point: Vector3 = fx.figure.global_position + Vector3(0,1.3,0)
	check(not camera.is_position_behind(point), label + " in camera forward hemisphere")
	var query := PhysicsRayQueryParameters3D.create(camera.global_position,point,1,[scene.player.get_rid()])
	check(scene.get_world_3d().direct_space_state.intersect_ray(query).is_empty(), label + " unoccluded sightline")
	if DisplayServer.get_name() == "headless": return
	# Freeze only the fixture's encounter clock: render the exact authored 3-second beat.
	scene.m2.director.set_process(false)
	fx.advance(3)
	for frame in range(12): await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://qa/nightfall/m2-polish-"+label+".png")
	scene.m2.director.set_process(true)

func drain_dialogue(scene: Node3D) -> void:
	for tick in range(40): scene.get_node("Atmosphere/Ambience")._process(1.0)
