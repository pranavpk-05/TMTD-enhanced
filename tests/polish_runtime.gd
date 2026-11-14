extends "res://tests/memory_runtime.gd"

func run() -> void:
	if not OS.get_user_data_dir().replace("\\","/").contains("/audit/phase-3/"):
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
	var visuals = world.get_node("Visuals")
	check(visuals.ready_for_qa,"Polished visual scene initializes")
	check(visuals.evidence_art.photo_count == 3,"All existing photographic clue targets receive real artwork")
	check(visuals.evidence_art.FAMILY.get_width() <= 512 and visuals.evidence_art.STAFF.get_width() <= 512,"Photo imports are bounded for Web texture memory")
	check(visuals.furniture_finish.replaced == 8,"Eight placeholder furniture bodies receive refined rendering")
	check(visuals.signage_finish.plaques >= 12 and visuals.signage_finish.documents == 5,"Physical signage and canonical document text built")
	check(world.get_node("Number26").text.contains("103"),"Door sign agrees with existing sealed 103 interaction")
	check(not world.get_node("Number25").text.contains("101"),"Old corridor door no longer duplicates real apartment 101")
	var staff = world.get_node("Memories/Layout/staff")
	var before: Transform3D = staff.global_transform
	world.interactor.activated.emit(staff)
	check(world.get_node("Memories").state.get("staff",false),"Existing staff discovery signal still records evidence")
	check(world.hud.picture.visible and world.hud.picture.texture == visuals.evidence_art.STAFF,"Normal staff inspection displays its photograph")
	check(staff.global_transform == before,"Photo art does not move the clue/interaction body")
	world.hud.close_modal()
	check(world.hud.picture.texture == visuals.evidence_art.DRAWING,"Closing photo inspection restores original drawing texture")
	world.hud.inspect("drawing")
	check(world.hud.picture.texture == visuals.evidence_art.DRAWING and world.hud.picture.visible,"Drawing inspection still shows the original artwork")
	world.hud.close_modal()
	var photo = world.get_node("Court/Layout/photo")
	world.interactor.activated.emit(photo)
	check(world.get_node("Court").state.get("photo",false),"Family photograph still releases its original cupboard-latch state")
	check(world.hud.picture.texture == visuals.evidence_art.FAMILY,"Family inspection uses consistent December 2007 photograph")
	world.hud.close_modal()
	for path in ["Court/Layout/Bed","Court/Layout/Table","Court/Layout/Bench","Court/Layout/Seat","Court/Layout/Cupboard","Memories/Layout/AnnexBed","Bench15","Bench16"]:
		var body: StaticBody3D = world.get_node(path)
		check(body.collision_layer != 0 and body.has_node("FinishedFurniture"),"Refined furniture retains its original collision owner: "+path)
	world.queue_free()
	await frames(3)
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	print("POLISH_QA_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)
