extends Node3D

# Render-only articulated coat. AI body, capsule, heading, hearing and timing stay
# with round.gd. No animation writes the actor's transform or state.
var actor: CharacterBody3D
var flow: Node3D
var torso: Node3D
var head: Node3D
var left_arm: Node3D
var right_arm: Node3D
var left_leg: Node3D
var right_leg: Node3D
var clock := 0.0
var pose_state := "dormant"
var material_library: RefCounted

func mesh_part(parent: Node3D, mesh: Mesh, point: Vector3, material: Material) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.mesh = mesh
	part.position = point
	part.material_override = material
	parent.add_child(part)
	return part

func capsule(parent: Node3D, point: Vector3, radius: float, height: float, mat: Material) -> MeshInstance3D:
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	mesh.radial_segments = 10
	mesh.rings = 3
	return mesh_part(parent,mesh,point,mat)

func pivot(parent: Node3D, point: Vector3) -> Node3D:
	var node := Node3D.new()
	node.position = point
	parent.add_child(node)
	return node

func setup(owner_flow: Node3D, library: RefCounted) -> void:
	flow = owner_flow
	material_library = library
	actor = flow.get_node("ThreatDirector/Round")
	# Keep legacy resources/nodes for compatibility; replace only their rendering.
	for name in ["Coat","Head","DirectingArm"]:
		actor.get_node(name).hide()
	reparent(actor)
	position = Vector3.ZERO
	var coat: ShaderMaterial = library.surface("cloth",Color(.3,.33,.29)).duplicate()
	coat.set_shader_parameter("local_projection",true)
	var seam: Material = library.solid(Color(.11,.13,.11))
	var skin: Material = library.solid(Color(.28,.27,.22))
	var void_face: Material = library.solid(Color(.035,.043,.039))
	torso = pivot(self,Vector3.ZERO)
	mesh_part(torso,tailored_coat(),Vector3.ZERO,coat)
	# Overlapping lapels and a narrow sealed front seam suggest an inspection coat.
	for side in [-1,1]:
		var lapel := BoxMesh.new()
		lapel.size = Vector3(.14,.38,.035)
		var part := mesh_part(torso,lapel,Vector3(side*.11,1.36,-.185),coat)
		part.rotation.z = side*.22
	for y in [.63,.83,1.03,1.23]:
		capsule(torso,Vector3(.018,y,-.226),.018,.037,seam).rotation.x = PI/2
	head = pivot(torso,Vector3(0,1.69,0))
	var skull := SphereMesh.new()
	skull.radius = .16
	skull.height = .37
	skull.radial_segments = 16
	skull.rings = 8
	mesh_part(head,skull,Vector3.ZERO,skin)
	var face := SphereMesh.new()
	face.radius = .14
	face.height = .28
	face.radial_segments = 12
	face.rings = 6
	var featureless := mesh_part(head,face,Vector3(0,0,-.09),void_face)
	featureless.scale.z = .5
	left_arm = pivot(torso,Vector3(-.29,1.43,0))
	right_arm = pivot(torso,Vector3(.29,1.43,0))
	for arm in [left_arm,right_arm]:
		capsule(arm,Vector3(0,-.18,0),.09,.4,coat)
		capsule(arm,Vector3(0,-.47,-.035),.068,.32,coat)
		capsule(arm,Vector3(0,-.66,-.035),.052,.17,skin)
	# Four subtly separated fingers on the directing hand, no new weapon.
	for x in [-.034,-.012,.012,.034]:
		capsule(right_arm,Vector3(x,-.77,-.035),.009,.095,skin)
	left_leg = pivot(self,Vector3(-.12,.51,.015))
	right_leg = pivot(self,Vector3(.12,.51,.015))
	for leg in [left_leg,right_leg]:
		capsule(leg,Vector3(0,-.21,0),.075,.45,seam)
		var boot := BoxMesh.new()
		boot.size = Vector3(.15,.12,.29)
		mesh_part(leg,boot,Vector3(0,-.4,-.065),seam)
	right_arm.rotation.x = 1.15

func tailored_coat() -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rings := [[.34,.35,.22],[.66,.32,.2],[1.08,.265,.17],[1.43,.3,.17],[1.52,.19,.14]]
	for ring_index in range(rings.size()-1):
		for segment in 24:
			for pair in [[0,0],[1,0],[1,1],[0,0],[1,1],[0,1]]:
				var row: int = ring_index+pair[1]
				var angle: float = (segment+pair[0])*TAU/24
				var ripple := 1.0 + .025*sin(angle*8)
				var ring: Array = rings[row]
				surface.set_normal(Vector3(sin(angle),.06,cos(angle)).normalized())
				surface.set_uv(Vector2(angle/TAU,float(row)/4))
				surface.add_vertex(Vector3(sin(angle)*ring[1]*ripple,ring[0],cos(angle)*ring[2]*ripple))
	return surface.commit()

func _process(delta: float) -> void:
	if actor == null or not actor.visible or flow.player.locked:
		return
	clock += delta
	pose_state = "attack_warning" if actor.windup > 0 else actor.state
	var reduced: bool = flow.get_node("Atmosphere/Mix").reduced_effects
	var moving := Vector2(actor.velocity.x,actor.velocity.z).length() > .1
	var stride := sin(clock*(11 if actor.state == "pursuing" else 6)) if moving else 0.0
	left_leg.rotation.x = stride*.24
	right_leg.rotation.x = -stride*.24
	torso.position.y = absf(stride)*.012 if not reduced else 0
	torso.rotation.z = sin(clock*.7)*.006 if not reduced else 0
	var reach := 1.15
	var left := .08
	var turn := 0.0
	if actor.state == "searching":
		reach = .75
		turn = sin(clock*.75)*.32
	elif actor.state == "investigating":
		reach = 1.0
		turn = .12
	elif actor.state == "pursuing":
		reach = 1.35
		left = .32-stride*.12
	elif actor.state in ["lost","cooldown"]:
		reach = .45
	if actor.windup > 0:
		reach = 1.57
		left = 1.25
	var blend := 1-exp(-delta*7)
	right_arm.rotation.x = lerpf(right_arm.rotation.x,reach,blend)
	left_arm.rotation.x = lerpf(left_arm.rotation.x,left,blend)
	head.rotation.y = lerpf(head.rotation.y,turn,blend)
