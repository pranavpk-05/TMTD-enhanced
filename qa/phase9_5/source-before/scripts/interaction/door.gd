extends AnimatableBody3D

signal toggled(open: bool)
@export var open_angle: float = -100.0
var opened: bool = false
var moving: bool = false
var tween: Tween

func get_prompt() -> String:
	return "Close corridor door" if opened else "Open corridor door"

func set_open(value: bool, animate: bool = true) -> void:
	if moving:
		return
	opened = value
	if tween != null:
		tween.kill()
	if not animate:
		rotation.y = deg_to_rad(open_angle) if value else 0.0
		return
	moving = true
	tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(self, "rotation:y", deg_to_rad(open_angle) if value else 0.0, 0.65).set_trans(Tween.TRANS_SINE)
	tween.finished.connect(func() -> void: moving = false)
	toggled.emit(value)
