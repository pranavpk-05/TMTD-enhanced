extends Node3D
var flow: Node3D
var figure: Node3D
var head: Node3D
var audio: AudioStreamPlayer3D
var event: Dictionary = {}
var last_beat: int = -1
var base_energy: float
var footsteps: AudioStreamPlayer3D
var step_clock: float = 0
var pending_steps: Array[Dictionary] = []
var tail_sent: bool = false
var time: float = 0
var rim: OmniLight3D
var step_serial: int = 0
var audio_started: bool = false
var seen_in_beam: bool = false
var shifted_after_glance: bool = false
func _ready() -> void:
	flow = get_parent().get_parent()
	audio = AudioStreamPlayer3D.new()
	audio.volume_db = -15
	audio.max_distance = 22
	audio.unit_size = 3
	add_child(audio)
	audio.stream = preload("res://assets/audio/atmosphere/interruption.wav")
	audio.position = Vector3(1,1,-1)
	audio.volume_db = -24
	audio.play()
	footsteps = AudioStreamPlayer3D.new()
	footsteps.stream = preload("res://assets/audio/atmosphere/soft_step.wav")
	footsteps.volume_db = -12
	footsteps.unit_size = 2.5
	footsteps.max_distance = 16
	footsteps.max_polyphony = 3
	footsteps.pitch_scale = .86
	add_child(footsteps)
	flow.get_node("Atmosphere/Ambience").footfall.connect(record_footfall)
	figure = Node3D.new()
	add_child(figure)
	var kit = preload("res://scripts/visuals/round_presentation.gd").new()
	var cloth := StandardMaterial3D.new()
	cloth.albedo_color = Color(.055,.065,.07)
	cloth.roughness = .95
	cloth.metallic_specular = 0.0
	var skin := StandardMaterial3D.new()
	# Retain a readable face/hand response inside the directed beam, with the
	# silhouette remaining dark under the much weaker practical lighting.
	skin.albedo_color = Color(.16,.17,.15)
	skin.metallic_specular = 0.0
	kit.mesh_part(figure,kit.tailored_coat(),Vector3.ZERO,cloth)
	for side in [-1,1]:
		kit.capsule(figure,Vector3(side*.14,.4,0),.09,.8,cloth)
		var arm = kit.capsule(figure,Vector3(side*.32,1.12,0),.075,.69,cloth)
		arm.rotation.z = side*.09
		kit.capsule(figure,Vector3(side*.35,.72,-.035),.045,.19,skin)
	head = Node3D.new()
	head.position = Vector3(0,1.72,-.035)
	figure.add_child(head)
	var skull := SphereMesh.new()
	skull.radius = .125
	skull.height = .32
	skull.radial_segments = 24
	skull.rings = 12
	kit.mesh_part(head,skull,Vector3.ZERO,skin).scale.z = .83
	var hair := SphereMesh.new()
	hair.radius = .13
	hair.height = .23
	kit.mesh_part(head,hair,Vector3(0,.085,.025),cloth)
	# Recessed sockets and a narrow profile, rather than a blank capsule face.
	for side in [-1,1]:
		var socket := SphereMesh.new()
		socket.radius = .032
		socket.height = .024
		kit.mesh_part(head,socket,Vector3(side*.05,.018,-.096),cloth).scale.z = .35
	kit.capsule(head,Vector3(0,-.015,-.105),.019,.065,skin).rotation.x = -.3
	var mouth := BoxMesh.new()
	mouth.size = Vector3(.065,.008,.009)
	kit.mesh_part(head,mouth,Vector3(0,-.075,-.098),cloth)
	for side in [-1,1]:
		var boot = kit.capsule(figure,Vector3(side*.14,.08,-.07),.095,.24,cloth)
		boot.rotation.x = PI/2
	head.rotation.x = -.13
	kit.free()
	figure.hide()
	rim = OmniLight3D.new()
	rim.light_color = Color(.48,.65,.75)
	rim.light_energy = 0
	rim.omni_range = 2.0
	rim.shadow_enabled = false
	add_child(rim)
	var library = preload("res://scripts/visuals/material_library.gd").new()
	for node in flow.get_children():
		if node is StaticBody3D:
			var mesh := node.get_node_or_null("Mesh") as MeshInstance3D
			if mesh:
				var kind := "terrazzo" if "Floor" in node.name else "plaster"
				if "Desk" in node.name or "Bench" in node.name: kind = "timber"
				mesh.material_override = library.surface(kind,Color(.48,.49,.45))
	flow.get_node("ReceptionLight").light_energy = .10
	flow.get_node("ReceptionLight").omni_range = 3.2
	flow.get_node("DeskLight").position = Vector3(0,1.95,-1.6)
	flow.get_node("DeskLight").light_energy = .32
	flow.get_node("DeskLight").omni_range = 2.5
	flow.get_node("WorldEnvironment").environment = flow.get_node("WorldEnvironment").environment.duplicate()
	flow.get_node("WorldEnvironment").environment.ambient_light_energy = .008
	flow.get_node("WorldEnvironment").environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	flow.get_node("WorldEnvironment").environment.ambient_light_sky_contribution = 0.0
	flow.get_node("WorldEnvironment").environment.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED
	flow.get_node("DeskLight").light_color = Color(.95,.64,.32)
	flow.get_node("CorridorLight").light_color = Color(.5,.68,.76)
	flow.get_node("CorridorLight").light_energy = .14
	flow.get_node("CorridorLight").omni_range = 2.8
	flow.get_node("FarLight").light_color = Color(.85,.18,.08)
	flow.get_node("FarLight").light_energy = .22
	flow.get_node("FarLight").omni_range = 3.0
	for label_name in ["DeskSign","TraySign"]:
		var label: Label3D = flow.get_node(label_name)
		label.font_size = 20
		label.pixel_size = .0018
	base_energy = .14
	for i in range(12):
		var mesh := MeshInstance3D.new()
		var box := BoxMesh.new()
		box.size = Vector3(.025,.025,1.0)
		mesh.mesh = box
		mesh.material_override = library.surface("metal",Color(.14,.15,.13))
		mesh.position = Vector3(-1.35,2.65,-5.5-i*.9)
		add_child(mesh)
func begin(value: Dictionary) -> void:
	cleanup()
	event = value
	last_beat = -1
	tail_sent = false
	audio_started = false
	seen_in_beam = false
	shifted_after_glance = false
	step_serial = 0
	step_clock = .15
	figure.position = value.point
	figure.rotation.y = PI if value.effect == "broadcast" else 0.0
	rim.position = value.point + Vector3(.9,1.8,.4)
	if value.effect == "door":
		figure.show()
		audio.position = value.point+Vector3(0,1.3,0)
		audio.stream = preload("res://assets/audio/atmosphere/creak.wav")
		audio.volume_db = -20
		audio.play()
		audio_started = true
		flow.hud.notify("The archive aisle is occupied. Back up to the ramp; it cannot follow beyond the red light.", 4)
	if value.effect == "broadcast":
		var mix: Node = flow.get_node("Atmosphere/Ambience")
		mix.enqueue(["address"],Vector3(5,1.6,-21.2),"broadcast")
		mix.enqueue(["answer"],Vector3(-6,1.5,-20),"broadcast")
		flow.hud.notify("PA / YOUR VOICE: Control room. Local tape recovered. Subject will now answer.
Do not answer. Wait for the output relay, then isolate it.", 8)
func advance(elapsed: float) -> void:
	if event.is_empty(): return
	if event.effect == "steps":
		if elapsed > 1.5 and not tail_sent and Vector2(flow.player.velocity.x,flow.player.velocity.z).length() < .3:
			tail_sent = true
			pending_steps.clear()
			for i in range(2):
				pending_steps.append({"at":time+[.22,.95][i],"point":flow.player.position + flow.player.global_basis.z * (2.2-i*.6) + Vector3(0,.1,0)})
		return
	# One directed arc: hush/message, hinge or relay, slow reveal, head movement, release.
	var reveal_at: float = 2.4 if event.effect == "broadcast" else 1.2
	if elapsed >= reveal_at and not audio_started:
		audio_started = true
		audio.position = event.point + Vector3(0,1.5,0)
		audio.stream = preload("res://assets/audio/atmosphere/interruption.wav") if event.effect == "broadcast" else preload("res://assets/audio/atmosphere/creak.wav")
		audio.volume_db = -25
		audio.play()
	figure.visible = elapsed >= reveal_at and elapsed < 8
	var emergence := smoothstep(reveal_at,reveal_at+1.1,elapsed)
	figure.position.x = event.point.x + (1.0-emergence)*.45
	if event.effect == "door":
		var camera: Camera3D = flow.player.camera
		var subject := figure.global_position + Vector3(0,1.3,0)
		var facing: float = (-camera.global_basis.z).dot(camera.global_position.direction_to(subject))
		if figure.visible and flow.torch.visible and facing > cos(deg_to_rad(20)):
			seen_in_beam = true
		if seen_in_beam and not camera.is_position_in_frustum(subject):
			shifted_after_glance = true
		if shifted_after_glance: figure.position.x += .55
		figure.position.z = event.point.z - clampf((elapsed-3)*.1,0,.45)
		if elapsed > 5 and flow.player.position.z < -33 and flow.player.global_position.distance_to(figure.global_position) < 1.3:
			# Authored local pressure only; the ramp is always an escape, discoveries survive.
			flow.player.position = Vector3(0,0,-22)
			flow.player.velocity = Vector3.ZERO
			flow.hud.notify("The voice takes your breath. You stumble back to the junction. The local tape is still in your hand.",8)

	head.rotation.z = lerpf(0,.24,clampf((elapsed-reveal_at-1)/3,0,1))
	rim.light_energy = .09 * emergence if figure.visible else 0.0
	if event.effect == "broadcast" and not flow.m2.reduced:
		flow.get_node("CorridorLight").light_energy = lerpf(base_energy,.025,clampf(elapsed/2,0,1)) if elapsed < 6 else lerpf(.025,base_energy,clampf((elapsed-6)/2,0,1))

func cleanup() -> void:
	if event.get("effect", "") == "broadcast" and is_instance_valid(flow):
		var mix: Node = flow.get_node_or_null("Atmosphere/Ambience")
		if is_instance_valid(mix): mix.stop_dialogue("broadcast")
	if is_instance_valid(figure): figure.hide()
	if is_instance_valid(rim): rim.light_energy = 0
	if is_instance_valid(footsteps): footsteps.stop()
	if is_instance_valid(audio): audio.stop()
	pending_steps.clear()
	event = {}
	if is_instance_valid(flow): flow.get_node("CorridorLight").light_energy = base_energy
func _process(delta: float) -> void:
	if flow.player.locked: return
	time += delta
	for i in range(pending_steps.size()-1,-1,-1):
		if pending_steps[i].at <= time:
			footsteps.position = pending_steps[i].point
			footsteps.stream = preload("res://scripts/audio/footstep_bank.gd").sample("concrete",step_serial%3)
			footsteps.play()
			pending_steps.remove_at(i)
func record_footfall(point: Vector3) -> void:
	if event.get("effect", "") != "steps" or tail_sent or pending_steps.size() >= 12: return
	pending_steps.append({"at":time+[.38,.53,.46][step_serial%3],"point":point+flow.player.global_basis.z*1.7+Vector3(0,.1,0)})
	step_serial += 1
func _exit_tree() -> void:
	cleanup()
	if is_instance_valid(footsteps): footsteps.stop()
