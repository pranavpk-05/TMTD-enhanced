extends Node3D
var state: Dictionary = {}
var hush: float = 0
var flow: Node3D
var effects: Node3D
var director: Node
var call_time: float = 0
var call_index: int = -1
var reduced: bool = false
const CALL = ["03:50 / INCOMING CALL / SISTER", "I'm still here.", "You have ten minutes before they play the recording again.", "Don't trust the voice that sounds like you.", "CALL LOST / Seven years missing. Why is her call coming from this building?"]
func _ready() -> void:
	flow = get_parent()
	state = flow.checkpoint.data.get("nightfall", {}).duplicate()
	# Earlier slice endings retain their discoveries and gain the new final visit.
	if state.get("finished",false) and not state.get("session_revealed",false): state.finished = false
	# M1 completion is not M2 completion; preserve evidence and resume the investigation.
	flow.checkpoint.data.complete = false
	var atmosphere := Node3D.new()
	atmosphere.name = "Atmosphere"
	flow.add_child(atmosphere)
	var adapter := Node.new()
	adapter.name = "Ambience"
	adapter.set_script(preload("res://scripts/story/nightfall_ambience.gd"))
	adapter.owner_slice = self
	atmosphere.add_child(adapter)
	effects = preload("res://scripts/story/nightfall_effects.gd").new()
	effects.name = "Effects"
	atmosphere.add_child(effects)
	director = preload("res://scripts/story/nightfall_director.gd").new()
	director.name = "Scares"
	atmosphere.add_child(director)
	target("tape", Vector3(0,-.8,-36), "Recover local tape / channel 03")
	target("local", Vector3(4,1.3,-21.4), "Receiver / select LOCAL recording")
	target("relay", Vector3(5,1.3,-21.4), "Receiver / select RELAY recording")
	target("isolate", Vector3(6,1.3,-21.4), "Hold transmission / isolate output")
	target("fuse",Vector3(-6,1.15,-18.4),"Take archive power link / read sister's note")
	target("power",Vector3(3,1.3,-19),"Restore archive feed")
	flow.get_node("Drawing/PrintedSheet").hide()
	for child in flow.hud.get_children():
		if child is Label and "Tab Drawing" in child.text:
			child.text = "WASD Move   Shift Run   E Use   F Torch   R Wind   Tab Evidence   Esc Menu"
	var toggle := CheckButton.new()
	toggle.text = "Reduced light disturbances"
	reduced = state.get("reduced",false)
	toggle.button_pressed = reduced
	toggle.toggled.connect(func(value: bool) -> void: reduced = value; state.reduced = value; persist())
	flow.hud.panel.get_child(0).add_child(toggle)
	flow.hud.notify(CALL[0], 6)
	update_objective()
func persist() -> void:
	flow.checkpoint.data.nightfall = state.duplicate()
	flow.save()
func stop_details() -> void:
	hush = 9
func target(id: String, point: Vector3, caption: String) -> void:
	var item := StaticBody3D.new()
	item.set_script(preload("res://scripts/interaction/evidence.gd"))
	item.name = id
	item.evidence_id = id
	item.caption = caption
	item.add_to_group("nightfall")
	item.position = point
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(.55,.32,.25)
	shape.shape = box
	item.add_child(shape)
	var mesh := MeshInstance3D.new()
	var cube := BoxMesh.new()
	cube.size = Vector3(.55,.14,.25) if id in ["local","relay","isolate","fuse"] else box.size
	mesh.mesh = cube
	var equipment := StandardMaterial3D.new()
	equipment.albedo_color = Color(.08,.12,.13)
	equipment.metallic = .45
	equipment.roughness = .8
	mesh.material_override = equipment
	item.add_child(mesh)
	var support := MeshInstance3D.new()
	var pedestal := BoxMesh.new()
	pedestal.size = Vector3(.6,1.0,.4)
	support.mesh = pedestal
	support.material_override = equipment
	support.position.y = -.65
	if id in ["tape","session","power"]:
		item.add_child(support)
	else:
		support.free()
	for x in [-.18,.18]:
		var knob := MeshInstance3D.new()
		var dial := CylinderMesh.new()
		dial.top_radius = .035
		dial.bottom_radius = .035
		dial.height = .025
		knob.mesh = dial
		knob.material_override = equipment
		knob.rotation.x = PI/2
		knob.position = Vector3(x,0,.14)
		item.add_child(knob)
	var label := Label3D.new()
	label.text = {"tape":"LOCAL 03","local":"LOCAL","relay":"RELAY","isolate":"ISOLATE","fuse":"ARCHIVE LINK","power":"ARCHIVE FEED","session":"PLAY ORIGINAL"}.get(id,id)
	label.font_size = 24
	label.pixel_size = .0015
	label.position = Vector3(0,0,.14)
	item.add_child(label)
	add_child(item)
func use(target_node: Node) -> bool:
	if target_node.has_meta("room_door"):
		if not flow.player.locked: target_node.set_open(not target_node.opened)
		return true
	if not target_node.is_in_group("nightfall"):
		return false
	if flow.player.locked:
		return true
	if not flow.checkpoint.data.event:
		flow.hud.notify("Read the security log before operating the receiver.")
		return true
	match target_node.evidence_id:
		"session":
			flow.get_node("Facility/Reconstruction").begin_final()
		"fuse":
			state.facility_link = true
			flow.hud.inspect("facility_note")
		"power":
			if state.get("facility_link",false):
				state.facility_power = true
				flow.get_node("Facility").apply_power()
				flow.hud.notify("ARCHIVE FEED ONLINE. The maintenance shutter retracts. Follow the ramp to the local tape racks.",8)
			else:
				flow.hud.notify("Missing archive link. The resident in 101 kept the removable link with her notes.",8)
		"tape":
			state.tape = true
			flow.hud.inspect("tape")
		"local", "relay":
			if not state.get("tape",false):
				flow.hud.notify("No source tape. Restore the archive feed, then follow the maintenance ramp down.")
			elif target_node.evidence_id == "relay":
				state.relay_heard = true
				flow.hud.inspect("relay")
			else:
				state.local_heard = true
				if state.get("relay_heard",false):
					state.decoded = true
					flow.hud.inspect("decoded")
				else:
					flow.hud.inspect("local_preview")
		"isolate":
			if not state.get("decoded",false):
				flow.hud.notify("Compare LOCAL and RELAY. The genuine testimony must be recovered before isolating the output.")
			elif not director.history.get("echo_broadcast",false) or not director.active.is_empty():
				flow.hud.notify("The output is still transmitting. Step back and listen for the relay to release.", 3)
			else:
				state.isolated = true
				flow.get_node("Facility/Reconstruction").apply_state()
				flow.hud.notify("OUTPUT HELD. The west service shutter in 101 releases. The original session is behind it.", 7)
	persist()
	update_objective()
	return true
func update_objective() -> void:
	if not flow.checkpoint.data.event:
		return
	var objective := "Follow the corridor to 101 on the left; find the archive power link"
	if state.get("facility_link",false): objective = "Cross the junction to CONTROL / 102; restore the archive feed"
	if state.get("facility_power",false): objective = "Descend the restricted maintenance ramp; recover the local tape"
	if state.get("tape",false): objective = "Return to CONTROL / 102; identify the unaltered testimony"
	if state.get("decoded",false): objective = "Wait for the transmission to release, then isolate the output"
	if state.get("local_heard",false) and not state.get("decoded",false): objective = "Compare the RELAY reply, then select the source that preserves her refusal"
	if state.get("isolated",false): objective = "Return to 101; enter west service and inspect the sealed recording suite"
	if state.get("finished",false): objective = "Session 03 recovered / E: revisit evidence / Esc: replay or reload"
	flow.hud.objective.text = objective
func _process(delta: float) -> void:
	if flow.player.locked:
		return
	call_time += delta
	var index := mini(4, int(call_time / 5))
	if index != call_index and not flow.checkpoint.data.event:
		call_index = index
		flow.hud.notify(CALL[index], 6)
	if flow.player.position.z < -7 and not state.get("entered",false):
		state.entered = true
		persist()
	hush = maxf(0,hush-delta)
	flow.get_node("Ambience").volume_db = move_toward(flow.get_node("Ambience").volume_db, -45 if hush > 0 else -22, delta*12)
