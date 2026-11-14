extends Node3D

var state: Dictionary = {}
@onready var flow = get_parent()
@onready var puzzle = $PowerPuzzle

func _ready() -> void:
	# Parent loads the checkpoint after child ready.
	restore.call_deferred()

func restore() -> void:
	state = flow.checkpoint.data.get("court", {}).duplicate()
	apply_state()

func use(target: Node) -> void:
	var id: String = target.evidence_id
	var text := ""
	match id:
		"photo":
			state.photo = true
			text = "Yusuf and Tara, December 2007. A low narrow window beside their table matches the drawing. Behind the frame: a cupboard latch. Press the frame to release the spare-key cupboard."
		"note":
			text = "Mina's note: Spare WEST SERVICE key in the cupboard. The photograph covers its latch. Service link on my tool shelf. The rear passage was our slow route to reception."
		"key":
			if not state.get("photo", false):
				text = "Spare-key cupboard latched. Mina left instructions on the table."
			else:
				state.key = true
				text = "WEST SERVICE key collected. Retained for both maintenance access and the west gate."
		"fuse", "link":
			state[id] = true
			text = "Collected: " + target.caption
		"maintenance":
			if not state.get("key", false):
				text = "WEST SERVICE locked. Spare key is in 101."
			else:
				state.maintenance = true
				text = "WEST SERVICE unlocked. Follow the ramp to the lower plant room."
		"escape":
			if not state.get("power", false):
				text = "West route blocked by the inspection access lock. Restore SERVICE only. The final standby latch is a separate obstacle."
			else:
				state.escape = true
				text = "West route reached. Final manual-release gate lies ahead. Its standby latch and the full ending remain for a later phase. Phase 4 milestone reached."
		"selector", "panel", "generator":
			text = puzzle.attempt(id, state)
		"warning":
			text = "INSPECTION SUPPLY: Fit SERVICE fuse and insulated link. Select SERVICE before starting. RETURN / occupied-call branch must remain isolated. Do not bridge the safety circuit."
		"sealed":
			text = "Apartment sealed after clearance. No access authorized."
	show_text(target.caption, text)
	flow.checkpoint.data.court = state.duplicate()
	flow.save()
	apply_state()

func show_text(heading: String, text: String) -> void:
	flow.hud.inspect("court")
	flow.hud.title.text = heading
	flow.hud.description.text = text

func apply_state() -> void:
	for id in ["fuse", "link", "key"]:
		var item := get_node_or_null("Layout/" + id)
		if item != null:
			item.visible = not state.get(id, false)
			item.get_node("Shape").set_deferred("disabled", state.get(id, false))
	for pair in [["maintenance", "MaintenanceBarrier"], ["power", "EscapeBarrier"]]:
		var barrier := get_node("Layout/" + pair[1])
		barrier.visible = not state.get(pair[0], false)
		barrier.get_node("Shape").set_deferred("disabled", state.get(pair[0], false))
	$Layout/ServiceLight.light_energy = 3.0 if state.get("power", false) else 0.2
	update_status()

func update_status() -> void:
	if not is_instance_valid(flow.hud) or not flow.checkpoint.data.event:
		return
	var objective := "Investigate 101; find the west service key and electrical components"
	if state.get("key", false):
		objective = "SERVICE / find the fuse in 102 and insulated link in 101"
		if state.get("fuse",false) and state.get("link",false):
			objective = "SERVICE / unlock maintenance; fit components at the lower panel"
		if state.get("fitted",false):
			objective = "SERVICE / read the warning plate; select supply and start generator"
	if state.get("power", false):
		objective = "SERVICE restored — unlock and inspect the west escape approach"
	if state.get("escape", false):
		objective = "Phase 4 complete — west escape approach reached"
	flow.hud.objective.text = objective
