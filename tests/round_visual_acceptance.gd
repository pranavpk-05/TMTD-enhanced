extends "res://tests/threat_runtime.gd"

var connected_actor := 0
var recorded: Dictionary = {}

func frames(count: int) -> void:
	for index in count:
		await physics_frame
		await process_frame
		if is_instance_valid(actor) and actor.get_instance_id() != connected_actor:
			connected_actor = actor.get_instance_id()
			actor.state_changed.connect(record_state)

func record_state(value: String) -> void:
	if recorded.get(value,false):
		return
	var subject := actor
	await create_timer(.12).timeout
	if not is_instance_valid(subject) or not is_instance_valid(player) or subject != actor:
		return
	if value != "attack_warning" and subject.state != value:
		return
	if value == "attack_warning" and subject.windup <= 0:
		return
	if not subject.visible:
		return
	recorded[value] = true
	# Observe the actual player view; do not steer movement or change detection.
	await capture("actual-state-"+value)
	print("ROUND_VISUAL_CAPTURE state=",value," position=",subject.global_position)
