extends Node3D
## Original articulated render actor. Root motion remains with the horror director.
## AnimationTree owns limb/cloth pose; HeadLook owns gaze on a separate pivot.
signal foot_contact(point: Vector3)
static var mesh_cache: Dictionary = {}
var head: Node3D
var tree: AnimationTree
var playback: AnimationNodeStateMachinePlayback
var animation: AnimationPlayer
var feet: Array[Node3D] = []
var last_clock: float = 0
var mode: String = "Idle"
var mirror_left: float = 0
var imitation_count: int = 0
var contact_count: int = 0
var triangle_count: int = 0
var gaze_yaw: float = 0

func pivot(parent: Node3D, id: String, point: Vector3) -> Node3D:
	var node := Node3D.new()
	node.name = id
	node.position = point
	parent.add_child(node)
	return node

func part(parent: Node3D, id: String, mesh: Mesh, point: Vector3, material: Material) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	node.name = id
	node.mesh = mesh
	node.position = point
	node.material_override = material
	parent.add_child(node)
	for index in mesh.get_surface_count(): triangle_count += int(mesh.surface_get_arrays(index)[Mesh.ARRAY_VERTEX].size()/3)
	return node

func loft(key: String, rings: Array, segments: int = 24, sculpt_head: bool = false) -> ArrayMesh:
	if mesh_cache.has(key): return mesh_cache[key]
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_smooth_group(0)
	var ascending: bool = rings[-1][0] > rings[0][0]
	var corners: Array = [[0,0],[1,0],[1,1],[0,0],[1,1],[0,1]] if ascending else [[0,0],[1,1],[1,0],[0,0],[0,1],[1,1]]
	for row in range(rings.size()-1):
		for column in range(segments):
			for pair in corners:
				var ring: Array = rings[row+pair[1]]
				var u: float = float(column+pair[0])/segments
				var angle: float = (u-.5)*TAU
				var y: float = ring[0]
				var x: float = sin(angle)*ring[1]
				var z: float = -cos(angle)*ring[2]+ring[3]
				if sculpt_head:
					var front: float = exp(-pow(angle/.7,4))
					z -= .043*exp(-pow(angle/.15,2)-pow((y-.005)/.042,2))
					z += .012*exp(-pow((absf(x)-.047)/.022,2)-pow((y-.041)/.016,2))*front
					z -= .007*exp(-pow((absf(x)-.047)/.035,2)-pow((y-.066)/.013,2))*front
					z -= .005*exp(-pow(angle/.30,2)-pow((y+.063)/.012,2))
				else:
					# Cloth folds remain geometry, not a moving world-space texture.
					z += sin(angle*7+y*19)*.002
				surface.set_uv(Vector2(u,1.0-(y+.15)/.35) if sculpt_head else Vector2(u,float(row+pair[1])/(rings.size()-1)))
				surface.add_vertex(Vector3(x,y,z))
	for end in [0,rings.size()-1]:
		var ring: Array = rings[end]
		for column in range(segments):
			var angles: Array = [column+1,column] if (end == 0) == ascending else [column,column+1]
			surface.set_uv(Vector2(.5,0 if end else 1))
			surface.add_vertex(Vector3(0,ring[0],ring[3]))
			for value in angles:
				var angle: float = (float(value)/segments-.5)*TAU
				surface.set_uv(Vector2(float(value)/segments,0 if end else 1))
				surface.add_vertex(Vector3(sin(angle)*ring[1],ring[0],-cos(angle)*ring[2]+ring[3]))
	surface.generate_normals()
	var mesh := surface.commit()
	mesh_cache[key] = mesh
	return mesh

func hand_mesh(side: int) -> ArrayMesh:
	var key := "hand%d" % side
	if mesh_cache.has(key): return mesh_cache[key]
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var palm := loft("palm",[[.015,.028,.017,0],[-.02,.038,.020,0],[-.09,.035,.018,-.004],[-.12,.028,.015,-.007]],16)
	surface.append_from(palm,0,Transform3D.IDENTITY)
	for index in range(4):
		var length: float = [.065,.084,.091,.078][index]
		var finger := loft("finger%d"%index,[[0,.009,.011,0],[-length*.45,.009,.010,-.004],[-length*.8,.008,.008,-.012],[-length,.003,.004,-.017]],10)
		surface.append_from(finger,0,Transform3D(Basis.IDENTITY,Vector3((index-1.5)*.018,-.105,0)))
	var thumb := loft("thumb",[[0,.013,.013,0],[-.035,.012,.012,-.007],[-.065,.007,.008,-.02]],12)
	surface.append_from(thumb,0,Transform3D(Basis.from_euler(Vector3(0,0,side*.55)),Vector3(side*.032,-.035,-.006)))
	var mesh := surface.commit()
	mesh_cache[key] = mesh
	return mesh

func _ready() -> void:
	var library = preload("res://scripts/visuals/material_library.gd").new()
	var cloth: ShaderMaterial = library.surface("cloth",Color(.24,.26,.24)).duplicate()
	cloth.set_shader_parameter("local_projection",true)
	var pants: Material = library.surface("cloth",Color(.14,.16,.15))
	var leather: Material = library.solid(Color(.06,.065,.06))
	var skin: Material = library.solid(Color(.38,.27,.21))
	var face := StandardMaterial3D.new()
	face.albedo_texture = preload("res://assets/characters/double/head_albedo.png")
	face.roughness = .95
	face.metallic_specular = .10
	var pelvis := pivot(self,"Pelvis",Vector3(0,.91,0))
	part(pelvis,"Trousers",loft("hips",[[-.12,.17,.105,0],[0,.18,.11,0],[.14,.16,.10,0]]),Vector3.ZERO,pants)
	var chest := pivot(pelvis,"Chest",Vector3(0,.24,0))
	part(chest,"Coat",loft("coat",[[-.57,.255,.17,0],[-.40,.25,.17,0],[-.15,.21,.145,0],[.02,.22,.15,0],[.22,.265,.16,.008],[.32,.28,.145,.012],[.39,.13,.105,.005]],32),Vector3.ZERO,cloth)
	part(chest,"Neck",loft("neck",[[.35,.055,.05,.005],[.49,.052,.05,.005]],20),Vector3.ZERO,skin)
	head = pivot(chest,"HeadLook",Vector3(0,.49,-.015))
	var cant := pivot(head,"Cant",Vector3.ZERO)
	var profile: Array = []
	var shape := [[-.15,.055,.052,.02],[-.11,.073,.078,-.005],[-.06,.105,.086,0],[0,.112,.096,0],[.06,.115,.102,.012],[.12,.105,.09,.02],[.18,.068,.065,.02],[.20,.004,.006,.02]]
	for index in range(shape.size()-1):
		for sub in range(4):
			var ring: Array = []
			for channel in range(4): ring.append(lerpf(shape[index][channel],shape[index+1][channel],sub/4.0))
			profile.append(ring)
	profile.append(shape[-1])
	part(cant,"SculptedHead",loft("head",profile,64,true),Vector3.ZERO,face)
	# A real collar and seam interrupt the smooth torso silhouette.
	for side in [-1,1]:
		var lapel := SurfaceTool.new(); lapel.begin(Mesh.PRIMITIVE_TRIANGLES)
		for point in [Vector3(side*.065,.38,-.10),Vector3(side*.15,.16,-.166),Vector3(side*.025,.09,-.17)]:
			lapel.set_normal(Vector3(0,0,-1)); lapel.set_uv(Vector2.ZERO); lapel.add_vertex(point)
		var lapel_mat: StandardMaterial3D = library.solid(Color(.15,.17,.15)).duplicate()
		lapel_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		part(chest,"Lapel%d"%side,lapel.commit(),Vector3.ZERO,lapel_mat)
		var arm := pivot(chest,"ArmL" if side < 0 else "ArmR",Vector3(side*.265,.26,.005))
		part(arm,"Sleeve",loft("upper_arm",[[.045,.072,.075,0],[-.12,.076,.07,0],[-.30,.055,.055,-.008]],20),Vector3.ZERO,cloth)
		var elbow := pivot(arm,"Elbow",Vector3(0,-.30,-.008))
		part(elbow,"Sleeve",loft("forearm",[[0,.057,.055,0],[-.17,.05,.045,-.008],[-.27,.04,.037,-.015]],20),Vector3.ZERO,cloth)
		part(elbow,"Hand",hand_mesh(side),Vector3(0,-.27,-.016),skin)
		var leg := pivot(pelvis,"LegL" if side < 0 else "LegR",Vector3(side*.105,0,0))
		part(leg,"TrouserLeg",loft("thigh",[[.04,.087,.09,0],[-.20,.077,.078,-.006],[-.41,.058,.06,-.015]],20),Vector3.ZERO,pants)
		var knee := pivot(leg,"Knee",Vector3(0,-.41,-.015))
		part(knee,"Calf",loft("calf",[[0,.06,.06,0],[-.16,.065,.06,.005],[-.37,.043,.043,0]],20),Vector3.ZERO,pants)
		var foot := pivot(knee,"Foot",Vector3(0,-.37,-.02))
		part(foot,"Boot",loft("boot",[[-.13,.07,.14,-.06],[-.09,.074,.15,-.065],[.01,.065,.125,-.04],[.06,.045,.065,.005]],20),Vector3.ZERO,leather)
		feet.append(foot)
	build_animation()

func track(clip: Animation, path: String, times: Array, values: Array) -> void:
	var index := clip.add_track(Animation.TYPE_VALUE)
	clip.track_set_path(index,NodePath(path))
	for key in range(times.size()): clip.track_insert_key(index,times[key],values[key])

func build_animation() -> void:
	animation = AnimationPlayer.new(); animation.name = "AnimationPlayer"; add_child(animation)
	var library := AnimationLibrary.new()
	for id in ["Idle","Walk","ImitateL","ImitateR"]:
		var clip := Animation.new()
		clip.length = 8 if id == "Idle" else 2.4
		clip.loop_mode = Animation.LOOP_LINEAR if id in ["Idle","Walk"] else Animation.LOOP_NONE
		track(clip,"Pelvis:position",[0,.6,1.2,1.8,2.4],[Vector3(0,.91,0),Vector3(.012,.919,0),Vector3(0,.91,0),Vector3(-.012,.919,0),Vector3(0,.91,0)] if id == "Walk" else [Vector3(0,.91,0),Vector3(0,.91,0),Vector3(0,.91,0),Vector3(0,.91,0),Vector3(0,.91,0)])
		if id != "Idle": track(clip,"Pelvis/Chest/HeadLook/Cant:rotation",[0,2.4],[Vector3(-.035,0,-.035),Vector3(-.035,0,-.035)])
		if id == "Idle":
			track(clip,"Pelvis/Chest:rotation",[0,8],[Vector3.ZERO,Vector3.ZERO])
			track(clip,"Pelvis/Chest:position",[0,2.6,5.5,8],[Vector3(0,.24,0),Vector3(0,.244,0),Vector3(0,.24,0),Vector3(0,.24,0)])
			track(clip,"Pelvis/Chest/HeadLook/Cant:rotation",[0,4.8,8],[Vector3(-.035,0,-.035),Vector3(-.035,0,.17),Vector3(-.035,0,-.035)])
		else:
			var side: float = -1 if id == "ImitateL" else 1
			track(clip,"Pelvis/Chest:position",[0,1.2,2.4],[Vector3(0,.24,0),Vector3(0,.243,0),Vector3(0,.24,0)])
			track(clip,"Pelvis/Chest:rotation",[0,.9,1.8,2.4],[Vector3.ZERO,Vector3(0,0,side*.075 if id != "Walk" else .012),Vector3(0,0,side*.075 if id != "Walk" else -.012),Vector3.ZERO])
		for suffix in ["L","R"]:
			var side: float = -1 if suffix == "L" else 1
			var leg_path: String = "Pelvis/Leg"+suffix
			track(clip,leg_path+":rotation",[0,.32,1.0,1.58,2.4],[Vector3(side*.16,0,0),Vector3(side*.16,0,0),Vector3(-side*.16,0,0),Vector3(-side*.16,0,0),Vector3(side*.16,0,0)] if id == "Walk" else [Vector3.ZERO,Vector3.ZERO,Vector3.ZERO,Vector3.ZERO,Vector3.ZERO])
			track(clip,leg_path+"/Knee:rotation",[0,.6,1.2,1.8,2.4],[Vector3.ZERO,Vector3(.23 if side < 0 and id == "Walk" else 0,0,0),Vector3.ZERO,Vector3(.23 if side > 0 and id == "Walk" else 0,0,0),Vector3.ZERO])
			var raised: bool = id == ("ImitateL" if suffix == "L" else "ImitateR")
			var rest := Vector3(.04,0,side*.05)
			track(clip,"Pelvis/Chest/Arm"+suffix+":rotation",[0,.7,1.65,2.4],[rest,Vector3(.62,0,side*.12) if raised else Vector3(-side*.12,0,side*.05) if id == "Walk" else rest,Vector3(.62,0,side*.12) if raised else Vector3(side*.12,0,side*.05) if id == "Walk" else rest,rest])
			track(clip,"Pelvis/Chest/Arm"+suffix+"/Elbow:rotation",[0,.8,1.7,2.4],[Vector3(-.06,0,0),Vector3(.85 if raised else -.06,0,0),Vector3(.85 if raised else -.06,0,0),Vector3(-.06,0,0)])
		if id == "Walk":
			var index := clip.add_track(Animation.TYPE_METHOD)
			clip.track_set_path(index,NodePath("."))
			clip.track_insert_key(index,.32,{"method":"contact","args":[0]})
			clip.track_insert_key(index,1.58,{"method":"contact","args":[1]})
		library.add_animation(id,clip)
	animation.add_animation_library("",library)
	tree = AnimationTree.new(); tree.name = "AnimationTree"; add_child(tree)
	tree.anim_player = NodePath("../AnimationPlayer")
	var states := AnimationNodeStateMachine.new()
	for id in ["Idle","Walk","ImitateL","ImitateR"]:
		var node := AnimationNodeAnimation.new(); node.animation = id; states.add_node(id,node)
	for from in ["Idle","Walk","ImitateL","ImitateR"]:
		for to in ["Idle","Walk","ImitateL","ImitateR"]:
			if from == to: continue
			var transition := AnimationNodeStateMachineTransition.new(); transition.xfade_time = .32; states.add_transition(from,to,transition)
	tree.tree_root = states
	tree.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	tree.active = true
	playback = tree.get("parameters/playback")
	playback.start("Idle")
	tree.advance(0)

func contact(index: int) -> void:
	if mode != "Walk" or not visible: return
	contact_count += 1
	var point: Vector3 = feet[index].global_position
	point.y = global_position.y
	foot_contact.emit(point)

func reset_pose() -> void:
	mode = "Idle"; last_clock = 0; mirror_left = 0; gaze_yaw = 0
	playback.start("Idle",true)
	tree.advance(0)

func imitate(side: float) -> void:
	mode = "ImitateL" if side < 0 else "ImitateR"
	mirror_left = 2.4
	imitation_count += 1
	playback.travel(mode)

func pose(clock: float, viewer: Vector3, moving: bool) -> void:
	var delta: float = minf(.1,maxf(0,clock-last_clock))
	last_clock = clock
	mirror_left = maxf(0,mirror_left-delta)
	var next: String = "Walk" if moving else mode if mirror_left > 0 else "Idle"
	if next != mode: mode = next; playback.travel(mode)
	tree.advance(delta)
	var local: Vector3 = to_local(viewer)-Vector3(0,1.65,0)
	gaze_yaw = lerp_angle(gaze_yaw,clampf(atan2(-local.x,-local.z),-.95,.95),1-exp(-delta*.8))
	head.rotation.y = gaze_yaw

func turn_toward(yaw: float, delta: float) -> void:
	rotation.y = rotate_toward(rotation.y,yaw,minf(delta,.1)*.85)
