extends "res://scripts/systems/slice_flow.gd"
## M1 opening prototype. Existing movement, interaction and storage contracts reused.
var knock_clock: float = -1.0
var knocks: int = 0
var m2: Node3D
var wall_sound: AudioStreamPlayer3D

func _ready() -> void:
	super._ready()
	player.jump_enabled = true
	if not InputMap.has_action("jump"):
		InputMap.add_action("jump")
		var key := InputEventKey.new()
		key.physical_keycode = KEY_SPACE
		InputMap.action_add_event("jump",key)
	# Exploration depends on the beam; battery pressure is postponed in Nightfall.
	torch.drain_per_second = 0.0
	torch.beam_energy = 2.8
	torch.spot_range = 12.0
	torch.spot_angle = 26.0
	torch.spot_angle_attenuation = 1.4
	torch.spot_attenuation = 1.15
	torch.sway_amount = .006
	torch.shadow_enabled = true
	torch.charge_changed.connect(func(_value: float) -> void:
		hud.status.text = "TORCH / F to toggle" if torch.acquired else "Find the torch in the desk lamp's pool of light")
	$BoardText.text = "ECHO / SECURITY\nArchive feed: channel 03\nLocal copy precedes transmission"
	$DeskSign.text = "SECURITY / EMERGENCY BROADCAST"
	$TraySign.text = "VISITOR TRANSCRIPT"
	$EntrySign.text = "03:50 / NO SIGNAL"
	$Drawing.caption = "Read the recovered call transcript"
	$BoardTarget.caption = "Inspect the security transmission log"
	wall_sound = AudioStreamPlayer3D.new()
	wall_sound.stream = preload("res://assets/audio/atmosphere/knock.wav")
	wall_sound.position = Vector3(-4, 1.5, -4)
	wall_sound.volume_db = -12
	add_child(wall_sound)
	hud.notify("03:50 / INCOMING CALL — YOUR SISTER\nMissing for seven years. ‘I'm still here. You have ten minutes before they play the recording again. Don't believe anything you hear in your own voice.’", 22)
	m2 = preload("res://scripts/story/nightfall_slice.gd").new()
	m2.name = "NightfallSlice"
	add_child(m2)
	var facility = preload("res://scripts/story/nightfall_facility.gd").new()
	facility.name = "Facility"
	add_child(facility)
	m2.session04 = preload("res://scripts/story/nightfall_session04.gd").new()
	m2.session04.name = "Session04"
	m2.add_child(m2.session04)
	update_objective()

func update_objective() -> void:
	if is_instance_valid(m2) and checkpoint.data.event:
		m2.update_objective()
		return
	if not is_instance_valid(hud):
		return
	if not checkpoint.data.torch:
		hud.objective.text = "Take the security torch from the counter"
	elif not checkpoint.data.drawing:
		hud.objective.text = "Read the call transcript in the security tray"
	elif not checkpoint.data.clue:
		hud.objective.text = "Compare the call with the security transmission log"
	else:
		hud.objective.text = "Open the corridor door; follow the handrail toward the archive"

func interact(target: Node) -> void:
	if is_instance_valid(m2) and m2.use(target):
		return
	if target == door and not checkpoint.data.event:
		hud.notify("The security latch needs the torch, recovered call and transmission log checked first.")
		return
	super.interact(target)

func check_progress() -> void:
	if checkpoint.data.torch and checkpoint.data.drawing and checkpoint.data.clue and not checkpoint.data.event:
		checkpoint.data.event = true
		event_count += 1
		hud.notify("SECURITY FEED / TOMORROW, 03:50\nYour signature is already recorded. Three knocks answer inside the wall.", 8)
		knock_clock = 0.5
		var tween := create_tween()
		tween.tween_property($ReceptionLight, "light_energy", 0.025, 1.2)
		tween.tween_property($ReceptionLight, "light_energy", 0.10, 2.0)
		save()
	update_objective()

func _process(delta: float) -> void:
	if knock_clock < 0 or player.locked or not is_instance_valid(wall_sound):
		return
	knock_clock -= delta
	if knock_clock <= 0:
		wall_sound.play()
		knocks += 1
		knock_clock = 0.85 if knocks < 3 else -1.0

func exit_entered(_body: Node3D) -> void:
	pass # The former endpoint now contains the recording investigation.

func restart() -> void:
	checkpoint.reset()
	get_tree().reload_current_scene()
