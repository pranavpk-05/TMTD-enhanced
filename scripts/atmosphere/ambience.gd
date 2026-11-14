extends Node3D

const BEDS = {
	"reception": preload("res://assets/audio/atmosphere/reception.wav"),
	"corridor": preload("res://assets/audio/atmosphere/corridor.wav"),
	"apartment": preload("res://assets/audio/atmosphere/apartment.wav"),
	"maintenance": preload("res://assets/audio/atmosphere/maintenance.wav"),
	"generator": preload("res://assets/audio/atmosphere/generator.wav"),
	"annex": preload("res://assets/audio/atmosphere/annex.wav")}
const DETAILS = [preload("res://assets/audio/atmosphere/soft_step.wav"), preload("res://assets/audio/atmosphere/interruption.wav"), preload("res://assets/audio/atmosphere/pipe.wav"), preload("res://assets/audio/atmosphere/creak.wav"), preload("res://assets/audio/atmosphere/shift.wav")]
var beds: Dictionary = {}
var detail: AudioStreamPlayer3D
var wind: AudioStreamPlayer3D
var started := false
var room := "reception"
var detail_clock := 24.0
var sequence := 0
var hush := 0.0
@onready var flow = get_parent().get_parent()

func _ready() -> void:
	for id in BEDS:
		var audio := AudioStreamPlayer.new()
		audio.stream = BEDS[id]
		audio.bus = "Ambience"
		audio.volume_db = -60
		add_child(audio)
		audio.finished.connect(audio.play)
		beds[id] = audio
	detail = AudioStreamPlayer3D.new()
	detail.bus = "Ambience"
	detail.max_distance = 16
	detail.unit_size = 3
	detail.volume_db = -19
	add_child(detail)
	wind = AudioStreamPlayer3D.new()
	wind.stream = preload("res://assets/audio/atmosphere/wind.wav")
	wind.bus = "Ambience"
	wind.position = Vector3(-12.7, 1.4, -20)
	wind.max_distance = 9
	wind.volume_db = -23
	add_child(wind)
	wind.finished.connect(wind.play)

func start() -> void:
	if started:
		return
	started = true
	for audio in beds.values():
		audio.play()
	wind.play()

func room_at(p: Vector3) -> String:
	if p.z > -7.7:
		return "reception"
	if p.x < -8.9:
		return "annex"
	if p.z < -35:
		return "generator"
	if p.z < -24.5 or p.x > 2.2 and p.z < -17:
		return "maintenance"
	if p.x < -2.2:
		return "apartment"
	return "corridor"

func _process(delta: float) -> void:
	if not started or not is_instance_valid(flow.player):
		return
	var paused: bool = flow.player.locked
	room = room_at(flow.player.global_position)
	var threat: String = flow.get_node("ThreatDirector/Round").state
	var power: bool = flow.get_node("Court").state.get("power", false) and not flow.checkpoint.data.get("finale",{}).get("isolated",false)
	if not paused:
		hush = maxf(0, hush - delta)
	for id in beds:
		beds[id].stream_paused = paused
		var target := -25.0 if id == room else -60.0
		if id == "generator" and not power:
			target = -60
		if id == "maintenance" and power and room == "generator":
			target = -32
		if flow.get_node("Memories").state.get("stage_c", false):
			target -= 3
		if threat in ["investigating", "searching", "pursuing"]:
			target -= 5 # Preserve real proximity and attack cues.
		if hush > 0:
			target -= 14
		beds[id].volume_db = move_toward(beds[id].volume_db, target, delta * 12)
	wind.stream_paused = paused
	detail.stream_paused = paused
	if paused:
		return
	detail_clock -= delta
	if detail_clock <= 0 and threat in ["dormant", "cooldown"] and hush <= 0 and get_parent().get_node("Scares").active.is_empty():
		var points := [Vector3(1.3,2,-12), Vector3(7,1.4,-20), Vector3(-6,1.7,-23)]
		detail.global_position = points[sequence % points.size()]
		if detail.global_position.distance_to(flow.player.global_position) < 14 and not detail.playing:
			detail.stream = DETAILS[sequence % DETAILS.size()]
			detail.pitch_scale = [.96,1.02,1.0][sequence % 3]
			detail.play()
		sequence += 1
		detail_clock = 28 + (sequence % 4) * 7

func stop_details() -> void:
	detail.stop()
	detail_clock = 28

func _exit_tree() -> void:
	for audio in beds.values():
		audio.stop()
	wind.stop()
	detail.stop()
