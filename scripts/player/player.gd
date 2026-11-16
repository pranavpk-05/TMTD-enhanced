extends CharacterBody3D
class_name SlicePlayer
signal locomotion_sampled(distance: float, grounded: bool, landed: bool, impact: float, delta: float)
@export var jump_enabled: bool = false

@export var walk_speed: float = 2.7
@export var run_speed: float = 4.3
@export var sensitivity: float = 0.0022
@export var acceleration: float = 14.0
var locked: bool = false
var yaw_target: float = 0.0
var pitch_target: float = 0.0
@onready var camera: Camera3D = $Head/Camera3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	yaw_target = rotation.y

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and not locked:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event is InputEventMouseMotion and not locked and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw_target -= event.relative.x * sensitivity
		pitch_target = clampf(pitch_target - event.relative.y * sensitivity, -1.35, 1.35)

func _physics_process(delta: float) -> void:
	rotation.y = lerp_angle(rotation.y, yaw_target, 1.0 - exp(-22.0 * delta))
	camera.rotation.x = lerpf(camera.rotation.x, pitch_target, 1.0 - exp(-22.0 * delta))
	var axis := Input.get_vector("move_left", "move_right", "move_forward", "move_back") if not locked else Vector2.ZERO
	var direction := global_basis * Vector3(axis.x, 0, axis.y)
	var speed := run_speed if Input.is_action_pressed("run") else walk_speed
	velocity.x = move_toward(velocity.x, direction.x * speed, acceleration * delta)
	velocity.z = move_toward(velocity.z, direction.z * speed, acceleration * delta)
	var was_grounded: bool = is_on_floor()
	if jump_enabled and not locked and was_grounded and Input.is_action_just_pressed("jump"):
		velocity.y = 3.8
	elif not was_grounded:
		velocity.y -= 18.0 * delta
	else:
		velocity.y = -0.1
	var impact: float = velocity.y
	move_and_slide()
	var travel: Vector3 = get_position_delta()
	locomotion_sampled.emit(Vector2(travel.x,travel.z).length(),is_on_floor(),not was_grounded and is_on_floor(),impact,delta)

func set_locked(value: bool) -> void:
	locked = value
	if value:
		velocity.x = 0
		velocity.z = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if value else Input.MOUSE_MODE_CAPTURED

func aim_at(point: Vector3) -> void:
	camera.look_at(point)
	var direction := point - camera.global_position
	yaw_target = atan2(-direction.x, -direction.z)
	rotation.y = yaw_target
	pitch_target = asin(clampf(direction.normalized().y, -1.0, 1.0))
	camera.rotation = Vector3(pitch_target, 0, 0)
