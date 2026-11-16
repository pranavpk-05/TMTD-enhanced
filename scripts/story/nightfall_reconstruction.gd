extends Node3D
## Nightfall-only architecture and authored finale. Existing Court stays untouched.
var flow: Node3D
var facility: Node3D
var kit: Node3D
var library: RefCounted
var metal: Material
var plaster: Material
var wood: Material
var paper: Material
var dark: Material
var final_clock: float = -1
var final_seen: float = 0
var final_figure: Node3D
var final_light: OmniLight3D
var final_rim: OmniLight3D
var storm: AudioStreamPlayer3D
var final_audio: AudioStreamPlayer3D
var apartment_clock: float = -1
var apartment_sound: AudioStreamPlayer3D
var endpoint_display: Label3D

func _ready() -> void:
	facility = get_parent()
	flow = facility.flow
	library = preload("res://scripts/visuals/material_library.gd").new()
	metal = library.surface("metal",Color(.32,.38,.36))
	plaster = library.surface("plaster",Color(.48,.52,.49),true)
	wood = library.surface("timber",Color(.39,.31,.24))
	paper = library.solid(Color(.64,.59,.43))
	dark = library.solid(Color(.035,.045,.04))
	kit = preload("res://scripts/visuals/prop_kit.gd").new()
	add_child(kit)
	entrance()
	observation()
	dress_rooms()
	recording_suite()
	kit.flush()
	if not flow.checkpoint.data.torch and not flow.m2.state.get("arrived",false):
		flow.player.position = Vector3(0,.05,11)
		flow.player.aim_at(Vector3(0,1.5,5))
	apartment_sound = sound("res://assets/audio/atmosphere/knock.wav",Vector3(-8,1.4,-22),-13)
	final_audio = sound("res://assets/audio/atmosphere/maintenance.wav",Vector3(-5.5,1.4,-29),-26)

func block(id: String, point: Vector3, size: Vector3, material: Material) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.name = id
	body.position = point
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	mesh.material_override = material
	body.add_child(mesh)
	var shape := CollisionShape3D.new()
	var bounds := BoxShape3D.new()
	bounds.size = size
	shape.shape = bounds
	body.add_child(shape)
	add_child(body)
	return body

func remove_wall(node: Node3D) -> void:
	node.hide()
	node.collision_layer = 0

func placard(text: String, point: Vector3, rotation_y: float = 0, scale_text: float = .002) -> Label3D:
	var label: Label3D = kit.label(text,point,Vector3(0,rotation_y,0),scale_text)
	label.font_size = 28
	label.outline_size = 0
	label.no_depth_test = false
	return label

func lamp(point: Vector3, tint: Color, energy: float, reach: float = 5) -> OmniLight3D:
	var light := OmniLight3D.new()
	light.position = point
	light.light_color = tint
	light.light_energy = energy
	light.omni_range = reach
	light.shadow_enabled = false
	add_child(light)
	kit.box(point,Vector3(.32,.09,.18),library.solid(tint,false,true))
	return light

func sound(path: String, point: Vector3, volume: float) -> AudioStreamPlayer3D:
	var player := AudioStreamPlayer3D.new()
	player.stream = load(path)
	player.position = point
	player.volume_db = volume
	player.max_distance = 22
	add_child(player)
	return player

func door(id: String, caption: String, hinge: Vector3, size: Vector3, offset: Vector3, angle: float) -> Node3D:
	var body = AnimatableBody3D.new()
	body.set_script(preload("res://scripts/story/nightfall_room_door.gd"))
	body.name = id
	body.caption = caption
	body.open_angle = angle
	body.position = hinge
	body.sync_to_physics = false
	body.set_meta("room_door",id)
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	mesh.material_override = wood
	mesh.position = offset
	body.add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	collision.position = offset
	body.add_child(collision)
	add_child(body)
	body.set_open(flow.m2.state.get(id,false),false)
	body.toggled.connect(func(value: bool) -> void:
		flow.m2.state[id] = value
		flow.m2.persist()
		flow.get_node("Atmosphere/Ambience").pulse("door",body.global_position+Vector3(0,1.2,0),-14))
	var label := Label3D.new()
	label.text = caption.to_upper()
	label.position = offset + (Vector3(-.09,.45,0) if size.x < size.z else Vector3(0,.45,.09))
	label.rotation.y = -PI/2 if size.x < size.z else 0
	label.font_size = 26
	label.pixel_size = .002
	body.add_child(label)
	return body

func entrance() -> void:
	remove_wall(flow.get_node("EntryWall"))
	flow.get_node("EntrySign").hide()
	for x in [-3.15,3.15]:
		block("EntryPier",Vector3(x,1.6,5),Vector3(3.7,3.2,.3),plaster)
	block("EntryLintel",Vector3(0,2.95,5),Vector3(2.6,.5,.3),plaster)
	door("entry_open","facility entrance",Vector3(-1.3,0,5),Vector3(2.6,2.7,.14),Vector3(1.3,1.35,0),95)
	block("CheckpointGround",Vector3(0,-.18,9),Vector3(10,.35,8),library.surface("terrazzo",Color(.23,.29,.3)))
	for x in [-5,5]:
		block("Boundary",Vector3(x,1.5,9),Vector3(.2,3,8),plaster)
	block("OuterGate",Vector3(0,1.5,13),Vector3(10,3,.18),dark)
	for x in range(-4,5):
		kit.pipe(Vector3(x,0,12.82),Vector3(x,3,12.82),.035,metal)
	block("Canopy",Vector3(0,3.5,7),Vector3(9,.2,4.2),metal)
	for x in [-4.3,4.3]:
		kit.pipe(Vector3(x,0,8.8),Vector3(x,3.4,8.8),.07,metal)
	kit.box(Vector3(0,2.96,5.22),Vector3(3.4,.35,.08),dark)
	placard("ECHO / EMERGENCY BROADCAST",Vector3(0,2.96,5.28),0,.004)
	placard("PERIMETER LOCKED / ENTRY AT SECURITY",Vector3(0,1.7,12.72),PI)
	lamp(Vector3(-2.3,2.7,6),Color(.34,.54,.7),.45,4.5)
	lamp(Vector3(3.6,2.9,11),Color(.65,.15,.075),.22,3)
	# A still-warm security post, abandoned mid-shift.
	kit.box(Vector3(3.4,.85,7),Vector3(1.6,.09,.8),metal)
	kit.pipe(Vector3(3.1,.92,7),Vector3(3.1,1.1,7),.09,paper)
	kit.box(Vector3(3.7,.92,7),Vector3(.4,.035,.28),paper)
	for i in range(12):
		kit.box(Vector3(sin(i*2.7)*.3,.008,10.8-i*.32),Vector3(.14,.008,.28),dark,Vector3(0,.25,0))
	# Batched rain under the perimeter lights, animated on the GPU.
	var rain := ShaderMaterial.new()
	var shader := Shader.new()
	shader.code = "shader_type spatial; render_mode unshaded, cull_disabled, world_vertex_coords; void vertex(){VERTEX.y=mod(VERTEX.y-TIME*5.0,4.0);} void fragment(){ALBEDO=vec3(0.27,0.38,0.43); }"
	rain.shader = shader
	for i in range(100):
		kit.box(Vector3(sin(i*12.3)*4.6,float(i%20)*.2,9.4+cos(i*3.7)*2.8),Vector3(.008,.15,.008),rain)
	storm = sound("res://assets/audio/atmosphere/wind.wav",Vector3(0,2,10),-16)
	storm.finished.connect(storm.play)
	storm.play()

func observation() -> void:
	flow.get_node("Number25").text = "104 / SEALED"
	flow.get_node("Number26").text = "OBSERVATION"
	for id in ["Number25","Number26"]:
		flow.get_node(id).pixel_size = .0025
		flow.get_node(id).outline_size = 0
	remove_wall(flow.get_node("CorridorWall21"))
	for z in [-7.5,-14.5]:
		block("CorridorReturn",Vector3(1.6,1.6,z),Vector3(.2,3.2,5),plaster)
	block("ObservationSill",Vector3(1.6,.45,-11),Vector3(.2,.9,2),plaster)
	block("ObservationHead",Vector3(1.6,2.65,-11),Vector3(.2,1.1,2),plaster)
	var glass := library.solid(Color(.09,.17,.16)).duplicate() as StandardMaterial3D
	glass.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	glass.albedo_color = Color(.12,.25,.24,.18)
	var observation_glass := block("ObservationGlass",Vector3(1.6,1.5,-11),Vector3(.06,1.2,2),glass)
	observation_glass.get_child(0).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	block("ObservationFloor",Vector3(3.4,-.15,-11),Vector3(3.6,.3,3),plaster)
	block("ObservationBack",Vector3(5.2,1.5,-11),Vector3(.2,3,3),plaster)
	for z in [-9.5,-12.5]: block("ObservationSide",Vector3(3.4,1.5,z),Vector3(3.6,3,.2),plaster)
	block("ObservationCeiling",Vector3(3.4,3,-11),Vector3(3.6,.2,3),plaster)
	chair(Vector3(3.7,0,-11),PI/2)
	kit.pipe(Vector3(3.1,0,-10.5),Vector3(3.1,1.8,-10.5),.025,metal)
	kit.box(Vector3(3.1,1.8,-10.5),Vector3(.16,.22,.12),metal)
	placard("BEHAVIORAL RECORDING\nOBSERVATION ONLY",Vector3(1.43,2.45,-11),-PI/2,.0018)
	lamp(Vector3(3.5,2.7,-11),Color(.1,.42,.36),.15,2.6)

func chair(point: Vector3, turn: float = 0) -> void:
	kit.box(point+Vector3(0,.48,0),Vector3(.52,.1,.5),wood,Vector3(0,turn,0))
	kit.box(point+Vector3(0,.98,.22),Vector3(.5,.85,.08),wood,Vector3(0,turn,0))
	for x in [-.22,.22]:
		for z in [-.2,.2]: kit.pipe(point+Vector3(x,0,z),point+Vector3(x,.48,z),.024,metal)

func dress_rooms() -> void:
	door("residential_open","101 / residential",Vector3(-2,0,-21),Vector3(.12,2.5,2),Vector3(0,1.25,1),-95)
	door("control_open","102 / broadcast",Vector3(2,0,-19),Vector3(.12,2.5,2),Vector3(0,1.25,-1),-95)
	# Personal room: interrupted correspondence, bed frame, hanging coat and photos.
	# Keep the collision contract while replacing the solid block rendering with
	# a thin mattress, separate frame and legs.
	var mattress: MeshInstance3D = facility.layout.get_node("Bed/Mesh")
	mattress.scale.y = .2
	mattress.position.y = .24
	kit.box(Vector3(-7,.5,-22),Vector3(2.1,.12,1.65),wood)
	for x in [-7.85,-6.15]:
		for z in [-22.65,-21.35]:
			kit.pipe(Vector3(x,0,z),Vector3(x,.5,z),.045,metal)
	for z in [-22.8,-21.3]:
		kit.box(Vector3(-7,.15,z),Vector3(2.3,.18,.08),wood)
	var blanket: Material = library.surface("cloth",Color(.26,.32,.29))
	kit.box(Vector3(-7,.75,-22),Vector3(1.9,.035,1.1),blanket,Vector3(0,.04,0))
	for x in [-7.8,-7.45,-7.1,-6.75,-6.4]:
		kit.pipe(Vector3(x,.765,-22.48),Vector3(x+.06,.765,-21.5),.014,blanket)
	kit.box(Vector3(-7,.84,-22.65),Vector3(.8,.15,.42),paper)
	for i in range(4):
		kit.box(Vector3(-7.2+i*.3,1.08,-18.4),Vector3(.26,.012,.32),paper,Vector3(0,i*.2,0))
	kit.pipe(Vector3(-5.4,1.08,-18.5),Vector3(-5.4,1.27,-18.5),.085,paper)
	kit.box(Vector3(-8.37,1.5,-20),Vector3(.06,.8,.6),wood)
	kit.box(Vector3(-8.33,1.5,-20),Vector3(.04,.67,.47),paper)
	var photo := MeshInstance3D.new()
	var photograph := QuadMesh.new()
	photograph.size = Vector2(.47,.67)
	photo.mesh = photograph
	var emulsion := StandardMaterial3D.new()
	emulsion.albedo_texture = load("res://assets/nightfall/family-before-echo.png")
	emulsion.roughness = 1
	emulsion.metallic_specular = 0
	photo.material_override = emulsion
	photo.position = Vector3(-8.29,1.5,-20)
	photo.rotation.y = PI/2
	add_child(photo)
	kit.box(Vector3(-8.78,1,-18),Vector3(.12,1.6,.65),library.surface("cloth",Color(.13,.16,.17)))
	chair(Vector3(-7.6,0,-19.4))
	placard("03:50\nIF I CALL AGAIN, ASK WHAT I REFUSED.",Vector3(-6.8,1.25,-17.18),PI,.0018)
	lamp(Vector3(-7.6,1.65,-18.3),Color(.37,.48,.58),.045,2.2)
	# Reception counter: CRT, intercom, forms and cable loom.
	kit.box(Vector3(-.1,1.44,-1.55),Vector3(.65,.55,.45),metal)
	kit.box(Vector3(-.1,1.44,-1.29),Vector3(.51,.38,.025),library.solid(Color(.025,.12,.1),false,true))
	kit.box(Vector3(1.8,1.2,-1.45),Vector3(.24,.3,.2),metal)
	for i in range(6): kit.box(Vector3(1.8,1.12+i*.03,-1.335),Vector3(.16,.008,.01),dark)
	for i in range(5): kit.box(Vector3(-1.8+i*.12,1.115,-1.5),Vector3(.35,.012,.4),paper,Vector3(0,i*.12,0))
	# Rack banks, analog reels, routed cable trunks distinguish technical rooms.
	var rack_finish := StandardMaterial3D.new()
	rack_finish.albedo_texture = load("res://assets/nightfall/broadcast-rack-front.png")
	rack_finish.roughness = .85
	rack_finish.metallic_specular = .12
	for x in [6.8,7.5]:
		kit.box(Vector3(x,1.3,-23.1),Vector3(.6,2.6,.65),metal)
		var rack := MeshInstance3D.new()
		var front := QuadMesh.new()
		front.size = Vector2(.55,2.45)
		rack.mesh = front
		rack.material_override = rack_finish
		rack.position = Vector3(x,1.3,-22.72)
		add_child(rack)
		for y in [.35,.65,.95,1.25,1.55,1.85,2.15]:
			kit.box(Vector3(x,y,-22.74),Vector3(.49,.23,.025),dark)
			kit.box(Vector3(x+.17,y,-22.71),Vector3(.025,.035,.01),library.solid(Color(.25,.65,.36),false,true))
	for x in [3.5,4,4.5,5,5.5,6]:
		kit.pipe(Vector3(x,.03,-22.6),Vector3(x,.03,-23.7),.02,dark)
	for z in [-35,-37,-39]:
		placard("ECHO / LOCAL MASTER\nRETAIN ORIGINAL / NEVER RELAY",Vector3(3.18,-.15,z+.68),0,.0013)
	kit.box(Vector3(-2,-1.1,-39),Vector3(1.1,.09,1.3),wood)
	for z in [-39.3,-38.8]:
		kit.pipe(Vector3(-2,-1.02,z),Vector3(-2,-.97,z),.18,metal)
	for i in range(9): kit.box(Vector3(-2.5+i*.32,-1.98,-40),Vector3(.23,.025,.33),paper,Vector3(0,i*.23,0))

func recording_suite() -> void:
	# Reuse the existing west service approach, now a purposeful final destination.
	remove_wall(facility.layout.get_node("WestBack"))
	remove_wall(facility.layout.get_node("FinalGate"))
	for x in [-8.9,-2.1]: block("SuiteSide",Vector3(x,1.5,-30.5),Vector3(.2,3,5),plaster)
	block("SuiteFloor",Vector3(-5.5,-.15,-30.5),Vector3(7,.3,5),plaster)
	block("SuiteCeiling",Vector3(-5.5,3.1,-30.5),Vector3(7,.2,5),plaster)
	block("SuiteBack",Vector3(-5.5,1.5,-33),Vector3(7,3,.2),wood)
	for x in [-8.15,-2.85]: block("SuiteWindowPier",Vector3(x,1.5,-28),Vector3(1.7,3,.2),metal)
	block("SuiteWindowSill",Vector3(-5.5,.4,-28),Vector3(3.6,.8,.2),metal)
	block("SuiteWindowHeader",Vector3(-5.5,2.75,-28),Vector3(3.6,.5,.2),metal)
	var glass := library.solid(Color(.1,.2,.18)).duplicate() as StandardMaterial3D
	glass.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	glass.albedo_color = Color(.12,.2,.18,.13)
	var suite_glass := block("SuiteGlass",Vector3(-5.5,1.65,-28),Vector3(3.6,1.7,.05),glass)
	suite_glass.get_child(0).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	chair(Vector3(-5.5,0,-30.4))
	kit.pipe(Vector3(-6.3,0,-29.7),Vector3(-6.3,1.7,-29.7),.025,metal)
	kit.box(Vector3(-6.3,1.7,-29.7),Vector3(.12,.24,.12),metal)
	for x in [-8,-7.3,-3.7,-3]:
		kit.box(Vector3(x,1.5,-32.8),Vector3(.5,2.4,.12),dark)
	flow.m2.target("session",Vector3(-5.5,1.25,-26.6),"Inspect restricted session / original master")
	placard("RECORDING SUITE / 03\nAUTOMATIC ACCESS: OUTPUT MUST BE ISOLATED",Vector3(-5.5,2.5,-24.13),0,.002)
	endpoint_display = placard("SESSION 03 / SEALED",Vector3(-5.5,2.36,-28.12),0,.0025)
	final_light = lamp(Vector3(-5.5,2.6,-29.5),Color(.62,.07,.035),.1,6)
	final_rim = lamp(Vector3(-6.6,1.9,-31.2),Color(.22,.42,.55),0,3)
	final_figure = preload("res://scenes/characters/Double.tscn").instantiate()
	add_child(final_figure)
	final_figure.position = Vector3(-5.5,0,-30)
	final_figure.hide()
	apply_state()

func apply_state() -> void:
	var open: bool = flow.m2.state.get("isolated",false)
	var barrier = facility.layout.get_node("EscapeBarrier")
	barrier.visible = not open
	barrier.collision_layer = 0 if open else 1
	if is_instance_valid(endpoint_display) and flow.m2.state.get("finished",false):
		endpoint_display.text = "SESSION 03 / SEVEN YEARS AGO\nSUBJECT: YOU / CALLER: SYNTHETIC"
		final_light.light_energy = .28
		final_rim.light_energy = .35
		final_figure.show()

func begin_final() -> void:
	if not flow.m2.state.get("isolated",false):
		flow.hud.notify("SESSION SEALED. Isolate the outgoing relay in CONTROL before accessing the original master.",6)
		return
	if flow.m2.state.get("finished",false):
		flow.hud.inspect("slice_end")
		return
	if final_clock >= 0: return
	final_figure.reset_pose()
	final_clock = 0
	final_seen = 0
	var mix: Node = flow.get_node("Atmosphere/Ambience")
	mix.enqueue(["session"],Vector3(-6.3,1.7,-29.7),"final")
	mix.enqueue(["imitation"],Vector3(-5.5,1.6,-30),"final")
	final_audio.play()
	endpoint_display.text = "ORIGINAL MASTER / RETRIEVING\n03:50 / SEVEN YEARS AGO"
	flow.hud.notify("SESSION PLAYBACK / Your voice: 'Use my voice. She must never hear the final take.'",6)

func _process(delta: float) -> void:
	if flow.player.locked: return
	if flow.player.position.z < 4.3 and not flow.m2.state.get("arrived",false):
		flow.m2.state.arrived = true
		flow.m2.persist()
	if flow.m2.state.get("facility_link",false) and not flow.m2.state.get("apartment_knocks",false):
		if apartment_clock < 0: apartment_clock = 0
		var before := apartment_clock
		apartment_clock += delta
		for beat in [.5,1.4,2.3]:
			if before < beat and apartment_clock >= beat: apartment_sound.play()
		if apartment_clock > 2.5:
			flow.m2.state.apartment_knocks = true
			flow.hud.notify("Three knocks from the empty bed. The same rhythm as the security wall.",5)
			flow.m2.persist()
	if final_clock < 0: return
	var previous := final_clock
	final_clock += delta
	if final_clock >= 2.2:
		final_figure.show()
		final_figure.pose(final_clock,flow.player.camera.global_position,false)
		final_light.light_energy = .28
		final_rim.light_energy = .35
		final_figure.position.y = lerpf(-.42,0,smoothstep(4.5,6.5,final_clock))
		endpoint_display.text = "SESSION 03 / SEVEN YEARS AGO\nSUBJECT: YOU / CALLER: SYNTHETIC"
		# The performer turns to match the visitor. No forced player camera.
		final_figure.rotation.y = lerp_angle(final_figure.rotation.y,atan2(flow.player.position.x+5.5,flow.player.position.z+30)+PI,delta*.8)
		var subject := final_figure.global_position + Vector3(0,1.4,0)
		var camera: Camera3D = flow.player.camera
		if camera.is_position_in_frustum(subject) and flow.player.position.distance_to(final_figure.position) < 8:
			final_seen += delta
	if previous < 6.5 and final_clock >= 6.5:
		final_figure.imitate(flow.player.velocity.dot(flow.player.global_basis.x))
	if previous < 4.5 and final_clock >= 4.5:
		flow.hud.notify("LIVE MICROPHONE / Your voice, behind the glass: 'I'm still here.' The call used your session.",7)
	if final_clock >= 10 and final_seen >= 1.5 and not flow.get_node("Atmosphere/Ambience").has_group("final"):
		final_clock = -1
		flow.m2.state.session_revealed = true
		flow.m2.state.finished = true
		flow.m2.persist()
		flow.m2.update_objective()
		flow.hud.inspect("slice_end")

func _exit_tree() -> void:
	for audio in [storm,final_audio,apartment_sound]:
		if is_instance_valid(audio): audio.stop()
