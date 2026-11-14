extends Node3D

const ITEM = preload("res://scripts/interaction/evidence.gd")
const HAZARD = preload("res://scripts/memory/hazard.gd")

func block(id: String, point: Vector3, size: Vector3, color: Color, caption: String = "") -> Node3D:
	var body := StaticBody3D.new()
	body.name = id
	body.position = point
	if caption != "":
		body.set_script(ITEM)
		body.evidence_id = id
		body.caption = caption
		body.add_to_group("memory")
		if id in ["sweep", "brace", "log", "cutoff"]:
			body.collision_layer = 2 # Ray target, not an invisible movement obstacle.
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	box.material = material
	mesh.mesh = box
	body.add_child(mesh)
	var shape := CollisionShape3D.new()
	var collider := BoxShape3D.new()
	collider.size = size
	shape.shape = collider
	shape.name = "Shape"
	body.add_child(shape)
	add_child(body)
	return body

func sign_text(text: String, point: Vector3) -> void:
	var label := Label3D.new()
	label.text = text
	label.position = point
	label.font_size = 24
	label.pixel_size = 0.008
	add_child(label)

func hazard(id: String, point: Vector3, warning: String) -> void:
	var zone := Area3D.new()
	zone.name = id
	zone.set_script(HAZARD)
	zone.hazard_id = id
	zone.memory = get_parent()
	zone.position = point
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(0.9, 2, 0.9)
	shape.shape = box
	zone.add_child(shape)
	add_child(zone)
	var marker := block(id + "Marker", point - Vector3(0,0.94,0), Vector3(.85,.06,.85), Color("b48b41"))
	marker.collision_layer = 0
	sign_text(warning, point + Vector3(0,1,0))

func build() -> void:
	var dark := Color("273c3c")
	block("AnnexFloor", Vector3(-11,-.15,-20.5), Vector3(4,.3,7), dark)
	block("AnnexBack", Vector3(-13,1.5,-20.5), Vector3(.2,3,7), dark)
	for z in [-17,-24]:
		block("AnnexEnd" + str(z), Vector3(-11,1.5,z), Vector3(4,3,.2), dark)
	for z in [-18,-23]:
		block("RearFrame" + str(z), Vector3(-9,1.5,z), Vector3(.2,3,2), dark)
	block("AnnexBed", Vector3(-11,.35,-22.5), Vector3(2,.7,1.2), Color("584b39"))
	block("LowWindow", Vector3(-12.85,1.3,-20), Vector3(.05,.6,.7), Color("809797"))
	block("RedPot", Vector3(-12.5,.9,-20), Vector3(.3,.3,.3), Color("a54932"))
	block("annex", Vector3(-11,1,-18.5), Vector3(.8,.5,.1), Color.BEIGE, "101A sill photograph / compare drawing")
	block("receipts", Vector3(-11,.8,-22), Vector3(.6,.1,.4), Color.BEIGE, "Storage rent receipts")
	block("walker", Vector3(-7.8,.6,-21), Vector3(.6,1.2,.5), Color("4d5153"), "Mina's walker / compare dark strokes")
	get_node("walker").get_child(0).hide()
	for x in [-8.0, -7.6]:
		var upright := block("WalkerLeg" + str(x), Vector3(x,.6,-21), Vector3(.06,1.2,.06), Color("30373a"))
		upright.collision_layer = 0
	var rail := block("WalkerGrip", Vector3(-7.8,1.16,-21), Vector3(.46,.06,.06), Color("30373a"))
	rail.collision_layer = 0
	block("staff", Vector3(3,1.6,3.8), Vector3(.8,.6,.1), Color("547d96"), "Reception staff photograph / blue apron")
	block("log", Vector3(6,1.2,-19.4), Vector3(.8,.6,.1), Color.BEIGE, "Acceptance card and dated bypass tag")
	block("archive", Vector3(2,-.5,-39), Vector3(.8,1,.4), Color("425b62"), "Local recorder / channel diagram")
	block("trace", Vector3(-2,-.5,-39), Vector3(.7,.7,.2), Color.BEIGE, "Original occupied-call relay trace")
	block("replay", Vector3(1,1.6,-16), Vector3(.5,.6,.2), dark, "Intercom replay / historical clock")
	block("brace", Vector3(6,1,-18), Vector3(.4,.4,.4), dark, "Brace loose shelf")
	block("cutoff", Vector3(-3,-.6,-34), Vector3(.4,.6,.3), dark, "Isolate damaged lamp spur")
	block("Shelf", Vector3(7,2.5,-18.7), Vector3(1.5,.2,.7), Color("74634b"))
	get_node("Shelf").collision_layer = 0
	hazard("glass", Vector3(2.9,1,-22.7), "GLASS / slow footing\nClear from the side or walk around")
	block("sweep", Vector3(3,1.1,-22), Vector3(.3,.3,.3), dark, "Clear glass from safe edge")
	hazard("shelf", Vector3(6.8,1,-18.8), "LOOSE SHELF / brace before approaching")
	hazard("wire", Vector3(-2.8,-1,-37), "DAMAGED LIVE LAMP SPUR\nIsolate at ramp / use middle aisle")
	var light := OmniLight3D.new()
	light.position = Vector3(-11,2.5,-20)
	light.omni_range = 6
	light.light_energy = 1.3
	add_child(light)
	var lantern := block("ClearanceBatteryLantern", Vector3(-12.5,.3,-22), Vector3(.25,.4,.25), Color("d0bb79"))
	lantern.collision_layer = 0
	sign_text("101A / FORMER CARETAKER ANNEX", Vector3(-11,2.4,-23.8))
	var tag := block("RetrievalTag", Vector3(-9.15,1.7,-21.6), Vector3(.12,.35,.5), Color.BEIGE)
	tag.collision_layer = 0
	tag.visible = false
