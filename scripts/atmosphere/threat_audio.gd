extends Node3D

# Presentation follows the real actor; no perception/state/movement ownership.
var cloth: AudioStreamPlayer3D
var clock := 0.0
@onready var flow = get_parent().get_parent()
@onready var actor = flow.get_node("ThreatDirector/Round")

func _ready() -> void:
	cloth = AudioStreamPlayer3D.new()
	cloth.stream = preload("res://assets/audio/atmosphere/creak.wav")
	cloth.bus = "Threat"
	cloth.max_distance = 16
	cloth.volume_db = -18
	add_child(cloth)

func _process(delta: float) -> void:
	var paused: bool = flow.player.locked
	for audio in [actor.get_node("Cue"), actor.get_node("Footsteps"), flow.get_node("ThreatDirector/GeneratorRelayAudio")]:
		audio.stream_paused = paused
	# A cancelled reach must not leave the warning sound playing.
	var cue = actor.get_node("Cue")
	if actor.windup <= 0 and cue.stream == flow.get_node("ThreatDirector").CUES.attack_warning:
		cue.stop()
	cloth.stream_paused = paused
	global_position = actor.global_position + Vector3(0,1.2,0)
	if paused:
		return
	clock -= delta
	if actor.state == "searching" and clock <= 0 and not cloth.playing:
		cloth.play()
		clock = 9
	elif actor.state != "searching":
		cloth.stop()
	# Real pursuit footsteps get a mild lift; original cadence stays with the AI.
	actor.get_node("Footsteps").volume_db = -4 if actor.state == "pursuing" else -8

func _exit_tree() -> void:
	cloth.stop()
