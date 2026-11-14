extends SpotLight3D

signal charge_changed(value: float)
signal cranked
var acquired: bool = false
var charge: float = 70.0
var switched_on: bool = true
@export var player: SlicePlayer
var crank_clock: float = 0.0
@export_range(0.0, 5.0) var drain_per_second: float = 1.2
@export_range(0.0, 0.02) var sway_amount: float = 0.0
@export var beam_energy: float = 3.2
var sway_clock: float = 0.0

func _process(delta: float) -> void:
	if player.locked: return
	sway_clock += delta
	var walking: float = clampf(Vector2(player.velocity.x,player.velocity.z).length()/2.7,0,1)
	rotation.x = sin(sway_clock*3.1)*sway_amount*(.2+walking*.8)
	rotation.y = sin(sway_clock*2.3)*sway_amount*(.2+walking*.8)

func _physics_process(delta: float) -> void:
	if acquired and not player.locked:
		if Input.is_action_just_pressed("torch"):
			switched_on = not switched_on
		if Input.is_action_pressed("wind"):
			charge = minf(100.0, charge + 22.0 * delta)
			crank_clock -= delta
			if crank_clock <= 0:
				cranked.emit()
				crank_clock = 0.32
		elif switched_on:
			charge = maxf(0.0, charge - drain_per_second * delta)
	visible = acquired and switched_on and (charge > 0 or drain_per_second == 0)
	light_energy = beam_energy * (1.0 if drain_per_second == 0 else clampf(charge / 18.0, 0.15, 1.0))
	charge_changed.emit(charge)
