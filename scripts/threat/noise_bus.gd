extends Node

signal published(event: Dictionary)
var clock: float = 0.0
var sequence: int = 0
var events: Array[Dictionary] = []
var player: SlicePlayer

func emit_noise(point: Vector3, kind: String, intensity: float, radius: float, duration: float, investigate: bool = true) -> Dictionary:
	sequence += 1
	var event := {"position": point, "kind": kind, "intensity": clampf(intensity,0,2), "radius": clampf(radius,0,40), "duration": maxf(duration,.1), "born": clock, "investigate": investigate, "id": sequence}
	events.append(event)
	if events.size() > 32:
		events.pop_front()
	published.emit(event.duplicate())
	return event

func strength(event: Dictionary) -> float:
	return event.intensity * maxf(0,1.0 - (clock - event.born)/event.duration)

func _physics_process(delta: float) -> void:
	if is_instance_valid(player) and player.locked:
		return
	clock += delta
	events = events.filter(func(event: Dictionary) -> bool: return clock - event.born < event.duration)
