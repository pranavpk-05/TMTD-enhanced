extends "res://tests/threat_progression.gd"

# Real-time rendered survival route. No fixed-fps simulation, camera/AI freezing,
# pose teleport or screenshot I/O. Original route assertions still run unchanged.
var samples: Dictionary = {}
var previous_usec := 0
var begin_usec := 0
var applied_scene := 0
var reduced_mode := false
var marks: Array[Dictionary] = []
var completed := false
var frame_total := 0
var discarded_startup_frames := 0
var report_written := false
var sample_scene := 0
var startup_frames := 0
var corridor_confirmed := false
var spikes: Array[Dictionary] = []

func run() -> void:
	if DisplayServer.get_name() == "headless":
		push_error("Gameplay performance requires native rendering")
		quit(2)
		return
	root.size = Vector2i(1920,1080)
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0
	Engine.time_scale = 1
	reduced_mode = OS.get_environment("TMTD_QA_REDUCED") == "1"
	begin_usec = Time.get_ticks_usec()
	previous_usec = begin_usec
	process_frame.connect(sample_frame)
	await super.run()
	completed = failures.is_empty()
	write_report()

func frames(count: int) -> void:
	for index in count:
		await physics_frame
		await process_frame
		if is_instance_valid(world) and world.has_node("Atmosphere/Mix") and world.get_instance_id() != applied_scene:
			var mix = world.get_node("Atmosphere/Mix")
			mix.reduced_effects = reduced_mode
			mix.apply_graphics()
			applied_scene = world.get_instance_id()

func capture(label: String) -> void:
	marks.append({"mark":label,"elapsed_s":(Time.get_ticks_usec()-begin_usec)/1000000.0})
	# Intentionally no image readback/compression during the measured route.

func walk_to(point: Vector3, limit: int = 350) -> void:
	await super.walk_to(point,limit)
	# A fast player can legitimately avoid encounter C. This acceptance route waits
	# in the existing sightline so the real actor has time to confirm corridor sight.
	if not corridor_confirmed and point.is_equal_approx(Vector3(0,0,-14.5)):
		var actor = world.get_node("ThreatDirector/Round")
		player.aim_at(actor.global_position+Vector3(0,1.3,0))
		for index in 360:
			if actor.state == "pursuing":
				corridor_confirmed = true
				break
			await frames(1)
		check(corridor_confirmed,"Real-time route waits for genuine corridor pursuit before continuing")

func sample_frame() -> void:
	var now := Time.get_ticks_usec()
	var duration := (now-previous_usec)/1000.0
	previous_usec = now
	if not is_instance_valid(world) or not world.has_node("Atmosphere/Ambience") or not world.has_node("Player"):
		discarded_startup_frames += 1
		return
	var subject: SlicePlayer = world.get_node("Player")
	if sample_scene != world.get_instance_id():
		sample_scene = world.get_instance_id()
		startup_frames = 4
	var actor = world.get_node("ThreatDirector/Round")
	var area: String = world.get_node("Atmosphere/Ambience").room_at(subject.global_position)
	var label := "inspection" if subject.locked else area
	if not subject.locked and actor.state == "pursuing":
		label = "round_pursuit"
	if startup_frames > 0:
		label = "startup_or_reload"
		startup_frames -= 1
	if duration > 33.333:
		spikes.append({"ms":duration,"scenario":label,"elapsed_s":(now-begin_usec)/1000000.0,
			"player":str(subject.global_position),"state":actor.state})
		spikes.sort_custom(func(a: Dictionary,b: Dictionary) -> bool: return a.ms > b.ms)
		if spikes.size() > 20:
			spikes.pop_back()
	if not samples.has(label):
		samples[label] = {"times":[],"moving_frames":0,"dust_frames":0,"states":{}}
	var group: Dictionary = samples[label]
	group.times.append(duration)
	if Vector2(subject.velocity.x,subject.velocity.z).length() > .2:
		group.moving_frames += 1
	if world.has_node("Visuals") and is_instance_valid(world.get_node("Visuals").effects):
		for emitter in world.get_node("Visuals").effects.dust:
			if emitter.visible and emitter.emitting:
				group.dust_frames += 1
				break
	group.states[actor.state] = group.states.get(actor.state,0)+1
	frame_total += 1

func write_report() -> void:
	if report_written:
		return
	report_written = true
	var rows: Array[Dictionary] = []
	for label in samples:
		var group: Dictionary = samples[label]
		var timings: Array = group.times
		timings.sort()
		var total := 0.0
		var over16 := 0
		var over33 := 0
		var over50 := 0
		for value in timings:
			total += value
			over16 += int(value > 16.667)
			over33 += int(value > 33.333)
			over50 += int(value > 50)
		var count := timings.size()
		var row := {"scenario":label,"frames":count,"seconds":total/1000,
			"average_fps":count*1000/total,"mean_ms":total/count,
			"p50_ms":timings[int(count*.5)],"p95_ms":timings[mini(count-1,int(count*.95))],
			"p99_ms":timings[mini(count-1,int(count*.99))],"max_ms":timings[-1],
			"over_16_667_ms":over16,"over_33_333_ms":over33,"over_50_ms":over50,
			"moving_frames":group.moving_frames,"dust_frames":group.dust_frames,"states":group.states}
		rows.append(row)
		print("GAMEPLAY_PERF ",JSON.stringify(row))
	var output := OS.get_environment("TMTD_QA_PERFORMANCE")
	if output.is_empty():
		return
	var file := FileAccess.open(output,FileAccess.WRITE)
	file.store_string(JSON.stringify({"resolution":"1920x1080","reduced":reduced_mode,
		"render_scale":.75 if reduced_mode else 1.0,"vsync":false,"fps_cap":0,
		"engine_time_scale":Engine.time_scale,"fixed_fps_cli":false,
		"cpu":OS.get_processor_name(),"os":OS.get_version(),"gpu":RenderingServer.get_video_adapter_name(),
		"method":"Actual rendered frames during original collision/input/AI survival regression; no screenshots",
		"automated_input":true,"wall_seconds":(Time.get_ticks_usec()-begin_usec)/1000000.0,
		"route_checks":checks,"route_failures":failures,"completed":completed,
		"discarded_no_world_frames":discarded_startup_frames,"sampled_frames":frame_total,
		"bookmarks":marks,"significant_spikes":spikes,"scenarios":rows},"\t"))
	file.close()
	print("GAMEPLAY_PERF_SAVED ",output)

func _finalize() -> void:
	if not report_written and not samples.is_empty():
		completed = failures.is_empty() and checks >= 88
		write_report()
