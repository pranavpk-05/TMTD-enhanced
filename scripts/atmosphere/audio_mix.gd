extends Node

const BUSES = ["Ambience", "Effects", "Threat", "Music"]
var levels: Dictionary = {}
var bus_names: Array = BUSES.duplicate()
var settings_path: String = "user://atmosphere-settings.cfg"
var reduced_effects := false
var controls: Control
var gate: CanvasLayer
var unlocked := false
@onready var flow = get_parent().get_parent()

func _ready() -> void:
	for bus in bus_names:
		if AudioServer.get_bus_index(bus) < 0:
			AudioServer.add_bus()
			AudioServer.set_bus_name(AudioServer.bus_count - 1, bus)
			AudioServer.set_bus_send(AudioServer.get_bus_index(bus), "Master")
	var config := ConfigFile.new()
	config.load(settings_path)
	for bus in bus_names:
		set_level(bus, clampf(float(config.get_value("audio", bus, .75)), 0, 1), false)
	reduced_effects = config.get_value("visual", "reduced", false)
	setup.call_deferred()

func set_level(bus: String, value: float, persist := true) -> void:
	levels[bus] = value
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(bus), linear_to_db(maxf(value, .0001)))
	AudioServer.set_bus_mute(AudioServer.get_bus_index(bus), value <= 0)
	if persist:
		save_settings()

func save_settings() -> void:
	var config := ConfigFile.new()
	for bus in levels:
		config.set_value("audio", bus, levels[bus])
	config.set_value("visual", "reduced", reduced_effects)
	config.save(settings_path)

func setup() -> void:
	for entry in [["WarningAudio", "Effects"], ["CrankAudio", "Effects"], ["DoorAudio", "Effects"], ["ThreatDirector/Round/Cue", "Threat"], ["ThreatDirector/Round/Footsteps", "Threat"], ["ThreatDirector/GeneratorRelayAudio", "Effects"]]:
		flow.get_node(entry[0]).bus = entry[1]
	flow.get_node("Ambience").stop()
	# The inherited loop is replaced only in ThreatCourt.
	flow.get_node("Ambience").volume_db = -80
	build_controls(flow.hud.panel.get_child(0))
	var reduced := CheckButton.new()
	reduced.text = "Reduced visual disturbances / lower render scale"
	reduced.button_pressed = reduced_effects
	reduced.toggled.connect(func(value: bool) -> void:
		reduced_effects = value
		apply_graphics()
		save_settings())
	controls.add_child(reduced)
	apply_graphics()
	if OS.has_feature("web"):
		gate = CanvasLayer.new()
		gate.layer = 100
		add_child(gate)
		var button := Button.new()
		button.text = "Enter Marigold Court — click to enable sound and mouse look"
		button.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		gate.add_child(button)
		flow.set_modal(true)
		button.pressed.connect(unlock)
	else:
		unlock()

func apply_graphics() -> void:
	flow.get_viewport().scaling_3d_scale = .75 if reduced_effects else 1.0

func unlock() -> void:
	unlocked = true
	if is_instance_valid(gate):
		gate.queue_free()
		flow.set_modal(false)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_parent().get_node("Ambience").start()

func _process(_delta: float) -> void:
	if is_instance_valid(controls):
		controls.visible = flow.hud.modal == "pause"

func build_controls(parent: Node) -> void:
	controls = VBoxContainer.new()
	parent.add_child(controls)
	for bus in bus_names:
		var row := HBoxContainer.new()
		controls.add_child(row)
		var label := Label.new()
		label.text = bus
		label.custom_minimum_size.x = 110
		row.add_child(label)
		var slider := HSlider.new()
		slider.min_value = 0
		slider.max_value = 1
		slider.step = .01
		slider.value = levels[bus]
		slider.custom_minimum_size.x = 340
		slider.value_changed.connect(func(value: float) -> void: set_level(bus, value))
		row.add_child(slider)
