extends Node3D

const ITEM = preload("res://scripts/interaction/evidence.gd")
const DAWN = preload("res://assets/audio/finale/dawn.wav")
var state: Dictionary = {}
var flow: Node
var panel: Control
var music: AudioStreamPlayer

func _ready() -> void:
	flow = get_parent()
	add_target("map",Vector3(-10.1,1.2,-20),"Compare drawing / low window, walker, rear call")
	add_target("window",Vector3(-10.7,1.2,-20),"Route start / low narrow window")
	add_target("walker",Vector3(-11.3,1.2,-20),"Route assistance / paired walker uprights")
	add_target("bell",Vector3(-11.9,1.2,-20),"Route destination / rear call bell")
	add_target("copy",Vector3(3,-.6,-36),"Preserve full recording and draft named correction")
	add_target("seal",Vector3(3,-.6,-37),"Seal Anika Sen's correction")
	add_target("private",Vector3(3,-.6,-38),"Leave without named correction / confirm twice")
	add_target("isolate",Vector3(3,-.6,-39),"MASTER ISOLATOR / disconnect standby and SERVICE")
	music = AudioStreamPlayer.new()
	music.stream = DAWN
	music.bus = "Music"
	music.volume_db = -15
	add_child(music)
	restore.call_deferred()

func add_target(id: String, point: Vector3, caption: String) -> void:
	var body := StaticBody3D.new()
	body.set_script(ITEM)
	body.name = id
	body.evidence_id = id
	body.caption = caption
	body.position = point
	body.collision_layer = 2
	body.add_to_group("finale")
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(.5,.3,.12)
	shape.shape = box
	body.add_child(shape)
	var mesh := MeshInstance3D.new()
	var cube := BoxMesh.new()
	cube.size = box.size
	mesh.mesh = cube
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(.3,.35,.28)
	mesh.material_override = mat
	body.add_child(mesh)
	var label := Label3D.new()
	label.text = {"map":"COMPARE\nDRAWING", "window":"LOW\nWINDOW", "walker":"WALKER", "bell":"REAR BELL", "copy":"COPY\nRECORDING", "seal":"SEAL\nCORRECTION", "private":"LEAVE\nUNNAMED", "isolate":"MASTER\nISOLATOR"}[id]
	label.font_size = 24
	label.pixel_size = .0009
	label.position.z = .08
	body.add_child(label)
	if point.y < 0:
		body.rotation.y = -PI/2
	add_child(body)

func restore() -> void:
	state = flow.checkpoint.data.get("finale",{}).duplicate()
	if state.get("isolated",false):
		shutdown()
	if state.get("ended",false):
		show_resolution()

func persist() -> void:
	flow.checkpoint.data.finale = state.duplicate()
	flow.save()

func say(title: String, text: String) -> void:
	flow.get_node("Court").show_text(title,text)

func handle(target: Node) -> bool:
	if flow.player.locked:
		return target.is_in_group("finale")
	if target.is_in_group("court") and target.evidence_id == "escape" and flow.get_node("Court").state.get("escape",false):
		if not state.get("isolated",false):
			say("West manual release","The standby latch is live. Compare Tara's drawing at the annex, prepare the record in lower SERVICE, then use the MASTER ISOLATOR. The key is retained.")
		else:
			state.released = true
			persist()
			say("Manual release open","The mechanical latch yields. Walk to the west gate with Tara's drawing. Yusuf is outside; the imprint cannot follow.")
		return true
	if not target.is_in_group("finale"):
		return false
	var id: String = target.evidence_id
	if not flow.get_node("Court").state.get("power",false):
		say("Inspection supply","Restore SERVICE using the existing component panel first.")
		return true
	if state.get("isolated",false):
		say("Disconnected","The source cartridge survives without power. Take the handrail route to the west manual release; do not reconnect standby.")
		return true
	match id:
		"map":
			if not flow.get_node("Memories").state.get("stage_c",false):
				say("The same folded paper","Compare the walker and annex sill, reception staff photograph, lower SERVICE relay trace and uncut local record. Tab opens the drawing; Space reads the reverse. Those observations explain the rear call.")
			else:
				state.ready_map = true
				say("The route was a request","The low window is 101A, a home listed as storage. The dark uprights are Mina's walker. Tara's yellow handrail passes the rear bell. 'Mrs D. is slow. I'll ring.' She never got outside and returned for a toy. Select the route controls in order: low window, walker, rear bell. Then carry this account to the SERVICE recorder; the Round follows the occupied-call circuit, not the paper.")
		"window", "walker", "bell":
			if not state.get("ready_map",false):
				say("Compare first","Inspect the drawing comparison beside these controls first.")
			elif id == "window":
				state.window = true
				state.walker = false
				say("Low window / 101A","Home, not storage. Next: the paired dark strokes beside Mina.")
			elif id == "walker" and state.get("window",false):
				state.walker = true
				say("Walker / Mina","She needs an adult at the steps. Next: where Tara said she would ring.")
			elif id == "bell" and state.get("walker",false):
				state.mapped = true
				say("Rear call located","The drawn route joins the occupied home to the unanswered bell. Return to the lower SERVICE recorder. Use isolated branches to evade the Round.")
			else:
				say("Trace the yellow route","Begin at the low window, identify the walker, then the rear bell. No components or evidence are consumed.")
		"copy", "seal", "private", "isolate":
			if not state.get("mapped",false):
				say("Route comparison needed","Return through 101 to the isolated annex. Compare the unchanged drawing at the marked rear-call map before committing a record or shutting down.")
			elif id == "copy":
				state.copied = true
				say("Draft / Anika Sen","Full call copied. Draft: I said clear, then heard the occupied call and corrected myself. Vora selected RETURN at 05:54; the latch closed. The acceptance date and edited extract concealed that decision. I left, and later signed a re-entry I never witnessed. Tara stayed to help Mina. Both died before the crew reached them. Seal this named correction, or explicitly confirm leaving it unsealed. Neither choice changes the mechanical escape.")
			elif id == "seal":
				if not state.get("copied",false):
					say("No draft to seal","Use Preserve full recording first. Read Anika's correction before attaching her name.")
				else:
					state.sealed = true
					state.private = false
					say("Named correction sealed","Anika Sen. Full record and correction secured for Yusuf. It cannot undo the deaths or require his forgiveness. Use the master isolator, then the key at the west release.")
			elif id == "private":
				if state.get("sealed",false):
					say("Already sealed","Your named correction is secured. It will not be secretly withdrawn.")
				elif not state.get("confirm_private",false):
					state.confirm_private = true
					say("Confirm departure without correction","Use this control again to confirm. The ordinary source remains for supervised retrieval, but your named account leaves unsealed. You can still preserve and seal it before isolation.")
				else:
					state.private = true
					say("Departure confirmed","Your account remains unsealed. The source will survive shutdown. Use the master isolator; Yusuf can still seek a supervised retrieval.")
			elif not (state.get("sealed",false) or state.get("private",false)):
				say("Choose at the recorder","Seal the full copy and your named correction, or explicitly confirm leaving without it. Silence is not a choice the recorder will make for you.")
			else:
				state.isolated = true
				shutdown()
				say("The held bell stops","Standby and SERVICE disconnected. The Round was the evacuation's residual gesture, neither Tara nor a judge. The building repeated the last procedure; it never made the count true. Follow the handrail back through 101 to the west release. Take the drawing outside.")
	persist()
	return true

func shutdown() -> void:
	var director = flow.get_node("ThreatDirector")
	flow.get_node("Atmosphere/Scares").cancel("master isolated")
	flow.get_node("Atmosphere/Scares").set_process(false)
	director.set_physics_process(false)
	director.actor.set_physics_process(false)
	director.actor.hide()
	director.actor.get_node("Cue").stop()
	for audio in [director.actor.get_node("Footsteps"),director.get_node("GeneratorRelayAudio"),flow.get_node("Atmosphere/ThreatAudio").cloth]:
		audio.stop()
	flow.get_node("Atmosphere/ThreatAudio").set_process(false)
	for mat in flow.get_node("Visuals").lighting.service_glass:
		mat.emission_energy_multiplier = 0
	for lamp in flow.get_node("Visuals").lighting.service_practicals:
		lamp.light_energy = 0

func _process(_delta: float) -> void:
	if not is_instance_valid(flow.hud):
		return
	if flow.get_node("Court").state.get("power",false):
		var objective := "Final night / compare drawing at the isolated annex; inspect missing evidence with Tab"
		if state.get("mapped",false): objective = "Final night / lower SERVICE recorder: copy and seal, or confirm departure"
		if state.get("sealed",false) or state.get("private",false): objective = "Final night / use MASTER ISOLATOR in the lower SERVICE recess"
		if state.get("isolated",false): objective = "Final night / return through 101; operate the west manual release"
		if state.get("released",false): objective = "Final night / walk to the west courtyard gate"
		flow.hud.objective.text = objective
	if state.get("released",false) and not state.get("ended",false) and not flow.player.locked and flow.player.position.x < -4.5 and flow.player.position.z < -27.0:
		state.ended = true
		persist()
		show_resolution()

func show_resolution() -> void:
	flow.set_modal(true)
	flow.hud.set_process_input(false)
	flow.hud.hide()
	music.play()
	var layer := CanvasLayer.new()
	layer.layer = 30
	add_child(layer)
	panel = ColorRect.new()
	panel.color = Color(.09,.105,.11,.98)
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(panel)
	var column := VBoxContainer.new()
	column.position = Vector2(70,50)
	column.custom_minimum_size.x = 850
	panel.add_child(column)
	var title := Label.new()
	title.text = "DAWN / Tara Shaikh, resident of 101A"
	title.add_theme_font_size_override("font_size",30)
	column.add_child(title)
	var picture := TextureRect.new()
	picture.texture = preload("res://assets/ui/tara_drawing.svg")
	picture.custom_minimum_size = Vector2(500,240)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	column.add_child(picture)
	var text := Label.new()
	text.text = "Yusuf waits with the responders. Outside time has continued. The bell does not follow.\n"
	text.text += "He opens the same fold beside the full record. 'That one's you.'\n'I know.'  'Keep your name in it.'  'I will.'" if state.get("sealed",false) else "He receives the drawing. 'I'll give them my account. You can still give them yours.'\nAnika cannot finish her answer. The intact source awaits supervised retrieval."
	if flow.get_node("Memories").state.get("six_reconstructed", false):
		text.text += "\nThe six are recorded beside Tara and Mina. Mathew''s promise survives in Sheethal''s archive." if state.get("sealed", false) else "\nThe six remain in the unsubmitted negatives. The new camera print waits with them."
	text.text += "\n\nTEN MINUTES TO DAWN — Enhanced Edition\nThe Building Remembers\nOriginal procedural art, sound and game systems created for this edition.\nFictional evidence photographs generated with OpenAI image tools.\nOriginal game: Pranav K Kannan.\nMade with Godot Engine (MIT license) - godotengine.org/license."
	column.add_child(text)
	for entry in [["Return to menu",show_menu],["New visit / replay",flow.restart]]:
		var button := Button.new()
		button.text = entry[0]
		button.pressed.connect(entry[1])
		column.add_child(button)
	column.modulate.a = 0
	create_tween().tween_property(column,"modulate:a",1.0,.8)

func show_menu() -> void:
	for child in panel.get_children(): child.hide()
	var button := Button.new()
	button.text = "TEN MINUTES TO DAWN / Start a new visit"
	button.position = Vector2(100,160)
	button.pressed.connect(flow.restart)
	panel.add_child(button)

