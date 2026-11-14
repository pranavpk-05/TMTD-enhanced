extends Node3D

const FAMILY = preload("res://assets/art/family_2007.png")
const STAFF = preload("res://assets/art/staff_2008.png")
const DRAWING = preload("res://assets/ui/tara_drawing.svg")
var flow: Node3D
var photo_count := 0

func setup(owner_flow: Node3D) -> void:
	flow = owner_flow
	for pair in [["Court/Layout/photo",FAMILY,.5],["Memories/Layout/annex",FAMILY,.5],["Memories/Layout/staff",STAFF,.6]]:
		var target: Node3D = flow.get_node(pair[0])
		var print := MeshInstance3D.new()
		print.name = "EvidencePhotograph"
		var quad := QuadMesh.new()
		quad.size = Vector2((pair[2]-.06)*4/3,pair[2]-.06)
		print.mesh = quad
		# All three existing approach points are on the negative-Z side of the print.
		print.position.z = -.081
		print.rotation.y = PI
		var mat := StandardMaterial3D.new()
		mat.albedo_texture = pair[1]
		mat.roughness = .86
		mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
		print.material_override = mat
		target.add_child(print)
		var paper := StandardMaterial3D.new()
		paper.albedo_color = Color(.72,.69,.58)
		paper.roughness = .95
		target.get_child(0).material_override = paper
		if pair[0] == "Court/Layout/photo":
			# Clear the real table top without moving the original interaction body.
			for child in target.get_children():
				if child is Node3D and not child is CollisionShape3D:
					child.position.y += .06
		photo_count += 1
	# Existing flow receives the activated signal first and opens its normal text.
	flow.interactor.activated.connect(show_photo)
	flow.hud.inspection_closed.connect(restore_drawing)

func show_photo(target: Node) -> void:
	if flow.hud.modal != "court":
		return
	var id: Variant = target.get("evidence_id")
	if id in ["staff","annex","photo"]:
		flow.hud.picture.texture = STAFF if id == "staff" else FAMILY
		flow.hud.picture.show()

func restore_drawing() -> void:
	flow.hud.picture.texture = DRAWING
