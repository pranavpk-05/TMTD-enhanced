extends "res://tests/nightfall_input_walk.gd"
var checks: int = 0
func check(value: bool, label: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(label)

func use04(id: String) -> void:
	await use_item(scene.m2.get_node(id))
	scene.hud.close_modal()

func run() -> void:
	if not "chapter-only" in OS.get_cmdline_user_args():
		await super.run()
		return
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"): quit(2); return
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	if not scene.m2.state.get("finished",false):
		push_error("chapter-only requires a genuinely completed Session 03 checkpoint")
		quit(2)
		return
	await chapter_extension()
	print("SESSION04 chapter-only failures=",failures)
	scene.queue_free()
	await process_frame
	await create_timer(.4).timeout
	quit(1 if failures else 0)

func chapter_extension() -> void:
	capture_prefix = "s04"
	var chapter: Node3D = scene.m2.session04
	check(scene.m2.state.get("session_revealed",false),"legacy Session 03 completion retained")
	check(scene.hud.objective.text.contains("RETURN AUDIT"),"Session 03 points to continuation")
	check(chapter.gate.collision_layer == 1,"audit locked before identity")
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-5.5,0,-20))
	await walk(Vector3(-5.5,0,-26))
	await walk(Vector3(-7,0,-26))
	await use04("s04_identity")
	check(chapter.flag("s04_started") and chapter.gate.collision_layer == 0,"identity releases physical shutter")
	await walk(Vector3(-10.5,0,-26))
	await shot("hero",Vector3(-13,1.4,-30.5))
	await use04("s04_hint")
	check(scene.hud.subtitle.text.contains("INTAKE"),"early assistance identifies next sources")
	await walk(Vector3(-11,0,-27))
	await use04("s04_a")
	check(scene.hud.objective.text.contains("compare"),"one record is insufficient")
	await walk(Vector3(-15,0,-27))
	await use04("s04_b")
	await process_frame
	check(chapter.flag("s04_a") and chapter.flag("s04_b"),"both recordings reachable through E")
	check(chapter.flag("s04_double") and chapter.actor.visible,"contradiction brings reference performer into view")
	await shot("reference",chapter.actor.global_position+Vector3(0,1.4,0))
	await walk(Vector3(-15.5,0,-25.8))
	await use04("s04_order")
	await walk(Vector3(-11.5,0,-26))
	await use04("s04_ledger")
	check(scene.hud.objective.text.contains("ROOM"),"provenance leads to channel test")
	# Reload while investigating: old save namespace/booleans, not authored JSON.
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	chapter = scene.m2.session04
	check(chapter.flag("s04_order") and chapter.flag("s04_b"),"mid-chapter reload retains evidence")
	check(chapter.gate.collision_layer == 0,"mid-chapter reload restores passage")
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-5.5,0,-20))
	await walk(Vector3(-5.5,0,-26))
	await walk(Vector3(-11,0,-26))
	await walk(Vector3(-12,0,-28.3))
	await use04("s04_contact")
	check(not chapter.flag("s04_test"),"speech-only channel cannot satisfy experiment")
	await use04("s04_channel")
	await use04("s04_contact")
	check(chapter.flag("s04_test"),"fresh contact recorded only on isolated room channel")
	await walk(Vector3(-11,0,-27))
	await use04("s04_accept_a")
	check(not chapter.flag("s04_solved"),"wrong conclusion gives recoverable feedback")
	await use04("s04_hint")
	await use04("s04_accept_b")
	check(chapter.flag("s04_solved"),"correct conclusion resolves conflict")
	var before_choice: Dictionary = scene.checkpoint.data.duplicate(true)
	await walk(Vector3(-14,0,-26.3))
	await use04("s04_preserve")
	check(chapter.flag("s04_choice") and not chapter.flag("s04_erased"),"preserve outcome stored")
	await use04("s04_erase")
	check(not chapter.flag("s04_erased"),"decision cannot accidentally flip on repeated use")
	await walk(Vector3(-13,0,-26.3))
	await use04("s04_message")
	await shot("message",chapter.actor.global_position+Vector3(0,1.4,0))
	for frame in range(1400):
		if chapter.flag("s04_done"): break
		scene.player.aim_at(chapter.actor.global_position+Vector3(0,1.4,0))
		await physics_frame
	if not chapter.flag("s04_done"):
		print("PRESERVE diagnostic clock=",chapter.clock," seen=",chapter.seen," position=",chapter.actor.position," yaw=",chapter.actor.rotation.y," audio=",scene.get_node("Atmosphere/Ambience").speaking)
	check(chapter.flag("s04_done"),"preserve reaches earned revelation")
	scene.hud.close_modal()
	check(scene.hud.objective.text.contains("continuation pending"),"endpoint gives honest next objective")
	# Restore an actual earlier in-game checkpoint to test the other branch, QA only.
	scene.checkpoint.data = before_choice
	check(scene.checkpoint.write_checkpoint(),"restore supported pre-choice checkpoint in isolated fixture")
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	chapter = scene.m2.session04
	await walk(Vector3(3,0,1))
	await walk(Vector3(3,0,-3))
	await walk(Vector3(0,0,-3))
	await walk(Vector3(0,0,-20))
	await walk(Vector3(-5.5,0,-20))
	await walk(Vector3(-5.5,0,-26))
	await walk(Vector3(-11,0,-26))
	await walk(Vector3(-15,0,-26.3))
	await use04("s04_erase")
	check(chapter.flag("s04_erased"),"erase outcome stored")
	await walk(Vector3(-15,0,-27))
	await use04("s04_b")
	check(scene.hud.title.text.contains("ERASED"),"erased copy unavailable but case transcript retained")
	await walk(Vector3(-13,0,-26.3))
	await use04("s04_message")
	await shot("erase",chapter.actor.global_position+Vector3(0,1.4,0))
	for frame in range(1400):
		if chapter.flag("s04_done"): break
		scene.player.aim_at(chapter.actor.global_position+Vector3(0,1.4,0))
		await physics_frame
	check(chapter.flag("s04_done"),"erase also reaches revelation")
	scene.hud.close_modal()
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	check(scene.m2.session04.flag("s04_done") and scene.m2.session04.flag("s04_erased"),"ending and choice survive reload")
	print("SESSION04 checks=",checks," failures=",failures)
