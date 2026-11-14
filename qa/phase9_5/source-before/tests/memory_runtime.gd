extends SceneTree

var failures: Array[String] = []
var checks: int = 0
var world: Node
var player: SlicePlayer

func check(value: bool, message: String) -> void:
	checks += 1
	if not value:
		failures.append(message)
		push_error("QA FAILED: " + message)
	else:
		print("QA PASS: ", message)

func frames(count: int) -> void:
	for index in count:
		await physics_frame
		await process_frame

func key(code: int) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.keycode = code
	event.pressed = true
	Input.parse_input_event(event)
	await frames(2)
	event = event.duplicate()
	event.pressed = false
	Input.parse_input_event(event)
	await frames(2)

func walk_to(point: Vector3, limit: int = 350) -> void:
	player.yaw_target = 0
	player.rotation.y = 0
	for index in limit:
		if not is_instance_valid(player):
			return # Expected when the real completion Area changes the scene.
		var diff := point - player.position
		if Vector2(diff.x, diff.z).length() < 0.2:
			break
		for action in ["move_left", "move_right", "move_forward", "move_back"]:
			Input.action_release(action)
		if absf(diff.x) > 0.13:
			Input.action_press("move_right" if diff.x > 0 else "move_left")
		if absf(diff.z) > 0.13:
			Input.action_press("move_back" if diff.z > 0 else "move_forward")
		await frames(1)
	for action in ["move_left", "move_right", "move_forward", "move_back"]:
		Input.action_release(action)
	await frames(8)
	check(Vector2(player.position.x-point.x, player.position.z-point.z).length() < 0.4, "Walked collision route to " + str(point))

func use_target(target: Node3D, point: Vector3) -> void:
	player.aim_at(point)
	await frames(4)
	check(world.interactor.current_target() == target, "Ray detects " + target.name)
	await key(KEY_E)

func capture(name: String) -> void:
	if DisplayServer.get_name() == "headless":
		return
	await RenderingServer.frame_post_draw
	var destination := OS.get_environment("TMTD_QA_CAPTURE")
	if not destination.is_empty():
		root.get_texture().get_image().save_png(destination.path_join(name + ".png"))

func _initialize() -> void:
	run.call_deferred()

func run() -> void:
	if not OS.get_user_data_dir().replace("\\", "/").contains("/audit/phase-3/"):
		push_error("Run QA with APPDATA pointing to audit/phase-3/test-profile; refusing to touch real saves.")
		quit(2)
		return
	var fixture = load("res://scripts/systems/checkpoint.gd").new()
	fixture.reset()
	fixture.free()
	world = load("res://scenes/memory/RememberingCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	player = world.player
	await frames(10)
	check(player.is_on_floor(), "Player grounded")

	var memory = world.get_node("Memories")

	var ml = memory.get_node("Layout")
	for warning in ["GLASS", "LOOSE SHELF", "DAMAGED LIVE"]:
		var visible_warning := false
		for child in ml.get_children():
			if child is Label3D and child.text.begins_with(warning) and child.visible:
				visible_warning = true
		check(visible_warning, "Physical warning present before activation: " + warning)
	await walk_to(Vector3(2,0,3.4))
	await use_target(ml.get_node("staff"),Vector3(3,1.6,3.8))
	await key(KEY_E)
	await walk_to(Vector3(0,0,3.5))
	await capture("reception")
	var mouse := InputEventMouseMotion.new()
	mouse.relative = Vector2(30, -15)
	Input.parse_input_event(mouse)
	await frames(15)
	if DisplayServer.get_name() != "headless":
		check(absf(player.rotation.y) > 0.02 and player.camera.rotation.x > 0.01, "Mouse look responds with yaw and pitch")
	else:
		print("QA NOT RUN: headless mouse capture; exercised separately in native run")
	player.yaw_target = 0
	player.pitch_target = 0
	await frames(15)
	Input.action_press("move_forward")
	await frames(30)
	Input.action_release("move_forward")
	check(player.position.z < 2.5, "Forward walking moves player")
	Input.action_press("run")
	Input.action_press("move_forward")
	await frames(30)
	Input.action_release("run")
	Input.action_release("move_forward")
	check(player.position.z < 0.8, "Running advances faster")
	Input.action_press("move_forward")
	await frames(90)
	Input.action_release("move_forward")
	check(player.position.z > -0.7, "Reception desk blocks capsule")
	await use_target(world.get_node("TorchPickup"), Vector3(-1.1,1.25,-1.35))
	check(world.torch.acquired and world.torch.visible, "Torch pickup equips beam")
	await key(KEY_F)
	check(not world.torch.visible, "Torch switches off")
	await key(KEY_F)
	world.torch.charge = 5
	Input.action_press("wind")
	await frames(30)
	Input.action_release("wind")
	check(world.torch.charge > 12, "Wind restores charge")
	world.torch.charge = 0
	await frames(2)
	check(not world.torch.visible, "Empty torch has no beam")
	Input.action_press("wind")
	await frames(15)
	Input.action_release("wind")
	check(world.torch.visible, "Empty torch recovers by winding")
	await use_target(world.get_node("Drawing"), Vector3(1.05,1.23,-1.35))
	check(world.hud.modal == "drawing" and player.locked, "Drawing opens and locks movement")
	check(not world.get_node("Drawing").visible, "Collected sheet removed from tray; no duplicate paper")
	await capture("drawing-front")
	await key(KEY_SPACE)
	check(world.hud.reversed and world.hud.description.text.contains("I'll ring"), "Drawing reverse available immediately")
	await capture("drawing-reverse")
	var before := player.position
	Input.action_press("move_back")
	await frames(20)
	Input.action_release("move_back")
	check(player.position.distance_to(before) < 0.05, "Inspection prevents movement")
	await key(KEY_E)
	check(world.hud.modal.is_empty() and not player.locked, "E closes without reopening inspection")
	await walk_to(Vector3(-2.8,0,0))
	await use_target(world.get_node("BoardTarget"), Vector3(-4.6,1.65,-1))
	check(world.hud.modal == "board" and world.checkpoint.data.clue, "Meaningful premises clue inspected")
	await capture("premises-clue")
	await key(KEY_E)
	check(world.checkpoint.data.event and world.event_count == 1, "Narrative warning fires once")
	check(world.get_node("WarningAudio").playing, "Narrative audio stream playing")
	world.check_progress()
	check(world.event_count == 1, "Repeated progression does not replay event")
	await walk_to(Vector3(-3,0,-3.5))
	await walk_to(Vector3(0,0,-3.5))
	Input.action_press("move_forward")
	await frames(60)
	Input.action_release("move_forward")
	check(player.position.z > -4.6, "Closed corridor door blocks movement")
	await walk_to(Vector3(0,0,-3.5))
	await use_target(world.door, Vector3(0,1.4,-4.9))
	await frames(50)
	check(world.door.opened and not world.door.moving, "Door opens with collision animation")
	await use_target(world.door, Vector3(-1.10,1.4,-5.12))
	await frames(50)
	check(not world.door.opened, "Open door can be closed")
	await use_target(world.door, Vector3(0,1.4,-4.9))
	await frames(50)
	check(world.door.opened, "Closed door reopens")
	world.save()
	check(world.checkpoint.read_checkpoint() and world.checkpoint.data.event and world.checkpoint.data.door, "Checkpoint reload preserves door and one-shot state")
	check(FileAccess.file_exists(world.checkpoint.PATH + ".bak"), "Previous checkpoint backed up")


	await walk_to(Vector3(0,0,-14.5))
	await use_target(ml.get_node("replay"),Vector3(1,1.6,-16))
	check(world.hud.description.text.contains("HISTORICAL BUFFER"), "Misleading intercom is fixed historical material")
	await key(KEY_E)
	await walk_to(Vector3(0,0,-19.5))
	await walk_to(Vector3(-5,0,-19.5))
	var layout = world.get_node("Court/Layout")
	await use_target(layout.get_node("photo"), Vector3(-6,1.2,-18.4))
	await capture("apartment-evidence")
	await key(KEY_E)
	check(world.get_node("Court").state.get("photo",false), "Photo releases key cupboard")

	await walk_to(Vector3(-7,0,-20))
	await use_target(ml.get_node("walker"),Vector3(-7.8,.6,-21))
	await key(KEY_E)
	await walk_to(Vector3(-7,0,-19.5))
	await walk_to(Vector3(-10.5,0,-19.5))
	await walk_to(Vector3(-10.5,0,-20.5))
	await use_target(ml.get_node("annex"),Vector3(-11,1,-18.5))
	await key(KEY_E)
	check(memory.state.get("stage_b",false), "Drawing stage B grounded in walker and real annex")
	world.hud.inspect("drawing")
	await frames(3)
	check(world.hud.description.text.contains("Comparison B"), "Journal presents comparison B")
	await capture("drawing-stage-b")
	await key(KEY_E)
	await use_target(ml.get_node("receipts"),Vector3(-11,.8,-22))
	await key(KEY_E)
	await walk_to(Vector3(-10.5,0,-19.5))
	await walk_to(Vector3(-7,0,-19.5))
	await walk_to(Vector3(-7,0,-20))
	await use_target(layout.get_node("key"), Vector3(-8.2,1.1,-20))
	await key(KEY_E)
	await use_target(layout.get_node("link"), Vector3(-7,1.1,-22))
	await key(KEY_E)
	await walk_to(Vector3(-3,0,-19.5))
	await walk_to(Vector3(0,0,-19.5))
	await walk_to(Vector3(5,0,-19.5))
	await use_target(layout.get_node("fuse"), Vector3(5,1.1,-21))
	await key(KEY_E)

	await use_target(ml.get_node("log"),Vector3(6,1.2,-19.4))
	await key(KEY_E)
	await walk_to(Vector3(2.8,0,-19.5))
	await walk_to(Vector3(2.8,0,-22.7))
	check(ml.get_node("glass").trigger_count > 0 and player.walk_speed < 2, "Warned glass hazard disrupts footing")
	await use_target(ml.get_node("sweep"),Vector3(3,1.1,-22))
	await key(KEY_E)
	check(memory.state.get("cleared",false) and player.walk_speed == 2.7, "Glass clearing restores safe footing")
	await walk_to(Vector3(2.8,0,-19.5))
	await walk_to(Vector3(7.5,0,-19.5))
	await walk_to(Vector3(7.5,0,-18.8))
	check(ml.get_node("shelf").trigger_count > 0, "Loose shelf triggered by approach")
	await walk_to(Vector3(7.5,0,-20))
	await walk_to(Vector3(5,0,-19.5))
	await walk_to(Vector3(5,0,-18))
	await use_target(ml.get_node("brace"),Vector3(6,1,-18))
	await key(KEY_E)

	check(memory.state.get("braced",false), "Mechanical trap countermeasure persists")
	var shelf_trips: int = ml.get_node("shelf").trigger_count
	await walk_to(Vector3(7.5,0,-19.5))
	await walk_to(Vector3(7.5,0,-18.8))
	check(ml.get_node("shelf").trigger_count == shelf_trips, "Braced shelf cannot retrigger")
	await walk_to(Vector3(7.5,0,-19.5))
	await walk_to(Vector3(5,0,-19.5))
	check(world.get_node("Court").state.get("fuse",false) and world.get_node("Court").state.get("link",false), "Both components collected")
	await walk_to(Vector3(0,0,-19.5))
	await walk_to(Vector3(0,0,-23.5))
	await use_target(layout.get_node("MaintenanceBarrier"),Vector3(0,1.3,-25))
	await key(KEY_E)
	await walk_to(Vector3(0,-2,-34))
	check(player.position.y < -1.8, "Ramp descends to lower plant room")
	await walk_to(Vector3(0,-2,-37.3))
	await use_target(layout.get_node("Generator"),Vector3(0,-1,-39))
	await key(KEY_E)
	check(not world.get_node("Court").state.get("power",false), "Incomplete generator cannot start")
	await walk_to(Vector3(-1,-2,-36.5))
	await use_target(layout.get_node("panel"),Vector3(-1,-0.6,-35))
	await key(KEY_E)
	await walk_to(Vector3(1,-2,-36.5))
	await use_target(layout.get_node("selector"),Vector3(1,-0.6,-35))
	await key(KEY_E)
	await walk_to(Vector3(0,-2,-37.3))
	await use_target(layout.get_node("Generator"),Vector3(0,-1,-39))
	await key(KEY_E)

	check(world.get_node("Court").state.get("power",false), "SERVICE restoration succeeds")
	await walk_to(Vector3(-2.8,-2,-37))
	check(ml.get_node("wire").trigger_count > 0 and player.walk_speed < 2, "Powered damaged spur is unsafe")
	await walk_to(Vector3(-3.4,-2,-36))
	await walk_to(Vector3(-3.4,-2,-34))
	await use_target(ml.get_node("cutoff"),Vector3(-3,-.6,-34))
	await key(KEY_E)
	var trips: int = ml.get_node("wire").trigger_count
	await walk_to(Vector3(-3.4,-2,-36))
	await walk_to(Vector3(-2.8,-2,-37))
	check(ml.get_node("wire").trigger_count == trips, "Isolated spur cannot retrigger")
	await use_target(ml.get_node("trace"),Vector3(-2,-.5,-39))
	await key(KEY_E)
	await walk_to(Vector3(1.8,-2,-37.3))
	await use_target(ml.get_node("archive"),Vector3(2,-.5,-39))
	await capture("uncut-record")
	await key(KEY_E)
	check(memory.state.get("stage_c",false), "Complete evidence gives drawing revelation C")
	world.hud.inspect("drawing")
	await frames(3)
	check(world.hud.description.text.contains("Comparison C"), "Drawing payoff connects Tara and Anika")
	await capture("drawing-stage-c")
	await key(KEY_E)
	memory.evaluate()
	check(memory.state.get("stage_c",false), "Re-evaluation is idempotent")
	await walk_to(Vector3(0,-2,-37.3))
	await walk_to(Vector3(0,0,-23))
	await walk_to(Vector3(0,0,-19.5))
	await walk_to(Vector3(-5.5,0,-19.5))
	await walk_to(Vector3(-5.5,0,-22.5))
	await walk_to(Vector3(-5.5,0,-26))
	await use_target(layout.get_node("FinalGate"),Vector3(-5.5,1.3,-27.7))
	await key(KEY_E)
	await capture("west-approach")
	check(world.get_node("Court").state.get("escape",false), "Phase 4 escape milestone reachable")
	world.save()
	world.reload_checkpoint()
	await frames(20)
	world = current_scene
	check(world.get_node("Court").state.get("power",false) and world.get_node("Court").state.get("escape",false), "Restored power and milestone persist")

	check(world.get_node("Memories").state.get("stage_c",false), "Drawing revelation persists across scene reload")
	check(world.get_node("Memories").state.get("braced",false) and world.get_node("Memories").state.get("isolated",false), "Hazard countermeasures persist")

	var original_save := FileAccess.get_file_as_string(world.checkpoint.PATH)
	var older: Dictionary = world.checkpoint.data.duplicate(true)
	older.erase("memory")
	var fixture_file := FileAccess.open(world.checkpoint.PATH, FileAccess.WRITE)
	fixture_file.store_string(JSON.stringify(older))
	fixture_file.close()
	world.reload_checkpoint()
	await frames(20)
	world = current_scene
	check(world.get_node("Court").state.get("power",false) and world.get_node("Memories").state.is_empty(), "Phase 4 save loads with power and fresh memory state")
	fixture_file = FileAccess.open(world.checkpoint.PATH, FileAccess.WRITE)
	fixture_file.store_string(original_save)
	fixture_file.close()
	var invalid: Dictionary = world.checkpoint.data.duplicate(true)
	invalid.memory = {"stage_c":true}
	check(not world.checkpoint.valid(invalid), "Impossible revelation state rejected")
	print("MEMORY_QA_RESULT checks=",checks," failures=",failures.size())
	current_scene.queue_free()
	await frames(3)
	for index in 10:
		OS.delay_msec(20)
		await frames(2)
	quit(0 if failures.is_empty() else 1)
