extends Node3D

# Existing light owners retain their energy controls. We own colour/shadow setup
# and new SERVICE practicals only; never write Reception/CorridorLight energy.
var flow: Node3D
var environment: Environment
var service_practicals: Array[Light3D] = []
var service_glass: Array[StandardMaterial3D] = []
var shadow_lights: Array[Light3D] = []
var powered := false
var reduced := false

func setup(owner_flow: Node3D, dressing: Node3D) -> void:
	flow = owner_flow
	service_glass.append_array(dressing.service_emission_materials)
	var world_environment: WorldEnvironment = flow.get_node("WorldEnvironment")
	environment = world_environment.environment.duplicate()
	world_environment.environment = environment
	environment.ambient_light_color = Color(.43,.51,.59)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_energy = .075
	environment.ambient_light_sky_contribution = 0
	environment.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED
	# Plain depth fog is available in Compatibility. No volumetric/SSAO/SSR/glow.
	environment.fog_enabled = true
	environment.fog_mode = Environment.FOG_MODE_DEPTH
	environment.fog_light_color = Color(.18,.23,.25)
	environment.fog_light_energy = .12
	environment.fog_depth_begin = 9
	environment.fog_depth_end = 48
	environment.fog_depth_curve = 1.6
	for name in ["ReceptionLight","DeskLight","CorridorLight","FarLight"]:
		var light: OmniLight3D = flow.get_node(name)
		light.light_color = Color(.92,.83,.66) if name in ["ReceptionLight","DeskLight"] else Color(.64,.77,.74)
		light.omni_range *= .65
		light.light_specular = .4
		light.omni_attenuation = 1.6
		if name == "ReceptionLight":
			shadow_lights.append(light)
	var layout := flow.get_node("Court/Layout")
	for name in ["ApartmentLight","StorageLight","HubLight","RampLight","ServiceLight","ExitLight"]:
		var light: OmniLight3D = layout.get_node(name)
		light.light_color = Color(.72,.79,.75)
		light.light_specular = .35
		light.omni_attenuation = 2.2
		light.omni_range = 3.7 if name != "HubLight" else 4.3
		if name == "ApartmentLight":
			light.light_color = Color(.91,.76,.53)
		if name in ["RampLight","ExitLight"]:
			light.light_color = Color(.87,.51,.29) # Clearance battery practicals.
		if name == "HubLight":
			shadow_lights.append(light)
	for child in flow.get_node("Memories/Layout").get_children():
		if child is OmniLight3D:
			child.light_color = Color(.65,.75,.78)
			child.light_energy = .32
			child.omni_range = 3.4
	# New fixtures are on SERVICE only; unpowered frames remain inert.
	practical(Vector3(2.9,-.1,-38),Vector3(.11,.34,.2))
	practical(Vector3(-1.75,.1,-32),Vector3(.11,.25,.2))
	update_power(true)
	set_reduced(flow.get_node("Atmosphere/Mix").reduced_effects)

func practical(point: Vector3, size: Vector3) -> void:
	var light := OmniLight3D.new()
	light.position = point
	light.light_color = Color(.66,.78,.67)
	light.omni_range = 2.8
	light.omni_attenuation = 2
	light.light_energy = 0
	add_child(light)
	service_practicals.append(light)
	var mesh := MeshInstance3D.new()
	var cube := BoxMesh.new()
	cube.size = size
	mesh.mesh = cube
	mesh.position = point
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(.15,.21,.17)
	mat.roughness = .65
	mat.emission = Color(.36,.58,.4)
	mat.emission_enabled = true
	mat.emission_energy_multiplier = 0
	mesh.material_override = mat
	add_child(mesh)
	service_glass.append(mat)

func update_power(force := false) -> void:
	var next: bool = flow.get_node("Court").state.get("power",false) and not flow.checkpoint.data.get("finale",{}).get("isolated",false)
	if next == powered and not force:
		return
	powered = next
	for light in service_practicals:
		light.light_energy = .55 if powered else 0
	for mat in service_glass:
		mat.emission_energy_multiplier = 1.5 if powered else 0

func set_reduced(value: bool) -> void:
	reduced = value
	environment.fog_enabled = not reduced
	environment.ambient_light_energy = .13 if reduced else .075
	for light in shadow_lights:
		light.shadow_enabled = not reduced
		light.shadow_bias = .055
		light.shadow_normal_bias = 1.2

func _process(_delta: float) -> void:
	if flow == null:
		return
	update_power()
	var setting: bool = flow.get_node("Atmosphere/Mix").reduced_effects
	if setting != reduced:
		set_reduced(setting)
