extends SpotLight3D

signal charge_changed(value: float)
signal cranked
var acquired: bool = false
var charge: float = 70.0
var switched_on: bool = true
@export var player: SlicePlayer
var crank_clock: float = 0.0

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
			charge = maxf(0.0, charge - 1.2 * delta)
	visible = acquired and switched_on and charge > 0
	light_energy = 3.2 * clampf(charge / 18.0, 0.15, 1.0)
	charge_changed.emit(charge)
