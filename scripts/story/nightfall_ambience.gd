extends "res://scripts/atmosphere/audio_mix.gd"
# Existing director adapter owns the Nightfall mix and dialogue transport.
signal footfall(point: Vector3)
var owner_slice: Node
var state: Dictionary:
	get: return owner_slice.state
var hush: float:
	get: return owner_slice.hush
	set(value): owner_slice.hush = value
var lines: Dictionary = {}
var pending: Array[Dictionary] = []
var speaking: Dictionary = {}
var dialogue_time: float = 0
var gap: float = 0
var phase: String = "quiet"
var heard: Array[String] = []
var handset: AudioStreamPlayer
var voice: AudioStreamPlayer3D
var boots: AudioStreamPlayer
var buzz: AudioStreamPlayer3D
var pool: Array[AudioStreamPlayer3D] = []
var pool_index: int = 0
var spatial_buses: Dictionary = {}
var stride: float = 0
var since_contact: float = 1
var contacts: Array[Dictionary] = []
var surface: String = "concrete"
const Footsteps = preload("res://scripts/audio/footstep_bank.gd")
var step_index: int = 0
var occlusion_clock: float = 0
var controls_scroll: ScrollContainer
const STREAMS = {"door":"res://assets/audio/atmosphere/creak.wav", "movement":"res://assets/audio/atmosphere/shift.wav", "impact":"res://assets/audio/atmosphere/pipe.wav", "radio":"res://assets/audio/atmosphere/interruption.wav"}

func _ready() -> void:
	bus_names = ["Master","Music","Ambience","Effects","Dialogue"]
	settings_path = "user://nightfall-audio.cfg"
	super._ready()
	lines = JSON.parse_string(FileAccess.get_file_as_string("res://resources/nightfall_voice_lines.json"))
	handset = AudioStreamPlayer.new()
	handset.bus = &"Phone"
	handset.volume_db = -3
	add_child(handset)
	voice = spatial_player("RoomVoice",4.5,24)
	voice.volume_db = -3
	# Own-body Foley is listener-relative: never distance-attenuated or occluded.
	boots = AudioStreamPlayer.new()
	boots.name = "PlayerFoley"
	boots.bus = &"PlayerFoley"
	add_child(boots)
	boots.stream = Footsteps.sample("concrete",0)
	boots.volume_db = -9
	boots.max_polyphony = 2
	flow.player.locomotion_sampled.connect(on_locomotion)
	for index in range(4): pool.append(spatial_player("NightfallFX",3.0,22))
	buzz = spatial_player("NightfallBed",1.0,6)
	buzz.position = Vector3(6.5,1.5,-22)
	buzz.stream = preload("res://assets/audio/atmosphere/generator.wav").duplicate()
	buzz.stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	buzz.stream.loop_end = int(buzz.stream.get_length()*buzz.stream.mix_rate)
	buzz.volume_db = -25
	if not flow.checkpoint.data.event: enqueue(["call_1","call_2","call_3"],Vector3.ZERO,"call","audio_call")

func spatial_player(bus_name: String, unit: float, reach: float) -> AudioStreamPlayer3D:
	var player := AudioStreamPlayer3D.new()
	player.bus = bus_name
	player.unit_size = unit
	player.max_distance = reach
	player.max_polyphony = 1
	add_child(player)
	track(player,bus_name)
	return player

func track(player: AudioStreamPlayer3D, dry_bus: String = "NightfallFX") -> void:
	player.bus = dry_bus
	spatial_buses[player] = dry_bus

func setup() -> void:
	# Reuse volume controls/persistence without touching graphics or darkness.
	controls_scroll = ScrollContainer.new()
	controls_scroll.custom_minimum_size = Vector2(0,140)
	flow.hud.panel.get_child(0).add_child(controls_scroll)
	build_controls(controls_scroll)
	controls_scroll.hide()
	flow.get_node("Ambience").bus = &"NightfallBed"
	for id in ["WarningAudio","CrankAudio","DoorAudio"]: flow.get_node(id).bus = &"NightfallFX"
	flow.get_node("DoorAudio").volume_db = -80
	flow.door.toggled.connect(func(_open: bool) -> void: pulse("door",flow.door.global_position+Vector3(.3,1.2,.2),-14))
	for player in flow.find_children("*","AudioStreamPlayer3D",true,false):
		if not spatial_buses.has(player):
			track(player,"NightfallBed" if player == flow.get_node("Facility/Reconstruction").storm else "NightfallFX")
	for body in flow.find_children("*","StaticBody3D",true,false):
		if "Floor" in body.name or "Ground" in body.name:
			body.set_meta("foot_surface","tile" if body.name in ["ReceptionFloor","CorridorFloor","ApartmentFloor","StorageFloor"] else "concrete")
	unlocked = true

func stop_details() -> void:
	owner_slice.stop_details()

func is_speaking() -> bool:
	return not speaking.is_empty() or not pending.is_empty()

func has_group(group: String) -> bool:
	if speaking.get("group","") == group: return true
	for item in pending:
		if item.group == group: return true
	return false

func enqueue(ids: Array, point: Vector3, group: String, once_key: String = "") -> bool:
	if once_key != "" and state.get(once_key,false): return false
	var added: bool = false
	for id in ids:
		if not lines.has(id): continue
		var duplicate: bool = speaking.get("id","") == id and speaking.get("group","") == group
		for queued in pending:
			if queued.id == id and queued.group == group: duplicate = true
		if duplicate or pending.size() >= 12: continue
		var item: Dictionary = lines[id].duplicate()
		item.id = id
		item.point = point
		item.group = group
		pending.append(item)
		added = true
	if added and once_key != "":
		state[once_key] = true
		owner_slice.persist()
	return added

func stop_dialogue(group: String = "") -> void:
	for index in range(pending.size()-1,-1,-1):
		if group == "" or pending[index].group == group: pending.remove_at(index)
	if group == "" or speaking.get("group","") == group:
		handset.stop()
		voice.stop()
		speaking = {}
		gap = 0
		flow.hud.clear_dialogue()

func start_line(item: Dictionary) -> void:
	speaking = item
	dialogue_time = 0
	heard.append(item.id)
	if heard.size() > 48: heard.pop_front()
	flow.hud.show_dialogue(item.speaker+": "+item.text)
	# Missing/unapproved performances stay subtitles. Never synthesize an actor.
	var stream: AudioStream = null
	if item.get("approved",false) and item.get("rights","") != "" and ResourceLoader.exists(item.file): stream = load(item.file) as AudioStream
	if stream is AudioStreamWAV:
		stream = stream.duplicate()
		stream.loop_mode = AudioStreamWAV.LOOP_DISABLED
	speaking.duration = maxf(float(item.seconds),stream.get_length() if stream else 0.0)
	if stream == null: return
	if item.group == "call":
		handset.stream = stream
		handset.play()
	else:
		voice.global_position = item.point
		track(voice,item.bus)
		voice.stream = stream
		voice.play()

func pulse(id: String, point: Vector3, gain: float = -22) -> void:
	if not STREAMS.has(id): return
	var player: AudioStreamPlayer3D = pool[pool_index]
	pool_index = (pool_index+1)%pool.size()
	player.stream = load(STREAMS[id])
	player.global_position = point
	player.volume_db = gain
	player.pitch_scale = 1.0
	track(player)
	player.play()

func occluded(player: AudioStreamPlayer3D) -> bool:
	var camera: Camera3D = flow.player.camera
	if camera.global_position.distance_to(player.global_position) < 2.5: return false
	var end: Vector3 = player.global_position - camera.global_position.direction_to(player.global_position)*.15
	var query := PhysicsRayQueryParameters3D.create(camera.global_position,end,1,[flow.player.get_rid()])
	return not flow.get_world_3d().direct_space_state.intersect_ray(query).is_empty()

func _physics_process(delta: float) -> void:
	if flow.player.locked: return
	occlusion_clock -= delta
	if occlusion_clock > 0: return
	occlusion_clock = .25
	for player in spatial_buses:
		if not is_instance_valid(player) or not player.playing: continue
		var dry: String = spatial_buses[player]
		if dry == "NightfallBed": continue
		player.bus = ("OccludedVoice" if dry in ["Phone","Tape","RoomVoice"] else "OccludedEffects") if occluded(player) else dry

func ground_surface(point: Vector3) -> String:
	var query := PhysicsRayQueryParameters3D.create(point+Vector3(0,.25,0),point-Vector3(0,.8,0),1,[flow.player.get_rid()])
	var hit: Dictionary = flow.get_world_3d().direct_space_state.intersect_ray(query)
	return str(hit.collider.get_meta("foot_surface","concrete")) if not hit.is_empty() else "concrete"

func on_locomotion(distance: float, grounded: bool, landed: bool, impact: float, delta: float) -> void:
	since_contact += delta
	if flow.player.locked: stride = 0; return
	if landed and impact < -1.5:
		play_contact(true,false)
		stride = 0
		return
	var intent: float = Input.get_vector("move_left","move_right","move_forward","move_back").length()
	if not grounded or intent < .1 or distance < .001:
		stride = 0
		return
	var running: bool = Input.is_action_pressed("run")
	stride += minf(distance,.2)
	var spacing: float = 1.35 if running else 1.15
	if stride >= spacing and since_contact >= .27:
		stride = fmod(stride,spacing)
		play_contact(false,running)

func play_contact(landing: bool, running: bool) -> void:
	step_index += 1
	surface = ground_surface(flow.player.global_position)
	boots.stream = Footsteps.sample(surface,step_index%3)
	boots.pitch_scale = [.985,1.013,1.0,.994,1.021][step_index%5]
	boots.volume_db = (-6.0 if landing else -6.5 if running else -9.0) + (-4.0 if surface == "carpet" else 0.0)
	boots.play()
	since_contact = 0
	contacts.append({"kind":"land" if landing else "step","surface":surface,"running":running,"time":Time.get_ticks_msec(),"point":flow.player.global_position})
	if contacts.size() > 192: contacts.pop_front()
	if not landing: footfall.emit(flow.player.global_position)

func tension_phase() -> String:
	var suite: Node = flow.get_node_or_null("Facility/Reconstruction")
	if suite != null and suite.final_clock >= 0: return "silence" if suite.final_clock < 2.2 else "payoff"
	var director: Node = owner_slice.director
	if is_instance_valid(director) and not director.active.is_empty():
		if director.active.effect == "steps": return "unease"
		if director.elapsed < .7: return "disturbance"
		if director.elapsed < 2.4: return "silence"
		return "payoff"
	if hush > 0: return "recovery"
	if is_speaking(): return "quiet"
	if state.get("tape",false) and not state.get("decoded",false): return "pressure"
	return "quiet"

func _process(delta: float) -> void:
	if is_instance_valid(controls_scroll): controls_scroll.visible = flow.hud.modal == "pause"
	var paused: bool = flow.hud.modal == "pause"
	handset.stream_paused = paused
	boots.stream_paused = paused
	for player in spatial_buses:
		if is_instance_valid(player): player.stream_paused = paused
	flow.get_node("Ambience").stream_paused = paused
	if paused: return
	phase = tension_phase()
	var bed: AudioStreamPlayer = flow.get_node("Ambience")
	var target: float = {"quiet":-29.0,"unease":-26.0,"pressure":-24.0,"disturbance":-33.0,"silence":-80.0,"payoff":-44.0,"recovery":-36.0}[phase]
	bed.volume_db = move_toward(bed.volume_db,target,delta*18)
	var duck_bus: int = AudioServer.get_bus_index("NightfallBed")
	AudioServer.set_bus_volume_db(duck_bus,move_toward(AudioServer.get_bus_volume_db(duck_bus),-14.0 if is_speaking() else 0.0,delta*28))
	var fx_bus: int = AudioServer.get_bus_index("NightfallFX")
	AudioServer.set_bus_volume_db(fx_bus,move_toward(AudioServer.get_bus_volume_db(fx_bus),-6.0 if is_speaking() else 0.0,delta*20))
	var foley_bus: int = AudioServer.get_bus_index("PlayerFoley")
	AudioServer.set_bus_volume_db(foley_bus,move_toward(AudioServer.get_bus_volume_db(foley_bus),-1.5 if handset.playing or voice.playing else 0.0,delta*10))
	if state.get("facility_power",false) and not buzz.playing: buzz.play()
	if state.get("facility_power",false) and not state.get("finished",false) and not state.get("audio_movement",false) and not is_speaking() and flow.player.position.distance_to(Vector3(-7,1,-21)) < 18:
		state.audio_movement = true
		owner_slice.persist()
		pulse("movement",Vector3(-7,1,-21),-16)
	if phase == "quiet" and not state.get("finished",false) and flow.player.position.z < -30 and not state.get("audio_impact",false):
		state.audio_impact = true
		owner_slice.persist()
		pulse("impact",Vector3(3,-.5,-40),-15)
	if not speaking.is_empty():
		dialogue_time += delta
		if dialogue_time >= speaking.duration and not handset.playing and not voice.playing:
			gap = 1.2 if speaking.id == "session" else .35
			speaking = {}
			flow.hud.clear_dialogue()
	else:
		gap = maxf(0,gap-delta)
		if gap <= 0 and not pending.is_empty(): start_line(pending.pop_front())

func _exit_tree() -> void:
	if is_instance_valid(handset): handset.stop()
	if is_instance_valid(boots): boots.stop()
	for player in spatial_buses:
		if is_instance_valid(player): player.stop()
	for name in ["NightfallBed","NightfallFX"]:
		var index: int = AudioServer.get_bus_index(name)
		if index >= 0: AudioServer.set_bus_volume_db(index,0)
