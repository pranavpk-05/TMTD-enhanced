extends Node3D

const STORY = preload("res://scripts/story/six_evidence.gd")
var flow: Node
var prints: Dictionary = {}

func setup(owner_flow: Node) -> void:
	flow = owner_flow
	for entry in [["Court/Layout/photo", "mathew", "ALBUM / July 2008"], ["Court/Layout/sealed", "mishal", "OCCUPIED / Mishal"], ["Court/Layout/warning", "pranav", "SERVICE / inspection"], ["Memories/Layout/staff", "zia", "SECURITY / retained copy"], ["Memories/Layout/annex", "sheethal", "ARCHIVE / keep the originals"], ["Memories/Layout/trace", "pranav", "CONTACT / frame 03"], ["Memories/Layout/archive", "sheethal", "NEGATIVE SLEEVE / recovered"]]:
		var target := flow.get_node_or_null(entry[0])
		if target == null:
			continue
		var mount := Node3D.new()
		mount.name = "SixPhotograph"
		target.add_child(mount)
		mount.position = Vector3(.32,.22,-.13)
		var paper := MeshInstance3D.new()
		var backing := BoxMesh.new()
		backing.size = Vector3(.29,.39,.012)
		paper.mesh = backing
		var stock := StandardMaterial3D.new()
		stock.albedo_color = Color(.72,.65,.48) if entry[1] == "mathew" else Color(.8,.79,.72)
		paper.material_override = stock
		mount.add_child(paper)
		# Paper-only wear leaves the supplied face texture intact.
		var crease := MeshInstance3D.new()
		var line := BoxMesh.new()
		line.size = Vector3(.002,.37,.001)
		crease.mesh = line
		crease.position = Vector3(-.11,0,-.008)
		crease.rotation.z = .07
		crease.material_override = stock
		paper.add_child(crease)
		if entry[0].ends_with("archive"):
			stock.albedo_color = Color(.12,.08,.045)
			for side in [-1,1]:
				for row in 7:
					var hole := MeshInstance3D.new()
					var cut := BoxMesh.new()
					cut.size = Vector3(.012,.018,.002)
					hole.mesh = cut
					hole.position = Vector3(side*.135,-.14+row*.045,-.009)
					paper.add_child(hole)
		if entry[0].ends_with("trace"):
			backing.size.x = .46
			for index in 3:
				var contact := MeshInstance3D.new()
				var frame := QuadMesh.new()
				frame.size = Vector2(.09,.12)
				contact.mesh = frame
				contact.position = Vector3(-.15+index*.15,-.09,-.012)
				var emulsion := StandardMaterial3D.new()
				emulsion.albedo_texture = STORY.PORTRAITS[["mathew","pranav","zia"][index]]
				emulsion.cull_mode = BaseMaterial3D.CULL_DISABLED
				contact.material_override = emulsion
				paper.add_child(contact)
		var print := MeshInstance3D.new()
		print.name = "Portrait"
		var quad := QuadMesh.new()
		quad.size = Vector2(.24,.30)
		print.mesh = quad
		print.position = Vector3(0,.025,-.009)
		var mat := StandardMaterial3D.new()
		mat.albedo_texture = STORY.PORTRAITS[entry[1]]
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		mat.roughness = .9
		print.material_override = mat
		mount.add_child(print)
		var caption := Label3D.new()
		caption.text = entry[2]
		caption.font_size = 16
		caption.pixel_size = .0015
		caption.position = Vector3(0,-.155,-.018)
		caption.rotation.y = PI
		mount.add_child(caption)
		prints[entry[0]] = mount
	flow.hud.inspection_closed.connect(refresh)
	refresh()

func refresh() -> void:
	var state: Dictionary = flow.get_node("Memories").state
	for path in prints:
		var mount: Node3D = prints[path]
		var portrait: MeshInstance3D = mount.get_node("Portrait")
		if path == "Court/Layout/photo":
			portrait.position.x = .025 if state.get("six_note", false) else 0.0
			portrait.rotation.z = -.12 if state.get("six_note", false) else 0.0
		if path == "Court/Layout/sealed":
			portrait.visible = not state.get("six_trace", false)
		if path == "Memories/Layout/annex" and state.get("six_negatives", false) and not mount.has_node("Imprint"):
			var figure := MeshInstance3D.new()
			figure.name = "Imprint"
			var shape := CapsuleMesh.new()
			shape.radius = .019
			shape.height = .12
			figure.mesh = shape
			figure.position = Vector3(.085,.04,-.025)
			var ink := StandardMaterial3D.new()
			ink.albedo_color = Color(.025,.025,.03)
			figure.material_override = ink
			mount.add_child(figure)
