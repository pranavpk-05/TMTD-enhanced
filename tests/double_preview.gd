extends SceneTree
func _initialize() -> void: call_deferred("run")
func shot(id: String) -> void:
	for frame in range(12): await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://qa/nightfall/m28-character-"+id+".png")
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
	var mesh: MeshInstance3D = actor.get_node("Pelvis/Chest/HeadLook/Cant/SculptedHead")
	var arrays: Array = mesh.mesh.surface_get_arrays(0)
	for index in range(arrays[Mesh.ARRAY_VERTEX].size()):
		var vertex: Vector3 = arrays[Mesh.ARRAY_VERTEX][index]
		if absf(vertex.x) < .002 and vertex.y > 0 and vertex.y < .02 and vertex.z < -.1:
			print("HEAD front vertex=",vertex," normal=",arrays[Mesh.ARRAY_NORMAL][index]," uv=",arrays[Mesh.ARRAY_TEX_UV][index]); break
	scene.player.position = Vector3(-1.25,-2,-37.5)
	scene.player.aim_at(actor.position+Vector3(0,1,0))
	actor.pose(2.5,scene.player.camera.global_position,false)
	await shot("front")
	scene.player.position = Vector3(-1.25,-2,-35.3)
	scene.player.aim_at(actor.position+Vector3(0,1.65,0))
	await shot("face")
	print("DOUBLE triangles=",actor.triangle_count," animation_states=",actor.tree.tree_root.get_node_list())
	scene.queue_free(); await process_frame; await create_timer(.4).timeout
	quit()
