extends Node3D

const FinishMesh = preload("res://scripts/visuals/finish_mesh.gd")
const Kit = preload("res://scripts/visuals/prop_kit.gd")
var meshes: RefCounted
var flow: Node3D
var library: RefCounted
var replaced := 0

func replace(path: String) -> Node3D:
	var target: Node3D = flow.get_node(path)
	target.get_child(0).hide()
	var model := Node3D.new()
	model.name = "FinishedFurniture"
	target.add_child(model)
	replaced += 1
	return model

func setup(owner_flow: Node3D, materials: RefCounted) -> void:
	flow = owner_flow
	library = materials
	meshes = FinishMesh.new()
	var wood: Material = library.surface("timber",Color(.65,.6,.48))
	var metal: Material = library.surface("metal",Color(.42,.47,.43))
	var linen: Material = library.surface("cloth",Color(.72,.69,.57))
	for entry in [["Court/Layout/Table",2.0],["Court/Layout/Bench",3.0]]:
		var table := replace(entry[0])
		meshes.add_box(table,Vector3(0,.46,0),Vector3(entry[1],.08,1),wood)
		for x in [-entry[1]*.42,entry[1]*.42]:
			for z in [-.36,.36]:
				meshes.add_box(table,Vector3(x,-.04,z),Vector3(.08,.9,.08),metal,.008)
		meshes.add_box(table,Vector3(0,.29,.35),Vector3(entry[1]-.15,.2,.06),wood)
	for name in ["Bench15","Bench16"]:
		var bench := replace(name)
		meshes.add_box(bench,Vector3(0,0,0),Vector3(.84,.12,1.85),wood)
		var side := -1.0 if name == "Bench15" else 1.0
		meshes.add_box(bench,Vector3(side*.37,.28,0),Vector3(.09,.62,1.85),wood)
		for x in [-.3,.3]:
			for z in [-.72,.72]:
				meshes.add_box(bench,Vector3(x,-.23,z),Vector3(.055,.42,.055),metal,.008)
	var cupboard := replace("Court/Layout/Cupboard")
	meshes.add_box(cupboard,Vector3.ZERO,Vector3(.38,1.96,.98),wood)
	for z in [-.24,.24]:
		meshes.add_box(cupboard,Vector3(.21,0,z),Vector3(.045,1.77,.43),wood,.012)
		meshes.add_box(cupboard,Vector3(.24,.08,z*.3),Vector3(.045,.15,.03),metal,.009)
	var chair := replace("Court/Layout/Seat")
	meshes.add_box(chair,Vector3(0,.2,0),Vector3(.74,.1,.74),wood)
	meshes.add_box(chair,Vector3(-.33,.49,0),Vector3(.07,.56,.74),wood)
	for x in [-.28,.28]:
		for z in [-.28,.28]:
			meshes.add_box(chair,Vector3(x,-.03,z),Vector3(.065,.5,.065),wood,.008)
	bed("Court/Layout/Bed",Vector3(2,.8,1.6),metal,linen)
	bed("Memories/Layout/AnnexBed",Vector3(2,.7,1.2),metal,linen)
	var curtains := Node3D.new()
	add_child(curtains)
	for z in [-20.51,-19.49]:
		var curtain := MeshInstance3D.new()
		curtain.mesh = folded_curtain(.24,.96)
		curtain.position = Vector3(-12.73,1.68,z)
		var mat := StandardMaterial3D.new()
		mat.albedo_texture = library.MAPS.cloth[0]
		mat.albedo_color = Color(.62,.58,.44)
		mat.roughness = .96
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		curtain.material_override = mat
		curtains.add_child(curtain)
	domestic_objects(wood,metal)
	pickups(metal)

func bed(path: String, size: Vector3, metal: Material, linen: Material) -> void:
	var model := replace(path)
	meshes.add_box(model,Vector3(0,-size.y*.2,0),Vector3(size.x,.14,size.z),metal)
	meshes.add_box(model,Vector3(0,size.y*.18,0),Vector3(size.x-.08,size.y*.58,size.z-.08),linen,.07)
	meshes.add_box(model,Vector3(-.25,size.y*.49,-size.z*.29),Vector3(.8,.15,.37),linen,.065)
	for x in [-size.x*.42,size.x*.42]:
		for z in [-size.z*.4,size.z*.4]:
			meshes.add_box(model,Vector3(x,-size.y*.34,z),Vector3(.055,size.y*.3,.055),metal,.008)
	# A restrained folded throw; geometry rather than a flat cuboid layer.
	var throw := MeshInstance3D.new()
	var cloth := PlaneMesh.new()
	cloth.size = Vector2(size.x-.12,size.z*.46)
	cloth.subdivide_width = 20
	cloth.subdivide_depth = 6
	var arrays := cloth.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	for index in vertices.size():
		vertices[index].y = sin(vertices[index].x*22)*.009 + sin(vertices[index].z*17)*.006
	arrays[Mesh.ARRAY_VERTEX] = vertices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
	throw.mesh = mesh
	throw.position = Vector3(0,size.y*.49,.12)
	throw.material_override = library.surface("cloth",Color(.34,.39,.31))
	model.add_child(throw)

func folded_curtain(width: float, height: float) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for x in 16:
		for y in 8:
			for corner in [Vector2(0,0),Vector2(1,0),Vector2(1,1),Vector2(0,0),Vector2(1,1),Vector2(0,1)]:
				var uv := Vector2((x+corner.x)/16,(y+corner.y)/8)
				surface.set_uv(uv)
				surface.set_normal(Vector3.RIGHT)
				surface.add_vertex(Vector3(sin(uv.x*TAU*4)*.012,-uv.y*height,(uv.x-.5)*width))
	return surface.commit()

func domestic_objects(wood: Material, metal: Material) -> void:
	var kit := Node3D.new()
	kit.set_script(Kit)
	add_child(kit)
	# Ordinary objects from established domestic use; never additional clue targets.
	kit.pipe(Vector3(-5.2,1.045,-18.7),Vector3(-5.2,1.14,-18.7),.055,metal)
	kit.box(Vector3(-5.35,1.045,-18.72),Vector3(.1,.02,.13),wood)
	kit.box(Vector3(-12.6,.33,-22.8),Vector3(.26,.06,.2),metal)
	for point in [Vector3(3,1.23,3.8),Vector3(-11,.7,-18.5)]:
		kit.box(point,Vector3(.86,.07,.32),wood)
		var floor_y := 0.0
		for dx in [-.32,.32]:
			kit.pipe(Vector3(point.x+dx,floor_y+.03,point.z+.07),Vector3(point.x+dx,point.y,point.z+.07),.018,metal)
	kit.flush()

func pickups(metal: Material) -> void:
	var brass: Material = library.solid(Color(.57,.43,.2),true)
	var insulator: Material = library.solid(Color(.12,.16,.14))
	for path in ["Court/Layout/key","Court/Layout/fuse","Court/Layout/link"]:
		var target: Node3D = flow.get_node(path)
		target.get_child(0).hide()
		var kit := Node3D.new()
		kit.name = "FinishedPickup"
		kit.set_script(Kit)
		target.add_child(kit)
		if path.ends_with("key"):
			kit.pipe(Vector3(-.04,0,0),Vector3(.02,0,0),.048,brass)
			kit.box(Vector3(.09,0,0),Vector3(.15,.022,.025),brass)
			kit.box(Vector3(.13,-.02,0),Vector3(.025,.04,.025),brass)
		elif path.ends_with("fuse"):
			kit.pipe(Vector3(-.1,0,0),Vector3(.1,0,0),.045,library.solid(Color(.54,.61,.58)))
			for x in [-.12,.12]:
				kit.pipe(Vector3(x-.025,0,0),Vector3(x+.025,0,0),.048,metal)
		else:
			kit.box(Vector3.ZERO,Vector3(.3,.025,.06),brass)
			for x in [-.14,.14]:
				kit.box(Vector3(x,0,0),Vector3(.06,.07,.16),insulator)
		kit.flush()
	var support := Node3D.new()
	support.set_script(Kit)
	add_child(support)
	# Render supports fit the existing collectible footprints and do not move targets.
	support.pipe(Vector3(-7.16,.92,-22),Vector3(-6.84,.92,-22),.14,library.surface("cloth",Color(.33,.37,.29)))
	support.pipe(Vector3(-8.2,.04,-20),Vector3(-8.2,1.1,-20),.012,metal)
	support.box(Vector3(-8.2,.035,-20),Vector3(.18,.05,.2),metal)
	support.flush()
