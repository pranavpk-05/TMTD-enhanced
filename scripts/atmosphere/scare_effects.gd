extends Node3D

const SOUNDS = {
	"shutter": preload("res://assets/audio/atmosphere/camera_shutter.wav"),
	"soft_step": preload("res://assets/audio/atmosphere/soft_step.wav"),
	"creak": preload("res://assets/audio/atmosphere/creak.wav"),
	"shift": preload("res://assets/audio/atmosphere/shift.wav"),
	"knock": preload("res://assets/audio/atmosphere/knock.wav"),
	"pipe": preload("res://assets/audio/atmosphere/pipe.wav"),
	"interruption": preload("res://assets/audio/atmosphere/interruption.wav")}
var audio: AudioStreamPlayer3D
var visual: MeshInstance3D
var light: Light3D
var energy := 0.0
var base_position := Vector3.ZERO
var effect := ""
var panel: Node3D
var panel_rotation := Vector3.ZERO
var last_step := -1
var response_pending := false
var looked_away := false
var figure: Node3D
var reveal := false
var reveal_started := false
var reveal_point := Vector3.ZERO
@onready var flow = get_parent().get_parent()

func _ready() -> void:
	audio = AudioStreamPlayer3D.new()
	audio.bus = "Effects"
	audio.volume_db = -15
	audio.unit_size = 3
	audio.max_distance = 23
	add_child(audio)
	visual = MeshInstance3D.new()
	visual.mesh = BoxMesh.new()
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(.045,.055,.05)
	visual.material_override = material
	visual.hide()
	add_child(visual)

func build_figure() -> void:
	figure = Node3D.new()
	add_child(figure)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(.055,.065,.06)
	for part in [[Vector3(0,1.0,0),.26,1.25],[Vector3(0,1.73,0),.14,.32]]:
		var mesh := MeshInstance3D.new()
		var shape := CapsuleMesh.new()
		shape.radius = part[1]
		shape.height = part[2]
		shape.radial_segments = 8
		shape.rings = 3
		mesh.mesh = shape
		mesh.position = part[0]
		mesh.material_override = mat
		figure.add_child(mesh)
	figure.hide()

func begin(event: Dictionary) -> void:
	cleanup()
	if not is_instance_valid(figure): build_figure()
	reveal = event.get("id","") in ["staff_return","intercom_break","six_negative","six_intercom"]
	reveal_point = Vector3(.65,0,-16.5) if event.get("id","") == "intercom_break" else Vector3(.5,0,-7.5)
	if event.get("id", "").begins_with("six_"):
		reveal_point = event.point
	effect = event.effect
	audio.global_position = event.point
	audio.stream = SOUNDS[event.sound]
	if event.effect != "steps" and not reveal:
		audio.play()
	last_step = -1
	response_pending = event.id in ["occupied_wall","west_echo"] if event.has("id") else false
	looked_away = false
	base_position = event.point
	if flow.get_node("Atmosphere/Mix").reduced_effects:
		return
	if effect == "light":
		light = flow.get_node("CorridorLight")
		energy = light.light_energy
	elif effect == "panel":
		panel = flow.get_node("Court/Layout/sealed/Mesh")
		panel_rotation = panel.rotation
	elif effect == "shadow":
		visual.global_position = base_position
		visual.scale = Vector3(.48,.012,1.8)
		visual.show()

func advance(elapsed: float) -> void:
	if reveal and not reveal_started and elapsed >= .75:
		reveal_started = true
		audio.global_position = reveal_point + Vector3(0,1.4,0)
		audio.play()
		if not flow.get_node("Atmosphere/Mix").reduced_effects:
			figure.global_position = reveal_point
			figure.show()
	if is_instance_valid(figure) and figure.visible:
		var direction: Vector3 = figure.global_position + Vector3(0,1.5,0) - flow.player.camera.global_position
		if elapsed > 1.65 or (elapsed > 1.0 and (-flow.player.camera.global_basis.z).dot(direction.normalized()) > .96):
			figure.hide()
	if flow.get_node("Atmosphere/Mix").reduced_effects:
		visual.hide()
		if is_instance_valid(figure): figure.hide()
		if is_instance_valid(light): light.light_energy = energy
		light = null
		if is_instance_valid(panel): panel.rotation = panel_rotation
		panel = null
	# A softer response from a second real room, using the same emitter, never stacked.
	if response_pending and elapsed >= 2.1 and not audio.playing:
		response_pending = false
		audio.global_position = base_position + Vector3(0,0,2.5)
		audio.volume_db = -22
		audio.stream = SOUNDS.pipe
		audio.play()
	if effect == "steps":
		# Thin domestic scuffs, never the Round's heavy cadence or attack motif.
		if Vector2(flow.player.velocity.x, flow.player.velocity.z).length() < .3:
			audio.stop()
		else:
			var step := int(elapsed / .95)
			if step != last_step and not audio.playing:
				last_step = step
				audio.play()
	# One slow dip, no rapid strobe. Evidence and route lights stay untouched.
	if is_instance_valid(light):
		light.light_energy = energy * (1 - .65 * sin(clampf(elapsed / 3,0,1) * PI))
	if visual.visible:
		if effect == "shadow":
			visual.global_position.x = base_position.x - elapsed * .65
			var offset: Vector3 = visual.global_position - flow.player.camera.global_position
			if elapsed > .6 and (-flow.player.camera.global_basis.z).dot(offset.normalized()) < .1:
				looked_away = true
			visual.visible = elapsed < 1.5 and not looked_away
		else:
			visual.rotation.y = sin(elapsed * PI / 4) * .16
	if is_instance_valid(panel):
		panel.rotation.y = panel_rotation.y + sin(clampf(elapsed / 4,0,1) * PI) * .045

func cleanup() -> void:
	reveal = false
	reveal_started = false
	if is_instance_valid(figure): figure.hide()
	if is_instance_valid(audio):
		audio.stop()
	if is_instance_valid(visual):
		visual.hide()
		visual.rotation = Vector3.ZERO
	if is_instance_valid(light):
		light.light_energy = energy
	light = null
	if is_instance_valid(panel):
		panel.rotation = panel_rotation
	panel = null
	effect = ""
	response_pending = false
	if is_instance_valid(audio): audio.volume_db = -15
