extends "res://tests/memory_runtime.gd"

func no_colliders(node: Node) -> bool:
	if node is CollisionObject3D or node is CollisionShape3D:
		return false
	for child in node.get_children():
		if not no_colliders(child):
			return false
	return true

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
	await frames(15)
	var visuals = world.get_node("Visuals")
	var mix = world.get_node("Atmosphere/Mix")
	var lights = visuals.lighting
	var actor = world.get_node("ThreatDirector/Round")
	var presentation = actor.get_node("Presentation")
	actor.set_physics_process(false)
	check(visuals.ready_for_qa,"Visual initialization completed")
	check(visuals.dressing.rooms.size() == 8,"Eight existing room/connector regions dressed")
	check(visuals.treated_meshes >= 100,"Existing world meshes receive material treatment")
	check(no_colliders(visuals),"World dressing adds no collision or ray obstacles")
	check(no_colliders(presentation),"Actor presentation adds no collision or hitboxes")
	check(is_equal_approx(actor.get_node("Shape").shape.radius,.27) and is_equal_approx(actor.get_node("Shape").shape.height,1.9),"Round capsule dimensions preserved")
	check(not actor.get_node("Coat").visible and presentation.visible,"New coat presentation replaces rendering only")
	check(presentation.torso.get_child(0).material_override.get_shader_parameter("local_projection"),"Actor cloth texture remains attached during movement")
	for region in visuals.dressing.rooms:
		var kit = visuals.dressing.rooms[region]
		check(kit.get_child_count() > 0,"Renderable dressing region " + region)
		for child in kit.get_children():
			if child is MultiMeshInstance3D:
				check(child.get_aabb().size.length() < 25,"Batched props remain in bounded room: " + region)
	mix.reduced_effects = false
	mix.apply_graphics()
	lights.set_reduced(false)
	check(lights.environment.fog_enabled,"Normal mode enables restrained depth haze")
	check(lights.shadow_lights.size() == 2,"New shadow budget capped at two existing room lights")
	for light in lights.shadow_lights:
		check(light.shadow_enabled,"Normal room shadows enabled")
	world.get_node("Court").state.power = false
	lights.update_power(true)
	for light in lights.service_practicals:
		check(light.light_energy == 0,"SERVICE practical off before power")
	for glass in lights.service_glass:
		check(glass.emission_energy_multiplier == 0,"SERVICE fixture emission off before power")
	world.get_node("Court").state.power = true
	lights.update_power()
	for light in lights.service_practicals:
		check(light.light_energy > 0,"SERVICE practical follows restoration")
	for glass in lights.service_glass:
		check(glass.emission_energy_multiplier > 0,"SERVICE fixture emission follows restoration")
	var corridor: Light3D = world.get_node("CorridorLight")
	var base_energy := corridor.light_energy
	var effects = world.get_node("Atmosphere/Effects")
	effects.begin({"effect":"light","point":corridor.position,"sound":"creak"})
	effects.advance(1.5)
	lights._process(.1)
	check(corridor.light_energy < base_energy,"Phase 6.5 light dip keeps sole ownership of existing energy")
	effects.cleanup()
	check(is_equal_approx(corridor.light_energy,base_energy),"Scare light cleanup restores exact energy")
	mix.reduced_effects = true
	mix.apply_graphics()
	await frames(3)
	check(not lights.environment.fog_enabled,"Reduced mode disables added haze")
	check(is_equal_approx(root.scaling_3d_scale,.75),"Existing reduced render scale retained")
	for light in lights.shadow_lights:
		check(not light.shadow_enabled,"Reduced mode disables added room shadows")
	for motes in visuals.effects.dust:
		check(not motes.visible and not motes.emitting,"Reduced mode hides and stops local dust")
	actor.visible = true
	var body_pose: Transform3D = actor.transform
	for state in ["dormant","listening","investigating","searching","pursuing","lost","cooldown"]:
		actor.state = state
		presentation._process(.1)
		check(presentation.pose_state == state and actor.transform == body_pose,"Presentation reads without mutating AI/body: " + state)
	actor.windup = .4
	presentation._process(.1)
	check(presentation.pose_state == "attack_warning","Existing windup drives the reach pose")
	actor.windup = 0
	world.set_modal(true)
	var pose: Transform3D = presentation.torso.transform
	presentation._process(1)
	check(presentation.torso.transform == pose,"Inspection freezes procedural actor motion")
	world.set_modal(false)
	for bus in ["Ambience","Effects","Threat","Music"]:
		mix.set_level(bus,0,false)
		check(AudioServer.is_bus_mute(AudioServer.get_bus_index(bus)),"Audio control survives visual pass: " + bus)
		mix.set_level(bus,.75,false)
	check(world.interactor.target_position == Vector3(0,0,-2.5),"Interaction reach unchanged")
	check(world.player.camera.fov == 75,"Camera FOV unchanged")
	world.queue_free()
	await frames(3)
	for index in 20:
		OS.delay_msec(20)
		await process_frame
	print("VISUAL_QA_RESULT checks=",checks," failures=",failures.size())
	quit(0 if failures.is_empty() else 1)
