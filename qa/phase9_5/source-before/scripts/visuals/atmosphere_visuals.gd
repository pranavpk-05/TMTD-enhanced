extends Node3D

var flow: Node3D
var dust: Array[CPUParticles3D] = []
var cable: Node3D
var handle: Node3D
var clock := 0.0
var handle_time := 1.0
var reduced := false

func setup(owner_flow: Node3D, library: RefCounted) -> void:
	flow = owner_flow
	for point in [Vector3(0,2.35,-3),Vector3(-11,1.8,-20),Vector3(0,.2,-37)]:
		var motes := CPUParticles3D.new()
		motes.position = point
		motes.amount = 18
		motes.lifetime = 12
		motes.preprocess = 4
		motes.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		motes.emission_box_extents = Vector3(.65,.6,.5)
		motes.direction = Vector3(1,-.2,.3)
		motes.spread = 60
		motes.initial_velocity_min = .015
		motes.initial_velocity_max = .045
		motes.gravity = Vector3(0,-.002,0)
		motes.scale_amount_min = .6
		motes.scale_amount_max = 1
		motes.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var quad := QuadMesh.new()
		quad.size = Vector2(.009,.009)
		var material := StandardMaterial3D.new()
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		material.albedo_color = Color(.5,.48,.36,.24)
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		quad.material = material
		motes.mesh = quad
		add_child(motes)
		dust.append(motes)
	cable = Node3D.new()
	cable.position = Vector3(7.6,2.85,-19)
	add_child(cable)
	for index in 4:
		var mesh := MeshInstance3D.new()
		var segment := CylinderMesh.new()
		segment.top_radius = .014
		segment.bottom_radius = .014
		segment.height = .19
		segment.radial_segments = 6
		segment.rings = 1
		mesh.mesh = segment
		mesh.material_override = library.solid(Color(.055,.065,.06))
		mesh.position = Vector3(sin(index*.7)*.015,-.1-index*.18,0)
		cable.add_child(mesh)
	handle = Node3D.new()
	flow.door.add_child(handle)
	handle.position = Vector3(1.94,1.05,.09)
	var lever := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(.18,.035,.05)
	lever.mesh = box
	lever.position.x = -.07
	lever.material_override = library.solid(Color(.4,.35,.21),true)
	handle.add_child(lever)
	flow.door.toggled.connect(func(_opened: bool) -> void: handle_time = 0)

func _process(delta: float) -> void:
	if flow == null:
		return
	reduced = flow.get_node("Atmosphere/Mix").reduced_effects
	var paused: bool = flow.player.locked
	if not paused:
		clock += delta
		handle_time = minf(1,handle_time+delta/.65)
		cable.rotation.z = sin(clock*.65)*.007 if not reduced else 0
		handle.rotation.z = -sin(handle_time*PI)*.32 if not reduced else 0
	for motes in dust:
		var nearby := motes.global_position.distance_to(flow.player.global_position) < 9
		motes.visible = nearby and not reduced
		motes.emitting = nearby and not reduced
		motes.speed_scale = 0 if paused or reduced or not nearby else 1
