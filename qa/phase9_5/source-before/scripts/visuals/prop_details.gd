extends Node3D

const Kit = preload("res://scripts/visuals/prop_kit.gd")
var flow: Node3D

func setup(owner_flow: Node3D, library: RefCounted) -> void:
	flow = owner_flow
	var wood: Material = library.surface("timber",Color(.64,.6,.49))
	var metal: Material = library.surface("metal",Color(.5,.54,.5))
	var dark: Material = library.solid(Color(.055,.07,.063))
	var ivory: Material = library.solid(Color(.68,.66,.54))
	var brass: Material = library.solid(Color(.46,.37,.2),true)
	var kit := Node3D.new()
	kit.set_script(Kit)
	add_child(kit)
	# Frames are visual children of the evidence, never replacements for its target.
	for entry in [["Memories/Layout/staff",.8,.6],["Memories/Layout/annex",.8,.5],["Court/Layout/photo",.8,.5]]:
		var target: Node3D = flow.get_node(entry[0])
		var frame := Node3D.new()
		frame.set_script(Kit)
		frame.rotation.y = PI
		target.add_child(frame)
		for side in [-1,1]:
			frame.box(Vector3(side*(entry[1]/2+.025),0,.075),Vector3(.045,entry[2]+.08,.04),wood)
			frame.box(Vector3(0,side*(entry[2]/2+.025),.075),Vector3(entry[1]+.08,.045,.04),wood)
		frame.flush()
	# Recorder supports sit behind existing lower-room evidence/ray bodies.
	for x in [-2,2]:
		kit.box(Vector3(x,-1.18,-39.1),Vector3(.95,.08,.52),metal)
		for dx in [-.38,.38]:
			kit.pipe(Vector3(x+dx,-2,-39.18),Vector3(x+dx,-1.2,-39.18),.022,metal)
	# Rear support must not cross the newly printed front of the acceptance card.
	kit.pipe(Vector3(6,.03,-19.3),Vector3(6,1.2,-19.3),.022,metal)
	kit.box(Vector3(6,.035,-19.3),Vector3(.45,.07,.3),metal)
	# Generator front: restrained ventilation and a mechanical gauge, no new puzzle.
	for y in [-1.55,-1.42,-1.29,-1.16,-1.03]:
		kit.box(Vector3(-.42,y,-38.2),Vector3(.72,.045,.06),dark)
	kit.box(Vector3(.4,-.6,-38.19),Vector3(.62,.56,.06),metal)
	kit.pipe(Vector3(.4,-.53,-38.14),Vector3(.4,-.53,-38.1),.14,dark)
	kit.pipe(Vector3(.4,-.53,-38.095),Vector3(.4,-.53,-38.085),.115,ivory)
	kit.box(Vector3(.4,-.53,-38.07),Vector3(.012,.17,.008),dark,Vector3(0,0,-.6))
	kit.label("SERVICE",Vector3(.4,-.82,-38.08),Vector3.ZERO,.0017)
	kit.flush()
	# Decorative door panels and hardware inherit the existing animated body.
	var door := Node3D.new()
	door.set_script(Kit)
	flow.door.add_child(door)
	for x in [.62,1.63]:
		for y in [.75,1.9]:
			door.box(Vector3(x,y,.105),Vector3(.82,.88,.03),wood)
	door.box(Vector3(1.125,.25,.12),Vector3(1.85,.28,.025),metal)
	door.flush()
	# Replace only the torch pickup mesh; ray/collision/collection still use TorchPickup.
	flow.get_node("TorchPickup/Model").hide()
	var torch_kit := Node3D.new()
	torch_kit.set_script(Kit)
	flow.get_node("TorchPickup").add_child(torch_kit)
	torch_kit.pipe(Vector3(-.18,0,0),Vector3(.14,0,0),.07,brass)
	torch_kit.pipe(Vector3(.12,0,0),Vector3(.2,0,0),.105,dark)
	torch_kit.pipe(Vector3(.201,0,0),Vector3(.21,0,0),.084,ivory)
	torch_kit.box(Vector3(-.06,.09,0),Vector3(.13,.025,.025),metal)
	torch_kit.flush()
	# Original pot location and colour remain; a rim and soil make its shape legible.
	var pot: Node3D = flow.get_node("Memories/Layout/RedPot")
	pot.get_child(0).hide()
	var pot_kit := Node3D.new()
	pot_kit.set_script(Kit)
	pot.add_child(pot_kit)
	pot_kit.pipe(Vector3(0,-.15,0),Vector3(0,.15,0),.145,library.solid(Color(.37,.17,.1)))
	pot_kit.pipe(Vector3(0,.12,0),Vector3(0,.16,0),.162,library.solid(Color(.4,.2,.12)))
	pot_kit.pipe(Vector3(0,.161,0),Vector3(0,.164,0),.133,dark)
	pot_kit.flush()
