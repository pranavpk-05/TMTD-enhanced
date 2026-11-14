extends SceneTree
func _initialize() -> void:
	run.call_deferred()
func run() -> void:
	var t := Time.get_ticks_usec()
	var scene = load("res://scenes/threat/ThreatCourt.tscn")
	print("PROFILE resource_load_ms=", (Time.get_ticks_usec()-t)/1000.0)
	for i in 3:
		t = Time.get_ticks_usec()
		var world = scene.instantiate()
		print("PROFILE instantiate_ms=", (Time.get_ticks_usec()-t)/1000.0)
		t = Time.get_ticks_usec()
		root.add_child(world)
		await process_frame
		await process_frame
		print("PROFILE ready_ms=", (Time.get_ticks_usec()-t)/1000.0, " texture_bytes=", RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED))
		world.queue_free()
		await process_frame
		for n in 20:
			OS.delay_msec(20)
			await process_frame
	quit()
