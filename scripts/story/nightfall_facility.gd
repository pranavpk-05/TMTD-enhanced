extends Node3D
var flow: Node3D
var layout: Node3D
var screens: Array[StandardMaterial3D] = []
var feeds: Array[SubViewport] = []
var feed_clock: float = 0.0
var interference: ShaderMaterial
func _ready() -> void:
	flow = get_parent()
	flow.get_node("EndWall").hide()
	flow.get_node("EndWall").collision_layer = 0
	layout = preload("res://scenes/court/Layout.tscn").instantiate()
	layout.name = "FacilityLayout"
	add_child(layout)
	# Keep physical architecture, replace legacy story ownership.
	for child in layout.get_children():
		if child.is_in_group("court"):
			child.remove_from_group("court")
			child.set_script(null)
			if child.name not in ["Generator","MaintenanceBarrier","EscapeBarrier","FinalGate"]:
				child.hide()
				child.collision_layer = 0
		if child is Label3D: child.hide()
	var materials = preload("res://scripts/visuals/material_library.gd").new()
	materials.apply_existing(layout)
	var dressing = preload("res://scripts/visuals/environment_dressing.gd").new()
	add_child(dressing)
	dressing.build(materials)
	# The annex shell isn't connected in this route; do not float its dressing outside.
	dressing.rooms["Annex"].hide()
	var kit = preload("res://scripts/visuals/prop_kit.gd").new()
	add_child(kit)
	var metal: Material = materials.surface("metal",Color(.25,.3,.29))
	var paper: Material = materials.solid(Color(.66,.61,.47))
	interference = ShaderMaterial.new()
	var static_shader := Shader.new()
	static_shader.code = "shader_type spatial; render_mode unshaded, cull_disabled; uniform float strength=0.0; void fragment(){float n=fract(sin(dot(floor(UV*vec2(160.,100.))+floor(TIME*12.),vec2(12.9898,78.233)))*43758.5453); float line=step(.85,fract(UV.y*90.+TIME*2.)); ALBEDO=vec3(n*.5,.07+n*.15,.04); ALPHA=strength*(.15+n*.5+line*.2); }"
	interference.shader = static_shader
	# Control-room monitor bank, console, patch cables and archive racks.
	kit.box(Vector3(5,.6,-22),Vector3(4,1.2,.8),metal)
	for x in [3.6,4.5,5.4,6.3]:
		kit.box(Vector3(x,1.65,-22.2),Vector3(.78,.65,.4),metal)
		var screen := StandardMaterial3D.new()
		screen.albedo_color = Color(.015,.045,.04)
		screen.emission_enabled = true
		screen.emission = Color(.04,.28,.2)
		screen.emission_energy_multiplier = .1
		screens.append(screen)
		kit.box(Vector3(x,1.65,-21.98),Vector3(.64,.47,.02),screen)
		var noise := MeshInstance3D.new()
		var plane := QuadMesh.new()
		plane.size = Vector2(.64,.47)
		noise.mesh = plane
		noise.material_override = interference
		noise.position = Vector3(x,1.65,-21.967)
		noise.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(noise)
		for z in [-21.8,-21.55]:
			kit.box(Vector3(x,1.22,z),Vector3(.6,.035,.14),metal)
	# Shared-world security cameras: two small feeds, four displays. No extra
	# world, audio listener or shadow lights; refresh only near the console.
	security_feed(Vector3(0,2.1,-22),Vector3(0,1,-8))
	security_feed(Vector3(2,.6,-39),Vector3(0,-.7,-33))
	for x in [-3.2,3.2]:
		for z in [-35,-37,-39]:
			for y in [-1.65,-.95,-.25]:
				kit.box(Vector3(x,y,z),Vector3(1.1,.06,1.3),metal)
				for dx in [-.3,0,.3]:
					kit.box(Vector3(x+dx,y+.2,z),Vector3(.22,.35,.65),paper)
			for dz in [-.65,.65]:
				kit.pipe(Vector3(x,-2,z+dz),Vector3(x,.25,z+dz),.025,metal)
	kit.flush()
	for name in ["DeskSign","TraySign","BoardText","CorridorSign"]: flow.get_node(name).hide()
	plaque("SECURITY / 03",Vector3(-.9,1.3,-1.05),Vector3.ZERO)
	plaque("101 / RESIDENTIAL",Vector3(-2.15,2.5,-19),Vector3(0,PI/2,0))
	plaque("CONTROL / 102",Vector3(2.15,2.5,-19),Vector3(0,-PI/2,0))
	plaque("ARCHIVE / RESTRICTED",Vector3(0,2.55,-24.7),Vector3.ZERO)
	for node in layout.get_children():
		if node is OmniLight3D:
			node.light_energy = .10
			node.omni_range = 2.8
			node.shadow_enabled = false
	layout.get_node("ApartmentLight").light_energy = 0.0
	layout.get_node("StorageLight").position = Vector3(5,1.7,-21.6)
	layout.get_node("StorageLight").light_color = Color(.18,.48,.36)
	layout.get_node("StorageLight").omni_range = 2.1
	apply_power()
	var reconstruction := preload("res://scripts/story/nightfall_reconstruction.gd").new()
	reconstruction.name = "Reconstruction"
	add_child(reconstruction)
func security_feed(point: Vector3, aim: Vector3) -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(256,192)
	viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED
	viewport.world_3d = get_world_3d()
	add_child(viewport)
	var camera := Camera3D.new()
	camera.fov = 72
	camera.far = 45
	viewport.add_child(camera)
	camera.global_position = point
	camera.look_at(aim)
	camera.current = true
	feeds.append(viewport)
func _process(delta: float) -> void:
	var transmitting: bool = flow.m2.director.active.get("effect", "") == "broadcast"
	interference.set_shader_parameter("strength",.8 if transmitting else .055)
	if not flow.m2.state.get("facility_power",false): return
	if flow.player.global_position.distance_to(Vector3(5,0,-20)) > 8: return
	feed_clock -= delta
	if feed_clock > 0: return
	feed_clock = .25
	for feed in feeds:
		feed.render_target_update_mode = SubViewport.UPDATE_ONCE
func plaque(text: String, point: Vector3, turn: Vector3) -> void:
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(1.2,.22,.035)
	mesh.mesh = box
	mesh.position = point
	mesh.rotation = turn
	add_child(mesh)
	var label := Label3D.new()
	label.text = text
	label.font_size = 24
	label.pixel_size = .0016
	label.position.z = .022
	label.modulate = Color(.08,.12,.1)
	mesh.add_child(label)
func apply_power() -> void:
	var powered: bool = flow.m2.state.get("facility_power",false)
	var barrier = layout.get_node("MaintenanceBarrier")
	barrier.visible = not powered
	barrier.collision_layer = 0 if powered else 1
	for index in screens.size():
		var material := screens[index]
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.albedo_color = Color(.45,.7,.55) if powered else Color(.015,.045,.04)
		material.albedo_texture = feeds[index % feeds.size()].get_texture() if powered else null
		material.emission_enabled = false
	layout.get_node("ServiceLight").light_color = Color(.55,.16,.08)
	layout.get_node("ServiceLight").omni_range = 2.7
	layout.get_node("ServiceLight").light_energy = .16 if powered else .025
