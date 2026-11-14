extends Node3D

const Kit = preload("res://scripts/visuals/prop_kit.gd")
var library: RefCounted
var rooms: Dictionary = {}
var geometry_count := 0
var service_emission_materials: Array[StandardMaterial3D] = []

func room(id: String) -> Node3D:
	var kit := Node3D.new()
	kit.set_script(Kit)
	kit.name = id
	add_child(kit)
	rooms[id] = kit
	return kit

func build(materials: RefCounted) -> void:
	library = materials
	var wood: Material = library.surface("timber",Color(.76,.7,.58))
	var metal: Material = library.surface("metal",Color(.45,.5,.45))
	var green: Material = library.solid(Color(.15,.21,.18))
	var brass: Material = library.surface("metal",Color(.8,.63,.26))
	var paper: Material = library.solid(Color(.63,.6,.46))
	var linen: Material = library.surface("cloth",Color(.8,.77,.65))
	var lamp: Material = library.solid(Color(.76,.8,.69),false,true)
	var r = room("Reception")
	# Every added piece remains inside existing furniture/wall footprints.
	for x in [-1.7,-1.15,-.6,-.05,.5,1.05,1.6]:
		r.box(Vector3(x,.51,-1.035),Vector3(.48,.82,.045),wood)
	for x in [-4.85,4.85]:
		r.box(Vector3(x,.12,0),Vector3(.08,.2,9.7),wood)
		r.box(Vector3(x,2.96,0),Vector3(.08,.12,9.7),paper)
		r.pipe(Vector3(x,2.8,-4.6),Vector3(x,2.8,4.6),.018,metal)
	r.box(Vector3(4.77,1.65,-1),Vector3(.12,1.15,.8),green)
	for z in [-1.27,-1,-.73]:
		for y in [1.4,1.8]:
			r.box(Vector3(4.69,y,z),Vector3(.025,.04,.09),brass)
	r.box(Vector3(-.65,1.13,-1.45),Vector3(.15,.12,.15),metal)
	r.box(Vector3(-.65,1.25,-1.45),Vector3(.07,.15,.07),wood)
	r.box(Vector3(-1.5,1.11,-1.45),Vector3(.35,.04,.25),paper)
	# Frame the actual register; keep its ray target and text clear.
	for z in [-1.65,-.35]:
		r.box(Vector3(-4.73,1.65,z),Vector3(.04,1.15,.045),wood)
	for y in [1.1,2.2]:
		r.box(Vector3(-4.73,y,-1),Vector3(.04,.045,1.35),wood)
	fixture(r,Vector3(0,3.05,0),metal,lamp)
	fixture(r,Vector3(0,3.05,-3),metal,lamp)

	r = room("Corridor")
	for x in [-1.44,1.44]:
		r.box(Vector3(x,.1,-11),Vector3(.035,.18,11.6),green)
		r.pipe(Vector3(x,2.82,-5.3),Vector3(x,2.82,-16.8),.018,metal)
		for z in [-7,-10,-13,-16]:
			r.box(Vector3(x,2.82,z),Vector3(.05,.12,.06),metal)
	for z in [-8,-12]:
		for dz in [-.55,.55]:
			r.box(Vector3(1.42,1.2,z+dz),Vector3(.04,2.4,.06),wood)
		r.box(Vector3(1.42,2.4,z),Vector3(.04,.08,1.18),wood)
		r.box(Vector3(1.4,.28,z),Vector3(.035,.3,.88),metal)
		r.box(Vector3(1.36,1.05,z-.32),Vector3(.07,.04,.15),brass)
	for z in [-9,-14]:
		fixture(r,Vector3(0,3.05,z),metal,lamp)

	r = room("Apartment")
	for x in [-8.1,-5.9]:
		r.pipe(Vector3(x,.1,-22.7),Vector3(x,.95,-22.7),.028,metal)
		r.pipe(Vector3(x,.7,-22.7),Vector3(x,.7,-21.4),.024,metal)
	r.box(Vector3(-6,1.025,-18.4),Vector3(2.07,.06,1.1),wood)
	r.box(Vector3(-8.5,2.15,-23.3),Vector3(.7,.65,.08),green)
	for z in [-23.3,-18.2]:
		r.box(Vector3(-8.86,.1,z),Vector3(.04,.18,1.2),wood)
	fixture(r,Vector3(-5,2.94,-20),metal,lamp)
	# Walker rails are unchanged; add only modest wheel/end-cap detail.
	for x in [-8,-7.6]:
		r.pipe(Vector3(x,.08,-21),Vector3(x,.18,-21),.075,metal)

	r = room("Maintenance")
	for x in [3,7]:
		r.box(Vector3(x,1.03,-21),Vector3(.04,.08,1.05),metal)
	for x in [4.1,5.9]:
		r.box(Vector3(x,.96,-21),Vector3(.28,.08,.4),wood)
	for x in [4.4,4.7,5.7]:
		r.pipe(Vector3(x,1.1,-21.1),Vector3(x,1.22,-21.1),.045,metal)
	for z in [-17.5,-23.5]:
		r.box(Vector3(7.82,1.3,z),Vector3(.06,2.4,.1),metal)
		r.pipe(Vector3(7.78,2.66,z),Vector3(2.3,2.66,z),.025,metal)
	r.box(Vector3(7.78,1.6,-21),Vector3(.15,.8,.6),green)
	fixture(r,Vector3(5,2.94,-20),metal,lamp)

	r = room("JunctionAndRamp")
	fixture(r,Vector3(0,2.94,-22),metal,lamp)
	for x in [-1.85,1.85]:
		r.pipe(Vector3(x,2.8,-18),Vector3(x,2.8,-24),.027,metal)
		r.pipe(Vector3(x,.95,-25),Vector3(x,-1.05,-33),.035,brass)
		for z in [-26,-29,-32]:
			r.box(Vector3(x,1.2-(abs(z)-25)*.25,z),Vector3(.08,.22,.08),metal)
		r.pipe(Vector3(x,2,-25),Vector3(x,0,-33),.025,metal)
	fixture(r,Vector3(0,1.8,-29),metal,lamp)
	# No new stairs or gates: existing ramp/clearance remain the playable route.

	r = room("Generator")
	for x in [-.8,-.6,-.4,.4,.6,.8]:
		r.box(Vector3(x,-.9,-38.35),Vector3(.06,.75,.08),metal)
	r.box(Vector3(0,-.48,-39),Vector3(1.65,.1,1.08),green)
	for x in [-3.8,3.8]:
		r.pipe(Vector3(x,.75,-33.5),Vector3(x,.75,-40.6),.055,metal)
		for z in [-34,-37,-40]:
			r.box(Vector3(x,.75,z),Vector3(.15,.22,.12),metal)
	r.pipe(Vector3(.7,-.5,-39.5),Vector3(.7,.9,-39.5),.075,metal)
	r.pipe(Vector3(.7,.9,-39.5),Vector3(3.75,.9,-39.5),.075,metal)
	var service_lamp: StandardMaterial3D = lamp.duplicate()
	service_lamp.emission_energy_multiplier = 0
	service_emission_materials.append(service_lamp)
	fixture(r,Vector3(0,.94,-37),metal,service_lamp)

	r = room("Annex")
	r.box(Vector3(-11,3.08,-20.5),Vector3(3.85,.12,6.8),library.surface("plaster",Color(.62,.66,.64)))
	r.pipe(Vector3(-12.72,1.76,-20.7),Vector3(-12.72,1.76,-19.3),.018,metal)
	r.box(Vector3(-12.64,.7,-23.2),Vector3(.35,.08,.6),metal)
	r.pipe(Vector3(-12.64,.76,-23.2),Vector3(-12.64,.8,-23.2),.12,metal)
	r.box(Vector3(-12.7,.1,-21.6),Vector3(.04,.18,1.2),wood)
	# Pots are a canon anchor, never moved or used to add a new clue.
	r.pipe(Vector3(-12.5,1.06,-20),Vector3(-12.5,1.11,-20),.18,library.solid(Color(.34,.17,.1)))
	fixture(r,Vector3(-11,2.85,-20),metal,lamp)

	r = room("WestApproach")
	for x in [-8.85,-3.15]:
		r.box(Vector3(x,.12,-26),Vector3(.04,.2,3.6),green)
	fixture(r,Vector3(-5.5,2.94,-26),metal,lamp)
	for kit in rooms.values():
		geometry_count += kit.instance_total
		kit.flush()

func fixture(kit: Node3D, point: Vector3, metal: Material, lamp: Material) -> void:
	kit.box(point,Vector3(1.18,.1,.28),metal)
	for z in [-.075,.075]:
		kit.pipe(point+Vector3(-.5,-.065,z),point+Vector3(.5,-.065,z),.026,lamp)
