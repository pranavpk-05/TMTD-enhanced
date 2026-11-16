extends Node3D
## Chapter component: progression stays in NightfallSlice.state; audio and saves stay shared.
var flow: Node3D
var slice: Node3D
var room: Node3D
var kit: Node3D
var gate: StaticBody3D
var screen: Label3D
var actor: Node3D
var booth_glass: StaticBody3D
var clock: float = -1
var seen: float = 0
var retiring: bool = false
var channel_room: bool = false
var entered: bool = false
var arrived: bool = false
var idle: float = 0
const TEXT = {
"s04_identity": ["RETURN AUDIT / SUBJECT 03", "No credentials requested.\nSUBJECT 03 / PREVIOUS SESSION: SEVEN YEARS AGO\nRETURN CREDENTIAL: MAYA / WITNESS 04\nSTATUS: EXPECTED\nYour security signature has been accepted under her witness record. A credential is not a person. Why does the system treat them as interchangeable?\nThe memory-audit shutter to your left is released."],
"s04_a": ["A / INTAKE MICROPHONE / 03:57", "MAYA: 'Don't send him out with my answer. I said no. If he remembers this room, ask him which side of the glass he was on.'\nSeal valid. Origin: intake microphone. Operator: SUBJECT 03.\nA soft contact follows the sentence. The LEFT contact on the reference desk is marked with a worn thumbprint."],
"s04_b": ["B / RETURN CHANNEL / 03:57", "MAYA: 'Send him out with my answer. I said yes.'\nSeal valid. Origin: return speech + room channel. Operator: SUBJECT 03.\nThe catalog calls this the same night as A. Both seals are intact. That establishes that neither stored file changed; it does not establish who produced the words.\nCompare the microphone maintenance order and channel ledger before deciding."],
"s04_order": ["MICROPHONE SERVICE ORDER", "03:56 / RETURN MICROPHONE REMOVED\nThe return station's lead ends in a sealed empty socket. The carbon capsule was taken for repair before either recording.\nMaya wrote on the order: 'They kept the jacket. They wrote RETURNED beside my name. They never opened the chair.'\nThe return deck could reproduce speech; it could not record hers through this microphone."],
"s04_ledger": ["TWO SEALS / TWO DIFFERENT PROMISES", "INTAKE: microphone testimony, room contact.\nRETURN: generated speech, live room contact.\nA seal certifies storage integrity. A return-channel seal is not proof of consent.\nMaintenance instruction: isolate ROOM, then press the LEFT calibration contact. If an archived channel responds to a fresh contact, its catalog date is not its capture date.\nThe speech channel alone cannot establish when the room was heard."],
"s04_test": ["CATALOG DATE: SEVEN YEARS AGO", "RETURN ROOM CHANNEL / CONTACT RECEIVED: NOW\nYou pressed LEFT. The archived event register added LEFT.\nThe return record has a valid seal, but its room channel is open to this visit. B cannot establish Maya's consent that night. A preserves her refusal.\nThe figure touched the same contact before you did. An instruction? A memory? Or did the system already know which hand you would use?"],
"s04_conclusion": ["CASE NOTE / AUTHENTIC STORAGE IS NOT TESTIMONY", "A preserves Maya's refusal. B reconstructs consent and attaches a room channel listening now.\nThis does not prove Maya survived or that you are an imitation. It proves the system can put a present event inside an old identity record.\nChoose what to do with the ACCESSIBLE RETURN COPY. Preserve it for audit, or erase this terminal's copy to prevent reuse here. The facility master is beyond this control. The decision is final for this visit. Either choice retains A and this case note."],
"s04_end": ["SESSION 04 / THE RETURNED CALL", "ADDRESSEE: SUBJECT 03\nCAPTURE DATE: SEVEN YEARS AGO / ROOM CONTACT: THIS VISIT\nMAYA: 'You always cross out the last stroke. I used to think that meant you were certain. If you remember me saying yes, find the room where I was allowed to say no.'\nThe contact beside her message is the one you just pressed. Your security signature has the same crossed-out stroke.\nA familiar memory is not proof that it belongs to you.\nNEXT: Trace WITNESS 04 to the original intake. Its route is not yet connected in this build. You can revisit this room and your case notes; Esc saves/reloads or starts a new visit."]}

func flag(key: String) -> bool:
	return slice.state.get(key,false)

func commit(key: String) -> void:
	slice.state[key] = true
	slice.persist()
	slice.update_objective()

func record(id: String) -> void:
	flow.hud.inspect("s04_record")
	flow.hud.title.text = TEXT[id][0]
	flow.hud.description.text = TEXT[id][1]

func control(id: String, point: Vector3, caption: String, label: String) -> void:
	slice.target(id,point,caption)
	var target: Node3D = slice.get_node(id)
	target.get_child(target.get_child_count()-1).text = label

func _ready() -> void:
	slice = get_parent()
	flow = slice.flow
	room = flow.get_node("Facility/Reconstruction")
	kit = preload("res://scripts/visuals/prop_kit.gd").new()
	add_child(kit)
	# Cut one doorway in the existing west-service outer wall; retain its returns.
	room.remove_wall(flow.get_node("Facility/FacilityLayout/WestOuter"))
	for z in [-24.45,-27.55]: room.block("AuditDoorReturn",Vector3(-9,1.5,z),Vector3(.2,3,.9),room.plaster)
	room.block("AuditLintel",Vector3(-9,2.85,-26),Vector3(.2,.3,2.2),room.metal)
	gate = room.block("AuditShutter",Vector3(-9,1.35,-26),Vector3(.14,2.7,2.1),room.metal)
	room.block("AuditFloor",Vector3(-13,-.15,-28.5),Vector3(8,.3,9),room.wood).set_meta("foot_surface","wood")
	room.block("AuditCeiling",Vector3(-13,3.1,-28.5),Vector3(8,.2,9),room.plaster)
	room.block("AuditWest",Vector3(-17,1.5,-28.5),Vector3(.2,3,9),room.plaster)
	room.block("AuditNorth",Vector3(-13,1.5,-33),Vector3(8,3,.2),room.plaster)
	room.block("AuditSouth",Vector3(-13,1.5,-24),Vector3(8,3,.2),room.plaster)
	room.block("AuditEast",Vector3(-9,1.5,-30.5),Vector3(.2,3,5),room.plaster)
	# Glass reference booth: a human chair facing paired testimony machines.
	room.block("ReferenceSill",Vector3(-13,.4,-30.3),Vector3(7.8,.8,.16),room.metal)
	var glass: StandardMaterial3D = room.library.solid(Color(.1,.18,.18)).duplicate()
	glass.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	glass.albedo_color.a = .10
	var glazing: StaticBody3D = room.block("ReferenceGlass",Vector3(-13,1.7,-30.3),Vector3(7.8,1.8,.04),glass)
	booth_glass = glazing
	glazing.get_child(0).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	room.block("AcousticBaffle",Vector3(-16,1.5,-30.7),Vector3(1.6,3,.9),room.wood)
	room.chair(Vector3(-12,0,-32))
	# Desk islands leave an unobstructed circulation loop and long booth sightline.
	for x in [-11,-15]:
		room.block("AuditDesk",Vector3(x,.82,-28.8),Vector3(1.6,.12,.8),room.wood)
		for dx in [-.65,.65]: kit.pipe(Vector3(x+dx,0,-28.8),Vector3(x+dx,.78,-28.8),.035,room.metal)
		kit.box(Vector3(x,1.2,-29),Vector3(.8,.55,.4),room.metal)
		for dx in [-.23,.23]:
			kit.pipe(Vector3(x+dx,1.2,-28.77),Vector3(x+dx,1.2,-28.73),.15,room.paper)
		kit.box(Vector3(x,.92,-28.5),Vector3(.5,.035,.3),room.paper)
	for x in [-16.4,-16,-15.6]:
		kit.box(Vector3(x,1.5,-32.8),Vector3(.26,2.5,.2),room.dark)
	kit.pipe(Vector3(-15,.9,-28.8),Vector3(-15,1.65,-28.8),.02,room.metal)
	kit.box(Vector3(-15,1.65,-28.8),Vector3(.1,.2,.1),room.dark)
	# Empty socket physically separated from the cut microphone cable.
	kit.pipe(Vector3(-14.7,.91,-28.6),Vector3(-14.4,.91,-28.6),.015,room.dark)
	kit.box(Vector3(-14.15,.92,-28.6),Vector3(.09,.07,.09),room.metal)
	room.lamp(Vector3(-11,2.5,-28.7),Color(.72,.45,.23),.13,2.5)
	room.lamp(Vector3(-14,2.6,-31.7),Color(.25,.46,.51),.10,2.4)
	room.placard("MEMORY AUDIT / WITNESS 04",Vector3(-10.5,2.45,-24.15),0,.002)
	room.placard("A / INTAKE",Vector3(-11,1.8,-29),0,.002)
	room.placard("B / RETURN",Vector3(-15,1.8,-29),0,.002)
	room.placard("REFERENCE / DO NOT RELEASE",Vector3(-12,2.5,-32.7),0,.002)
	screen = room.placard("RETURN CHANNEL / SEALED",Vector3(-13,2.25,-30.24),0,.002)
	room.placard("RETURN AUDIT  /  SESSION 04",Vector3(-7.7,1.95,-27.55),0,.002)
	control("s04_identity",Vector3(-7.7,1.3,-27.5),"Return audit / identify visitor","RETURN AUDIT")
	control("s04_a",Vector3(-11,1.15,-28.45),"Play intake record A","PLAY A")
	control("s04_b",Vector3(-15,1.15,-28.45),"Play return record B","PLAY B")
	control("s04_order",Vector3(-16.5,1.2,-25),"Read microphone service order","SERVICE ORDER")
	control("s04_ledger",Vector3(-11,1.2,-25),"Read channel provenance ledger","CHANNEL LEDGER")
	control("s04_channel",Vector3(-13,1.15,-29.7),"Toggle monitor: SPEECH / ROOM","ISOLATE CHANNEL")
	control("s04_contact",Vector3(-12,1.15,-29.7),"Press left calibration contact","LEFT CONTACT")
	control("s04_accept_a",Vector3(-10,1.2,-26.8),"Conclude: A was manipulated","A ALTERED?")
	control("s04_accept_b",Vector3(-10,1.2,-27.6),"Conclude: B reconstructs consent","B RECONSTRUCTED?")
	control("s04_hint",Vector3(-10,1.2,-25.5),"Request audit assistance","AUDIT HELP")
	control("s04_preserve",Vector3(-14,1.2,-25),"Preserve accessible return copy for audit","PRESERVE COPY")
	control("s04_erase",Vector3(-15,1.2,-25),"Erase accessible copy; retains essential transcript","ERASE COPY")
	control("s04_message",Vector3(-13,1.2,-25),"Play message addressed to Subject 03","RETURNED CALL")
	actor = preload("res://scenes/characters/Double.tscn").instantiate()
	add_child(actor)
	actor.position = Vector3(-16.3,0,-31.7)
	actor.rotation.y = -PI/2
	actor.hide()
	kit.flush()
	# Added after reconstruction flushed its batches.
	room.kit.flush()
	apply_state()

func apply_state() -> void:
	gate.visible = not flag("s04_started")
	gate.collision_layer = 0 if flag("s04_started") else 1
	if flag("s04_done"): screen.text = "WITNESS 04 / ORIGINAL INTAKE\nROUTE NOT YET CONNECTED"

func objective() -> String:
	if not flag("s04_started"): return "Session 03 recovered; use RETURN AUDIT beside the suite"
	if flag("s04_done"): return "Session 04 recovered; trace WITNESS 04 to original intake / continuation pending"
	if not flag("s04_a") or not flag("s04_b"): return "Memory audit: compare INTAKE A and RETURN B"
	if not flag("s04_order") or not flag("s04_ledger"): return "Check the microphone service order and channel ledger"
	if not flag("s04_test"): return "Isolate ROOM, then press the LEFT calibration contact"
	if not flag("s04_solved"): return "At the case console, identify which record reconstructs consent"
	if not flag("s04_choice"): return "Preserve or erase the accessible return copy; both retain your case notes"
	return "Play the RETURNED CALL; watch the reference booth"

func use(target: Node) -> bool:
	if not target.is_in_group("nightfall") or not str(target.evidence_id).begins_with("s04_"): return false
	if flow.player.locked: return true
	var id: String = target.evidence_id
	if not flag("finished"):
		flow.hud.notify("RETURN AUDIT awaits completion of Session 03.")
		return true
	if id != "s04_identity" and not flag("s04_started"):
		flow.hud.notify("Identify this visit at RETURN AUDIT beside the recording suite.")
		return true
	idle = 0
	match id:
		"s04_identity":
			commit("s04_started")
			apply_state()
			record(id)
			flow.get_node("Atmosphere/Ambience").pulse("radio",target.global_position,-30)
		"s04_a", "s04_b":
			if id == "s04_b" and flag("s04_erased"):
				record("s04_conclusion")
				flow.hud.title.text = "RETURN COPY ERASED / CASE TRANSCRIPT RETAINED"
			else:
				commit(id)
				record(id)
				flow.get_node("Atmosphere/Ambience").enqueue([id],target.global_position,"s04")
		"s04_order", "s04_ledger":
			commit(id)
			record(id)
		"s04_hint":
			flow.hud.notify(objective()+". Seals verify stored data, not the speaker. Nothing needs to be discarded to proceed.",12)
		"s04_channel":
			channel_room = not channel_room
			screen.text = "MONITOR: ROOM / PRESS LEFT CONTACT" if channel_room else "MONITOR: SPEECH / NO LIVE INPUT"
		"s04_contact":
			if not flag("s04_a") or not flag("s04_b") or not flag("s04_order") or not flag("s04_ledger"):
				flow.hud.notify("Hear both records and inspect their provenance before testing the return channel.")
			elif not channel_room:
				flow.hud.notify("SPEECH is playback only. Isolate ROOM at the adjacent channel selector.")
			else:
				commit("s04_test")
				screen.text = "ARCHIVED: SEVEN YEARS AGO\nLEFT CONTACT RECEIVED: NOW"
				record("s04_test")
				flow.get_node("Atmosphere/Ambience").pulse("movement",Vector3(-12,1,-31.7),-29)
		"s04_accept_a", "s04_accept_b":
			if not flag("s04_test"):
				flow.hud.notify("A seal alone is insufficient. Test the ROOM channel with a fresh contact.")
			elif id == "s04_accept_a":
				flow.hud.notify("A's microphone was connected. Which deck could only generate speech, and hears the room now?",10)
			else:
				commit("s04_solved")
				record("s04_conclusion")
		"s04_preserve", "s04_erase":
			if not flag("s04_solved"):
				flow.hud.notify("Establish what the records prove before deciding what to retain.")
			elif flag("s04_choice"):
				flow.hud.notify("Decision retained for this visit: "+("accessible copy erased" if flag("s04_erased") else "return copy preserved"))
			else:
				slice.state.s04_erased = id == "s04_erase"
				commit("s04_choice")
				screen.text = "ACCESSIBLE COPY ERASED / MASTER UNCHANGED" if flag("s04_erased") else "RETURN COPY RETAINED / AUDIT ONLY"
		"s04_message":
			if not flag("s04_choice"):
				flow.hud.notify("Resolve the case and choose whether this terminal retains the return copy.")
			elif flag("s04_done"):
				record("s04_end")
			elif clock >= 0:
				flow.hud.notify("Playback continues. Watch the reference booth; you can leave and return.")
			else:
				clock = 0
				seen = 0
				retiring = false
				actor.show()
				flow.get_node("Atmosphere/Ambience").enqueue(["s04_address","s04_reply" if not flag("s04_erased") else "s04_gap"],target.global_position,"s04_final")
	slice.update_objective()
	return true

func _process(delta: float) -> void:
	if not is_instance_valid(flow) or flow.player.locked or not flag("s04_started"): return
	apply_state()
	idle += delta
	if idle > 90 and not flag("s04_done"):
		flow.hud.notify("Audit assistance is available at the entrance console.",6)
		idle = 0
	if flag("s04_a") and flag("s04_b") and not flag("s04_done"):
		if not entered:
			entered = true
			actor.show()
			actor.reset_pose()
			commit("s04_double")
		if not arrived:
			actor.position.x = move_toward(actor.position.x,-12,delta*.5)
			actor.turn_toward(-PI/2,delta)
			if actor.position.x >= -12.01:
				arrived = true
				actor.turn_toward(0,delta)
				actor.imitate(-1)
		if arrived and not retiring: actor.turn_toward(0,delta)
		if clock < 0:
			actor.pose(actor.last_clock+delta,flow.player.camera.global_position,not arrived)
	if clock < 0: return
	clock += delta
	actor.pose(actor.last_clock+delta,flow.player.camera.global_position,retiring or not arrived)
	var point: Vector3 = actor.global_position+Vector3(0,1.4,0)
	if flow.player.global_position.distance_to(point) < 9 and flow.player.camera.is_position_in_frustum(point):
		var ray := PhysicsRayQueryParameters3D.create(flow.player.camera.global_position,point,1,[flow.player.get_rid(),booth_glass.get_rid()])
		if flow.get_world_3d().direct_space_state.intersect_ray(ray).is_empty(): seen += delta
	if arrived and clock > 5 and seen >= 1.0 and not retiring:
		retiring = true
		actor.imitate(-1)
	if retiring:
		actor.turn_toward(PI/2,delta)
		if absf(angle_difference(actor.rotation.y,PI/2)) < .2:
			actor.position.x = move_toward(actor.position.x,-16.3,delta*.48)
	if clock >= 12 and actor.position.x <= -16.2 and seen >= 1.0 and not flow.get_node("Atmosphere/Ambience").has_group("s04_final"):
		commit("s04_done")
		clock = -1
		actor.hide()
		record("s04_end")
