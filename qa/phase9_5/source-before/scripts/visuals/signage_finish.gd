extends Node3D

const FinishMesh = preload("res://scripts/visuals/finish_mesh.gd")
var meshes: RefCounted
var flow: Node3D
var plaques := 0
var documents := 0

func setup(owner_flow: Node3D, library: RefCounted) -> void:
	flow = owner_flow
	meshes = FinishMesh.new()
	var enamel: Material = library.solid(Color(.095,.14,.12))
	var entries := [
		["Number25",Vector3(1.38,1.82,-8),-PI/2,Vector2(.62,.3)],
		["Number26",Vector3(1.38,1.82,-12),-PI/2,Vector2(.62,.3)],
		["DeskSign",Vector3(2.9,2,-4.82),0,Vector2(1.3,.48)],
		["Court/Layout/A",Vector3(-1.87,2.1,-18),PI/2,Vector2(.92,.35)],
		["Court/Layout/B",Vector3(1.87,2.1,-18),-PI/2,Vector2(.92,.35)],
		["Court/Layout/C",Vector3(0,2.65,-24.78),0,Vector2(1.45,.42)],
		["Court/Layout/D",Vector3(0,.45,-40.79),0,Vector2(1.5,.4)],
		["Court/Layout/E",Vector3(-5.5,2.4,-27.55),0,Vector2(1.8,.4)],
		["Court/Layout/P",Vector3(-6,1.65,-18.5),PI,Vector2(.85,.19)]]
	# The inherited short corridor once duplicated 101 and called 103 SERVICE.
	# Actual 101/102 doors are at the junction; 103's existing interaction says sealed.
	flow.get_node("Number25").text = "RESIDENTIAL\nCLOSED"
	flow.get_node("Number26").text = "103\nSEALED"
	for entry in entries:
		mount(flow.get_node(entry[0]),entry[1],entry[2],entry[3],enamel)
	for child in flow.get_node("ThreatDirector").get_children():
		if child is Label3D:
			mount(child,child.global_position,child.global_rotation.y,Vector2(1.35,.48),enamel)
	printed("Memories/Layout/log","ACCEPTANCE / INSPECTION\n17 JUL 2008\nINTERLOCK INTACT\nNO MODIFICATIONS\nIssued: 19 JUL 2008\n\nBYPASS AUTHORIZATION\n16 JUL 2008 / D.V.",Vector3(0,0,-.064),0,.00135,true)
	printed("Memories/Layout/trace","OCCUPIED-CALL RELAY\n18 JUL 2008 / 05:54\n\nOCCUPIED ACTIVE\nRETURN SELECTED\nWEST LATCH CLOSED",Vector3(0,0,.114),0,.00135)
	printed("Memories/Layout/receipts","RENT / Y. SHAIKH\nSTORAGE\nDomestic delivery: 101A",Vector3(0,.057,0),-PI/2,.00115)
	printed("Court/Layout/note","Spare WEST SERVICE key\nin the cupboard.\nService link on my tool shelf.\nMina",Vector3(0,.047,0),-PI/2,.001)
	printed("Memories/Layout/RetrievalTag","101A\nOCCUPIED HOME",Vector3(.066,0,0),0,.001)

func mount(label: Label3D, point: Vector3, turn: float, size: Vector2, material: Material) -> void:
	var anchor := Node3D.new()
	anchor.position = point
	anchor.rotation.y = turn
	add_child(anchor)
	meshes.add_box(anchor,Vector3.ZERO,Vector3(size.x,size.y,.025),material,.012)
	label.global_transform = Transform3D(anchor.global_basis,anchor.global_position+anchor.global_basis.z*.02)
	label.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	label.font_size = 28
	var longest := 1
	for line in label.text.split("\n"):
		longest = maxi(longest,line.length())
	label.pixel_size = minf(.0042,size.x*.82/(longest*14.0))
	label.modulate = Color(.85,.82,.67)
	label.outline_size = 1
	label.visibility_range_end = 15
	plaques += 1

func printed(path: String, text: String, point: Vector3, turn: float, pixel: float, reverse := false) -> void:
	var target: Node3D = flow.get_node(path)
	var ink := Label3D.new()
	ink.name = "PrintedEvidenceText"
	ink.text = text
	ink.position = point
	ink.rotation.x = turn
	if reverse:
		ink.rotation.y = PI
	if path.ends_with("RetrievalTag"):
		ink.rotation.y = PI/2
	ink.font_size = 20
	ink.pixel_size = pixel
	ink.modulate = Color(.16,.17,.14)
	ink.outline_size = 0
	ink.visibility_range_end = 6
	target.add_child(ink)
	documents += 1
