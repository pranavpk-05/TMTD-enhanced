extends Node

const Catalog = preload("res://scripts/atmosphere/scare_catalog.gd")
var events: Array[Dictionary] = Catalog.events()
var history: Dictionary = {}
var debug_history: Array[Dictionary] = []
var active: Dictionary = {}
var cooldown := 18.0
var elapsed := 0.0
var resume_grace := 0.0
var ready_to_run := false
@onready var flow = get_parent().get_parent()
@onready var ambience = get_parent().get_node("Ambience")
@onready var effects = get_parent().get_node("Effects")

func _ready() -> void:
	boot.call_deferred()

func boot() -> void:
	history = flow.checkpoint.data.get("scares", {}).duplicate()
	ready_to_run = true

func discovered(source: String) -> bool:
	if source == "drawing":
		return flow.checkpoint.data.drawing
	if source == "power":
		return flow.get_node("Court").state.get("power", false)
	# Replay was previously intentionally unsaved; record discovery at interaction.
	if source == "replay":
		return history.get("heard_intercom", false)
	return flow.get_node("Memories").state.get(source, false)

func after_interaction(target: Node) -> void:
	if target.get("evidence_id") == "replay":
		history.heard_intercom = true
		persist()

func persist() -> void:
	flow.checkpoint.data.scares = history.duplicate()
	flow.save()

func permitted() -> bool:
	var threat = flow.get_node("ThreatDirector")
	return not flow.player.locked and not threat.failed and not threat.is_safe(flow.player.global_position) and threat.actor.state in ["dormant", "cooldown"] and threat.actor.grace <= 0 and threat.active_encounter.is_empty() and not flow.get_node("WarningAudio").playing and flow.hud.notice_time <= 0

func eligible(event: Dictionary) -> bool:
	if history.get(event.id, false) or not discovered(event.source):
		return false
	if flow.player.global_position.distance_to(event.zone) > event.radius:
		return false
	# The pass-under light dips behind the player; avoid changing it while watched.
	if event.effect == "light":
		var offset: Vector3 = event.point - flow.player.camera.global_position
		return (-flow.player.camera.global_basis.z).dot(offset.normalized()) < .25
	return true

func start_event(event: Dictionary) -> bool:
	if not active.is_empty() or cooldown > 0 or not permitted() or not eligible(event):
		return false
	active = event.duplicate()
	# Persist one of two staging positions per visit; retry cannot reroll a consumed beat.
	var variant_key: String = "variant_" + str(event.id)
	if not history.has(variant_key): history[variant_key] = randf() > .5
	if history[variant_key] and event.effect == "sound":
		active.point = event.point + Vector3(0,0,.7)
	elapsed = 0
	history[event.id] = true # Cancelled/consumed beats never replay after retry.
	persist()
	ambience.stop_details()
	effects.begin(active)
	log_event(event.id, "started")
	return true

func cancel(reason: String) -> void:
	if active.is_empty():
		return
	log_event(active.id, reason)
	effects.cleanup()
	active = {}
	cooldown = 38
	ambience.hush = 7

func log_event(id: String, reason: String) -> void:
	debug_history.append({"event":id, "result":reason})
	if debug_history.size() > 64:
		debug_history.pop_front()
	print("ATMOSPHERE_EVENT ", id, " ", reason)

func _process(delta: float) -> void:
	if not ready_to_run or not flow.get_node("Atmosphere/Mix").unlocked:
		return
	if not flow.player.locked:
		cooldown = maxf(0, cooldown - delta)
	if not permitted():
		cancel("cancelled: safety/inspection/threat/notice")
		resume_grace = 4
		return
	resume_grace = maxf(0, resume_grace - delta)
	if not active.is_empty():
		elapsed += delta
		effects.advance(elapsed)
		if flow.player.global_position.distance_to(active.zone) > active.radius + 4:
			cancel("cancelled: left zone")
		elif elapsed >= 4:
			cancel("completed")
		return
	if cooldown > 0 or resume_grace > 0:
		return
	var selected: Dictionary = {}
	for event in events:
		if eligible(event) and (selected.is_empty() or event.priority > selected.priority):
			selected = event
	if not selected.is_empty():
		start_event(selected)

func _exit_tree() -> void:
	if is_instance_valid(effects):
		effects.cleanup()
