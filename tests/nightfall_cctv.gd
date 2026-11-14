extends SceneTree

func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	if not "qa/nightfall" in OS.get_user_data_dir().replace("\\", "/"):
		quit(2)
		return
	var scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	scene.checkpoint.reset()
	scene.queue_free()
	await process_frame
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	await process_frame
	var facility = scene.get_node("Facility")
	var failures := 0
	if facility.screens[0].albedo_texture != null: failures += 1
	scene.m2.state.facility_power = true
	facility.apply_power()
	scene.player.position = Vector3(4,0,-20)
	scene.player.aim_at(Vector3(5,1.65,-22))
	await create_timer(.6).timeout
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/continuation-cctv.png")
		for index in facility.feeds.size():
			var picture: Image = facility.feeds[index].get_texture().get_image()
			picture.save_png("res://qa/nightfall/continuation-feed-%d.png" % index)
			var low := 1.0
			var high := 0.0
			for x in range(0,picture.get_width(),8):
				for y in range(0,picture.get_height(),8):
					var value: float = picture.get_pixel(x,y).get_luminance()
					low = minf(low,value)
					high = maxf(high,value)
			if high-low < .05: failures += 1
			print("CCTV feed ",index," luminance_range=",high-low)
		scene.player.position = Vector3(-6,0,-20)
		scene.player.aim_at(Vector3(-8.29,1.5,-20))
		scene.torch.acquired = true
		scene.torch.charge = 70
		await create_timer(.3).timeout
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/master-family-photo.png")
		scene.player.position = Vector3(6.7,0,-21)
		scene.player.aim_at(Vector3(7.15,1.4,-23.1))
		await create_timer(.2).timeout
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/master-equipment.png")
		scene.player.position = Vector3(-4,0,-20)
		scene.player.aim_at(Vector3(-7,1,-21))
		await create_timer(.2).timeout
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/master-apartment.png")
		scene.player.position = Vector3(0,0,-11)
		scene.player.aim_at(Vector3(3.5,1,-11))
		await create_timer(.2).timeout
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/nightfall/master-observation.png")
	scene.m2.state.facility_power = false
	facility.apply_power()
	if facility.screens[0].albedo_texture != null: failures += 1
	print("NIGHTFALL CCTV failures=",failures)
	scene.queue_free()
	await process_frame
	await create_timer(.4).timeout
	quit(1 if failures else 0)
