extends Node

# Three independent periodic stems; reads AI state without writing to it.
const STREAMS = [preload("res://assets/audio/score95/theme.wav"),preload("res://assets/audio/score95/tension.wav"),preload("res://assets/audio/score95/pulse.wav")]
const LEVELS = {
 "dormant": [-9.0,-28.0,-48.0], "listening": [-14.0,-30.0,-48.0],
 "investigating": [-11.0,-20.0,-28.0], "searching": [-10.0,-16.0,-22.0],
 "pursuing": [-9.0,-12.0,-13.0], "lost": [-12.0,-22.0,-28.0],
 "cooldown": [-10.0,-28.0,-42.0]}
var region := "exploration"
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
	var levels: Array = LEVELS.get(current_state,LEVELS.dormant).duplicate()
	var room: String = get_parent().get_node("Ambience").room_at(flow.player.global_position)
	region = "climax" if finale.get("mapped",false) else "generator" if room == "generator" else "annex" if room == "annex" else "exploration"
	if region == "generator":
		levels[1] = maxf(levels[1],-19)
		levels[2] = maxf(levels[2],-27 if flow.get_node("Court").state.get("power",false) else -34)
	elif region == "annex":
		levels[0] -= 3
		levels[1] = maxf(levels[1],-24)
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
		if buildup and not hush and i == 1: target = minf(target+5,-12)
		if flow.get_node("ThreatDirector").is_safe(flow.player.position) and not isolated:
			target = minf(target,-14 if i == 0 else -22)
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
