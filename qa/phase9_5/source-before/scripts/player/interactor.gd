extends RayCast3D

signal target_changed(text: String)
signal activated(target: Node)
@export var player: SlicePlayer
var last_prompt: String = ""

func _ready() -> void:
	add_exception(player)

func _physics_process(_delta: float) -> void:
	var prompt := ""
	if not player.locked:
		var target := current_target()
		if target != null:
			prompt = "[E] " + target.get_prompt()
	if prompt != last_prompt:
		last_prompt = prompt
		target_changed.emit(prompt)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and not player.locked:
		var target := current_target()
		if target != null:
			activated.emit(target)

func current_target() -> Node:
	force_raycast_update()
	if not is_colliding():
		return null
	var target := get_collider() as Node
	if target != null and target.has_method("get_prompt"):
		return target
	return null
