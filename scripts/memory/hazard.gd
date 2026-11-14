extends Area3D

@export var hazard_id: String
var memory: Node
var trigger_count: int = 0

func _ready() -> void:
	body_entered.connect(entered)
	body_exited.connect(exited)

func entered(body: Node3D) -> void:
	if body is SlicePlayer and memory != null:
		memory.trigger_hazard(self, body)

func exited(body: Node3D) -> void:
	if body is SlicePlayer:
		body.walk_speed = 2.7
		body.run_speed = 4.3

func _exit_tree() -> void:
	if memory != null and is_instance_valid(memory.flow.player):
		memory.flow.player.walk_speed = 2.7
		memory.flow.player.run_speed = 4.3
