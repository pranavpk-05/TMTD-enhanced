extends Node3D

var flags: Dictionary = {}
var active_encounter: String = ""
var failed: bool = false
var sprint_clock: float = 0
var encounter_clock: float = 0
var maintenance_pending: bool = false
var relay_clock: float = 0
@onready var flow = get_parent()
@onready var actor = $Round
@onready var bus = $NoiseBus
@onready var nav = $RouteGraph
const CUES = {
	"listening": preload("res://assets/audio/threat/listening.wav"),
	"investigating": preload("res://assets/audio/threat/investigating.wav"),
	"searching": preload("res://assets/audio/threat/searching.wav"),
	"pursuing": preload("res://assets/audio/threat/pursuing.wav"),
	"lost": preload("res://assets/audio/threat/lost.wav"),
	"cooldown": preload("res://assets/audio/threat/cooldown.wav"),
	"attack_warning": preload("res://assets/audio/threat/attack.wav")
}

func _ready() -> void:
	boot.call_deferred()

func boot() -> void:
	flags = flow.checkpoint.data.get("threat",{}).duplicate()
	actor.player = flow.player
	actor.bus = bus
	actor.nav = nav
	actor.safe = is_safe
	bus.player = flow.player
	nav.actor = actor
	nav.player = flow.player
	nav.build()
	actor.state_changed.connect(on_state)
	actor.heard.connect(on_heard)
	actor.detected.connect(on_detection)
	actor.caught.connect(on_caught)
	flow.get_node("Memories").noise_emitted.connect(hazard_noise)
	flow.torch.cranked.connect(func() -> void:
		if not is_safe(flow.player.global_position):
			bus.emit_noise(flow.player.global_position,"crank",.65,8,2))
	flow.door.toggled.connect(func(_open: bool) -> void: bus.emit_noise(flow.door.global_position,"door",.7,12,2.5))
	mark_boundary("ISOLATED ANNEX\nRETREAT HERE",Vector3(-10.5,1.8,-23.8))
	mark_boundary("SERVICE BOUNDARY\nROUND STOPS ABOVE",Vector3(1.82,1.5,-23.4),-PI/2)
	mark_boundary("BREAK SIGHT\nRUN TO ISOLATED BRANCHES",Vector3(-1.36,1.5,-11),PI/2)
	for child in flow.get_node("Memories/Layout").get_children():
		if child is Label3D and (child.text.begins_with("GLASS") or child.text.begins_with("LOOSE SHELF")):
			child.text += "\nNoise draws the Round."
	if flags.get("A",false):
		for id in ["A","B","C","D","E"]:
			if flags.get(id,false):
				flags[id + "_resolved"] = true # A reload ends the transient encounter safely.
		actor.activate(8)
		actor.switch("cooldown",8)
		actor.escalated = flags.get("E",false)
		persist()
	print("THREAT_NAV_READY accepted=",12-nav.rejected_edges.size()," rejected=",nav.rejected_edges)
	maintenance_pending = flow.get_node("Court").state.get("power",false) and not flags.get("D",false)

func mark_boundary(text: String, point: Vector3, turn: float = 0) -> void:
	var label := Label3D.new()
	label.text = text
	label.position = point
	label.rotation.y = turn
	label.font_size = 24
	label.pixel_size = .004
	label.modulate = Color("93cec6")
	add_child(label)

func is_safe(point: Vector3) -> bool:
	return point.x < -8.9 or point.z > -7.7 or point.z < -24.5

func persist() -> void:
	flow.checkpoint.data.threat = flags.duplicate()
	flow.save()

func begin(id: String, caption: String) -> void:
	if flags.get(id,false):
		return
	resolve()
	flags[id] = true
	active_encounter = id
	flow.hud.notify(caption,7)
	persist()

func resolve() -> void:
	if active_encounter != "":
		flags[active_encounter + "_resolved"] = true
		active_encounter = ""
		persist()

func hazard_noise(point: Vector3, kind: String, intensity: float, radius: float, duration: float) -> void:
	bus.emit_noise(point,kind,intensity,radius,duration,kind != "wire")

func after_interaction(target: Node, had_power: bool) -> void:
	if target.is_in_group("court") and target.evidence_id == "generator" and not had_power and flow.get_node("Court").state.get("power",false):
		maintenance_pending = true # Startup relay repeats after any current round ends.

func on_heard(event: Dictionary) -> void:
	if event.kind == "generator":
		maintenance_pending = false
		begin("D","Heavy inspection steps above the ramp. The recorder is on the separate SERVICE feed; the Round cannot cross that boundary.")
	else:
		begin("B","The Round turns toward the sound. Leave its line of sight; avoid glass and loose objects. Quiet actions do not reveal your location.")

func on_detection() -> void:
	var p: Vector3 = flow.player.global_position
	if absf(p.x) < 1.5 and p.z > -24:
		begin("C","The Round has sight of you. Run toward reception or the isolated annex; use doorways and cover to break sight.")

func on_state(value: String) -> void:
	if CUES.has(value):
		actor.get_node("Cue").stream = CUES[value]
		actor.get_node("Cue").play()
	if value == "attack_warning":
		flow.hud.notify("The Round reaches for you — move away now!",2)
	elif value == "lost":
		flow.hud.notify("The steps hesitate. It is searching your last observed position, not tracking you through walls.",4)
	if value == "searching" and active_encounter in ["A","B","D"]:
		resolve()
	if value == "cooldown":
		resolve()

func on_caught() -> void:
	print("THREAT_CAPTURE player=",flow.player.position," actor=",actor.position)
	failed = true
	resolve()
	flow.hud.inspect("pause")
	flow.hud.can_resume = false
	flow.hud.buttons[0].disabled = true
	flow.hud.buttons[2].disabled = true
	flow.hud.title.text = "Caught in the evacuation round"
	flow.hud.description.text = "Your evidence and components are safe in the checkpoint. Choose Reload checkpoint to retry from reception. The Round also resets with an eight-second grace period."

func _physics_process(delta: float) -> void:
	if not is_instance_valid(flow.player) or not is_instance_valid(flow.hud) or flow.player.locked:
		return
	relay_clock -= delta
	if maintenance_pending and relay_clock <= 0 and actor.state in ["listening","investigating","searching","lost"] and actor.grace <= 0:
		bus.emit_noise(flow.get_node("Court/Layout/Generator").global_position,"generator",1.2,35,5)
		$GeneratorRelayAudio.play()
		relay_clock = 3 # Finite startup pulses stop once one is actually heard.
	sprint_clock -= delta
	if Input.is_action_pressed("run") and flow.player.velocity.length() > 3 and sprint_clock <= 0 and not is_safe(flow.player.global_position):
		bus.emit_noise(flow.player.global_position,"sprint",.7,11,2)
		sprint_clock = .6
	encounter_clock -= delta
	if encounter_clock > 0:
		return
	encounter_clock = .2
	if not flags.get("A",false) and flow.checkpoint.data.event and flow.player.position.z < -8:
		begin("A","Distant inspection footsteps. An indistinct coat waits beyond the junction. The isolated branches are outside its route.")
		actor.activate(4)
	if flags.get("D",false) and flow.get_node("Memories").state.get("stage_b",false) and flow.player.position.z > -24 and flow.player.position.z < -19:
		if not flags.get("E",false):
			begin("E","The next round reaches the apartment approaches. Its rules have not changed: keep quiet, break sight, retreat across an isolation boundary.")
			actor.escalated = true

func _exit_tree() -> void:
	$GeneratorRelayAudio.stop()
