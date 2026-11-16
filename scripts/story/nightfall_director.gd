extends "res://scripts/atmosphere/scare_director.gd"
# Retains the existing selection, history, priority, cancellation and cooldown engine.
func boot() -> void:
	events = [
		{"id":"echo_steps", "source":"entered", "zone":Vector3(0,0,-10), "radius":6.0, "point":Vector3(0,0,-7), "effect":"steps", "priority":1},
		{"id":"echo_door", "source":"tape", "zone":Vector3(0,0,-33), "radius":12.0, "point":Vector3(-1.25,-2,-34), "effect":"door", "priority":2},
		{"id":"echo_broadcast", "source":"decoded", "zone":Vector3(5,0,-20), "radius":6.0, "point":Vector3(2.6,0,-20), "effect":"broadcast", "priority":3}]
	super.boot()
	cooldown = 0
func discovered(source: String) -> bool:
	return ambience.state.get(source, false)
func permitted() -> bool:
	return not flow.player.locked and not ambience.state.get("finished", false) and flow.checkpoint.data.event and not ambience.is_speaking()
func _process(delta: float) -> void:
	if not ready_to_run:
		return
	if flow.player.locked:
		return # Pause staged action while evidence/menu is open; no surprise on close.
	cooldown = maxf(0, cooldown - delta)
	if not active.is_empty():
		elapsed += delta
		effects.advance(elapsed)
		if elapsed >= 9 and not ambience.has_group("broadcast"):
			cancel("completed")
			cooldown = 8
		return
	for event in events:
		if start_event(event):
			break
