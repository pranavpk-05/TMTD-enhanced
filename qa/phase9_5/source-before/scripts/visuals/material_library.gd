extends RefCounted

const SURFACE = preload("res://shaders/aged_surface.gdshader")
const MAPS = {
	"plaster": [preload("res://assets/materials/plaster.png"),preload("res://assets/materials/plaster_normal.png")],
	"terrazzo": [preload("res://assets/materials/terrazzo.png"),preload("res://assets/materials/terrazzo_normal.png")],
	"timber": [preload("res://assets/materials/timber.png"),preload("res://assets/materials/timber_normal.png")],
	"metal": [preload("res://assets/materials/metal.png"),preload("res://assets/materials/metal_normal.png")],
	"cloth": [preload("res://assets/materials/cloth.png"),preload("res://assets/materials/cloth_normal.png")]}
var cache: Dictionary = {}

func surface(kind: String, tint := Color.WHITE, wall := false, floor_level := 0.0) -> ShaderMaterial:
	var key := kind + str(tint) + str(wall) + str(floor_level)
	if cache.has(key):
		return cache[key]
	var mat := ShaderMaterial.new()
	mat.shader = SURFACE
	mat.set_shader_parameter("surface_map",MAPS[kind][0])
	mat.set_shader_parameter("normal_map",MAPS[kind][1])
	mat.set_shader_parameter("tint",tint)
	mat.set_shader_parameter("painted_wall",wall)
	mat.set_shader_parameter("floor_level",floor_level)
	mat.set_shader_parameter("floor_tiles",kind == "terrazzo")
	mat.set_shader_parameter("metres_per_tile",2.0 if kind != "cloth" else .6)
	cache[key] = mat
	return mat

func solid(color: Color, metal := false, emission := false) -> StandardMaterial3D:
	var key := str(color)+str(metal)+str(emission)
	if cache.has(key):
		return cache[key]
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = .68 if metal else .9
	mat.metallic = .45 if metal else 0
	mat.emission_enabled = emission
	mat.emission = color if emission else Color.BLACK
	mat.emission_energy_multiplier = 1.3
	cache[key] = mat
	return mat

func apply_existing(root: Node) -> int:
	var count := 0
	for child in root.get_children():
		if child.name in ["Visuals","Player","Atmosphere","ThreatDirector"]:
			continue
		if child is MeshInstance3D and child.mesh is BoxMesh:
			var id := str(child.get_parent().name)
			var own := str(child.name)
			var size: Vector3 = child.mesh.size
			var level := -2.0 if child.global_position.z < -33 else 0.0
			if id == "LowWindow":
				child.material_override = solid(Color(.3,.39,.4),false,true)
			elif id == "BoardBack":
				child.material_override = surface("timber",Color(.44,.47,.35))
			elif id in ["Drawing","BoardTarget","photo","note","staff","annex","trace","log","receipts","RetrievalTag"] or own == "PrintedSheet":
				pass # Evidence colour/art is not surface dressing.
			elif "Ceiling" in id or id == "Ceiling":
				child.material_override = surface("plaster",Color(.62,.66,.64))
			elif "Floor" in id:
				child.material_override = surface("terrazzo",Color(.68,.72,.67)) if child.global_position.z > -24.5 else surface("plaster",Color(.44,.48,.46))
			elif "Wall" in id or "Outer" in id or "RoomEnd" in id or "PortalSide" in id or "Frame" in id or "Back" in id or "Side" in id or "End" in id:
				child.material_override = surface("plaster",Color(.9,.88,.79),true,level)
			elif "Wainscot" in id:
				child.material_override = surface("plaster",Color(.29,.38,.32))
			elif "Handrail" in own:
				child.material_override = surface("metal",Color(.78,.63,.28))
			elif "Bed" in id:
				child.material_override = surface("cloth",Color(.64,.61,.48))
			elif id in ["Generator","panel","selector","archive","replay","MaintenanceBarrier","FinalGate","EscapeBarrier"]:
				child.material_override = surface("metal",Color(.6,.69,.65))
			elif "Door" in id or "Apartment" in id or id == "sealed":
				child.material_override = surface("timber",Color(.73,.72,.62))
			elif "Fixture" not in own and size.length() > .6:
				child.material_override = surface("timber",Color(.82,.78,.67))
			if id in ["CorridorDoor","sealed","Shelf"] and child.material_override is ShaderMaterial:
				child.material_override = child.material_override.duplicate()
				child.material_override.set_shader_parameter("local_projection",true)
			count += 1
		if child is Label3D:
			# Keep signs in their physical plane. Billboard text intersects nearby walls.
			child.billboard = BaseMaterial3D.BILLBOARD_DISABLED
			if child.text.begins_with("GLASS") or child.text.begins_with("LOOSE SHELF") or child.text.begins_with("DAMAGED LIVE"):
				child.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			child.pixel_size = .003
			child.font_size = 28
			child.modulate = Color(.85,.81,.63)
			child.visibility_range_end = 9
			child.visibility_range_end_margin = 1
			child.no_depth_test = false
			if child.name == "Number25" or child.name == "Number26":
				child.rotation.y = -PI/2
		count += apply_existing(child)
	return count
