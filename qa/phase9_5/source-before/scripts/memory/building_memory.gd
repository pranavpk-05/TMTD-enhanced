extends Node3D

signal noise_emitted(point: Vector3, kind: String, intensity: float, radius: float, duration: float)

var state: Dictionary = {}
var power_seen: bool = false
@onready var flow = get_parent()

func _ready() -> void:
	$Layout.build()
	restore.call_deferred()

func restore() -> void:
	state = flow.checkpoint.data.get("memory", {}).duplicate()
	flow.interactor.collision_mask = 3
	for wall in flow.get_node("Court/Layout").get_children():
		if wall is StaticBody3D and wall.position.is_equal_approx(Vector3(-9,1.5,-20.5)):
			wall.hide()
			wall.collision_layer = 0
	# Clearance moved the cupboard aside; the rear opening has real clearance.
	flow.get_node("Court/Layout/Cupboard").position.z = -23.0
	power_seen = flow.get_node("Court").state.get("power", false)
	apply_state()

func persist() -> void:
	flow.checkpoint.data.memory = state.duplicate()
	flow.save()

func use(target: Node) -> void:
	var id: String = target.evidence_id
	var text := ""
	match id:
		"walker":
			state.walker = true
			text = "The two dark uprights on Tara's page match Mina's walker. This was a route for a neighbor who needed an adult's help, not a picture of a monster. The rear opening leads to the annex."
		"annex":
			state.annex = true
			text = "Yusuf and Tara at this same low sill, December 2007. The seventh window is real. A bed and cooking alcove stand behind a number missing from the premises register. The SERVICE recorder channel diagram is tucked behind the print."
		"receipts":
			state.receipts = true
			text = "Repeated payments, Y. Shaikh, coded STORAGE. Domestic deliveries name 101A. An occupied home can be absent from a register."
		"staff":
			state.staff = true
			text = "Reception, early 2008. Anika in her blue apron beside Tara's date stamp. The blue-apron figure on the drawing is Anika: Tara included her among the people who helped."
		"log":
			state.log = true
			text = "Acceptance: 17 July 2008, INTERLOCK INTACT / NO MODIFICATIONS. Form issued 19 July. Bypass authorization: 16 July, D.V. A late form alone proves little; its claim conflicts with the earlier modification. Compare the plant trace."
		"trace":
			state.trace = true
			text = "18 July 2008 / 05:54: OCCUPIED ACTIVE. RETURN SELECTED. WEST LATCH CLOSED. The historical clock is not the current time. A call was active when the shutter closed."
		"archive":
			if not flow.get_node("Court").state.get("power", false):
				text = "Recorder has no SERVICE supply. Restore the inspection branch."
			elif not state.get("stage_b", false):
				text = "Local recorder needs its channel diagram. Compare the drawing with the annex photograph and Mina's walker."
			else:
				state.record = true
				flow.get_node("WarningAudio").play()
				text = "LOCAL RECORD / 18 JULY 2008 [transcript, fixed recording]\n05:52 Tara: We haven't got outside. Mrs D. can't do the steps. I'll ring again.\n05:53 Anika: Ground floor clear. Wait. There's still a call.\nVora: Old line. I've got it. Go out.\n05:54 Tara: We're still here. [two rings, held third]\nAnika later signed a re-entry she never witnessed. The full phrase corrects the extract, not that later choice."
		"replay":
			flow.get_node("WarningAudio").play()
			text = "INTERCOM / HISTORICAL BUFFER: Ground floor clear. [end of submitted extract]\nDisplay: 05:50, history start. Same recorded pattern, not a new assurance about today's occupied rooms. The handrail still marks the physical route."
		"brace":
			state.braced = true
			text = "Shelf braced. Its loose support will not drop when disturbed."
		"cutoff":
			state.isolated = true
			text = "Damaged lamp spur isolated. The separate recorder SERVICE feed remains available. The marked wire zone is safe to cross."
		"sweep":
			state.cleared = true
			text = "Glass cleared from the safe edge. The route is quiet and footing is restored."
	var already_compared: bool = state.get("stage_b", false)
	evaluate()
	if state.get("stage_b", false) and not already_compared:
		text += "\nAnika clips her own retrieval tag beside the rear opening: 101A / occupied home. The original drawing is unchanged."
	flow.get_node("Court").show_text(target.caption, text)
	persist()
	apply_state()

func evaluate() -> void:
	if flow.checkpoint.data.drawing and state.get("walker", false) and state.get("annex", false):
		state.stage_b = true
	if state.get("stage_b", false) and state.get("record", false) and state.get("trace", false) and state.get("staff", false):
		state.stage_c = true

func apply_state() -> void:
	$Layout/RetrievalTag.visible = state.get("stage_b", false)
	if state.get("braced", false) or state.get("shelf_fired", false):
		$Layout/Shelf.position.y = 0.3 if state.get("shelf_fired", false) else 1.8
	if state.get("cleared", false) or state.get("isolated", false):
		flow.player.walk_speed = 2.7
		flow.player.run_speed = 4.3

func trigger_hazard(zone: Area3D, body: SlicePlayer) -> void:
	var id: String = zone.hazard_id
	if (id == "glass" and state.get("cleared", false)) or (id == "shelf" and state.get("braced", false)):
		return
	if id == "wire" and (state.get("isolated", false) or not flow.get_node("Court").state.get("power", false)):
		return
	zone.trigger_count += 1
	noise_emitted.emit(zone.global_position, id, 1.0, 16.0 if id == "shelf" else 11.0, 3.0)
	state[id + "_fired"] = true
	body.walk_speed = 1.1
	body.run_speed = 1.1
	flow.get_node("CrankAudio").play()
	flow.hud.notify("HAZARD / " + id + ": footing disrupted. Retreat or use the marked countermeasure. No instant death.")
	if id == "shelf":
		var tween := create_tween()
		tween.tween_property($Layout/Shelf, "position:y", .3, .7)
	persist()

func _process(_delta: float) -> void:
	if not is_instance_valid(flow.hud):
		return
	var powered: bool = flow.get_node("Court").state.get("power", false)
	if powered and not power_seen:
		power_seen = true
		if not state.get("service_event", false):
			state.service_event = true
			flow.hud.notify("SERVICE indicator lit. The old call buffer can now be read. Its clock still says 05:50.")
			persist()
	if flow.hud.modal == "drawing" and not flow.hud.description.text.contains("Comparison"):
		var meaning := "A / The low window and dark strokes still need context."
		if state.get("stage_b", false):
			meaning = "B / Low sill = 101A; dark strokes = Mina's walker. The yellow route passes the rear call point."
		if state.get("stage_c", false):
			meaning = "C / Tara rang for Mina, not for a lost toy. Blue apron = Anika. She filed this sheet during the alarm; it never left the tray before the claimed re-entry."
		flow.hud.description.text += "\nComparison " + meaning
