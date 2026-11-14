extends Node

# Three independent periodic stems; reads AI state without writing to it.
const STREAMS = [preload("res://assets/audio/score/drone.wav"),preload("res://assets/audio/score/metal.wav"),preload("res://assets/audio/score/pressure.wav")]
const LEVELS = {
	"dormant": [-36.0,-55.0,-80.0], "listening": [-31.0,-43.0,-80.0],
	"investigating": [-28.0,-36.0,-43.0], "searching": [-26.0,-32.0,-32.0],
	"pursuing": [-22.0,-27.0,-21.0], "lost": [-29.0,-38.0,-40.0],
	"cooldown": [-34.0,-48.0,-65.0]}
var layers: Array[AudioStreamPlayer] = []
var started := false
var stopped := false
var current_state := "dormant"
@onready var flow = get_parent().get_parent()

func _ready() -> void:
	for source in STREAMS:
		var layer := AudioStreamPlayer.new()
		var stream: AudioStreamWAV = source.duplicate()
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
		stream.loop_begin = 0
		stream.loop_end = int(round(stream.get_length()*stream.mix_rate))
		layer.stream = stream
		layer.bus = "Music"
		layer.volume_db = -80
		add_child(layer)
		layers.append(layer)

func _process(delta: float) -> void:
	var mix = get_parent().get_node("Mix")
	if not mix.unlocked or not is_instance_valid(flow.player):
		return
	var finale: Dictionary = flow.get_node("Finale").state
	var isolated: bool = finale.get("isolated",false)
	if not started and not isolated:
		for layer in layers: layer.play()
		started = true
	var paused: bool = flow.player.locked and not isolated
	current_state = flow.get_node("ThreatDirector/Round").state
	var levels: Array = LEVELS.get(current_state,LEVELS.dormant)
	var scares = get_parent().get_node("Scares")
	var hush: bool = not scares.active.is_empty() or get_parent().get_node("Ambience").hush > 0
	# Anticipatory silence only where an authored event is eligible, never a new trigger.
	if not hush and scares.ready_to_run and scares.resume_grace <= 0 and scares.cooldown < 1.5 and scares.permitted():
		for event in scares.events:
			if scares.eligible(event):
				hush = true
				break
	var buildup: bool = finale.get("mapped",false) and not isolated
	for i in layers.size():
		var layer := layers[i]
		layer.stream_paused = paused
		if paused:
			continue
		var target: float = -80.0 if isolated or hush else levels[i]
		if buildup and not hush and i == 1: target = minf(target+4,-27)
		if flow.get_node("ThreatDirector").is_safe(flow.player.position) and not isolated:
			target = minf(target,-35)
		layer.volume_db = move_toward(layer.volume_db,target,delta*(28 if isolated or hush else 9 if target > layer.volume_db else 5))
		if isolated and layer.volume_db <= -79:
			layer.stop()
	stopped = isolated and not layers[0].playing and not layers[1].playing and not layers[2].playing
	# Credits must never overlap a trailing gameplay stem.
	if finale.get("ended",false):
		for layer in layers: layer.stop()
		stopped = true

func _exit_tree() -> void:
	for layer in layers: layer.stop()
