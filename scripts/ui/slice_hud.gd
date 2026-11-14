extends CanvasLayer

signal inspection_closed
signal restart_requested
signal reload_requested
signal save_requested
var modal: String = ""
var can_resume: bool = true
var reversed: bool = false
var drawing_mode: bool = false
var objective: Label
var prompt: Label
var status: Label
var subtitle: Label
var panel: PanelContainer
var title: Label
var description: Label
var picture: TextureRect
var notice_time: float = 0
var buttons: Array[Button] = []

func label_at(text: String, pos: Vector2, font_size: int = 20) -> Label:
	var label := Label.new()
	label.text = text
	label.position = pos
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color("e6dfc5"))
	add_child(label)
	return label

func _ready() -> void:
	objective = label_at("", Vector2(30, 25))
	status = label_at("", Vector2(30, 62), 16)
	prompt = label_at("", Vector2(460, 520))
	subtitle = label_at("", Vector2(140, 602), 19)
	subtitle.size.x = 1000
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label_at("+", Vector2(634, 350), 18)
	label_at("WASD Move   Shift Run   E Inspect / Use   F Torch   Hold R Wind   Tab Drawing   Esc Menu", Vector2(30, 687), 15)
	panel = PanelContainer.new()
	panel.position = Vector2(260, 80)
	panel.size = Vector2(760, 550)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("121e22")
	style.content_margin_left = 26
	style.content_margin_right = 26
	style.content_margin_top = 20
	style.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 14)
	panel.add_child(column)
	title = Label.new()
	title.add_theme_font_size_override("font_size", 25)
	column.add_child(title)
	picture = TextureRect.new()
	picture.custom_minimum_size = Vector2(640, 300)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	picture.texture = preload("res://assets/ui/tara_drawing.svg")
	column.add_child(picture)
	description = Label.new()
	description.custom_minimum_size.x = 700
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var reading := ScrollContainer.new()
	reading.custom_minimum_size = Vector2(700, 160)
	reading.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	column.add_child(reading)
	reading.add_child(description)
	for entry in [["Close / Resume", close_modal], ["Turn drawing over", flip], ["Save checkpoint", func() -> void: save_requested.emit()], ["Reload checkpoint", func() -> void: reload_requested.emit()], ["New visit (erases slice checkpoint)", func() -> void: restart_requested.emit()]]:
		var button := Button.new()
		button.text = entry[0]
		button.pressed.connect(entry[1])
		column.add_child(button)
		buttons.append(button)
	panel.hide()

func _process(delta: float) -> void:
	if notice_time > 0:
		notice_time -= delta
		if notice_time <= 0:
			subtitle.text = ""

func notify(text: String, seconds: float = 8.0) -> void:
	subtitle.text = text
	notice_time = seconds

func inspect(kind: String) -> void:
	modal = kind
	drawing_mode = kind == "drawing"
	picture.texture = preload("res://assets/ui/tara_drawing.svg")
	picture.custom_minimum_size.y = 300
	reversed = false
	panel.show()
	picture.visible = drawing_mode
	for index in buttons.size():
		buttons[index].visible = index == 0 or (index == 1 and drawing_mode) or (index >= 2 and kind == "pause")
	panel.size = Vector2(760, 0)
	if drawing_mode:
		title.text = "Tara's drawing — front"
		description.text = "Six broad windows. A seventh, low and narrow. Four circled people, a yellow handrail and forked dark strokes. Signed Tara S.\n[E / Esc] Put away   [Space] Turn over"
	elif kind == "board":
		title.text = "Premises register — ground floor"
		description.text = "101 — RESIDENTIAL\n102 — STORAGE\nWEST SERVICE STRIP — STORAGE\n\nThere is no residential annex on this plan. The drawing's extra low window does not match the register.\n\nFirst clue: the plan may not account for everyone who lived here. This is evidence to investigate, not the full explanation."
		if not get_parent().checkpoint.data.drawing:
			description.text = "101 — RESIDENTIAL\n102 — STORAGE\nWEST SERVICE STRIP — STORAGE\n\nAn old register of premises. The retrieval tray holds a drawing that may help you compare it with the building."
	else:
		title.text = "Visit paused"
		description.text = "Checkpoint restores a safe reception position, collected evidence, door and event state. Mouse sensitivity uses smooth look without head bob."
	get_parent().set_modal(true)

func flip() -> void:
	if not drawing_mode:
		return
	reversed = not reversed
	picture.visible = not reversed
	title.text = "Tara's drawing — reverse" if reversed else "Tara's drawing — front"
	description.text = "Pencil on the reverse:\n\"Mrs D. is slow. I'll ring.\"\n\nThe same folded sheet. All these marks were present when it was found.\n[Space] Turn over   [E / Esc] Put away" if reversed else "Six broad windows, one narrow low window. Four people, yellow handrail, dark uprights and a red pot. Signed Tara S.\n[Space] Turn over   [E / Esc] Put away"

func close_modal() -> void:
	if not can_resume:
		return
	if modal.is_empty():
		return
	modal = ""
	panel.hide()
	get_parent().set_modal(false)
	inspection_closed.emit()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if modal.is_empty():
			inspect("pause")
		else:
			close_modal()
		get_viewport().set_input_as_handled()
	elif not modal.is_empty() and event.is_action_pressed("interact"):
		close_modal()
		get_viewport().set_input_as_handled()
	elif drawing_mode and not modal.is_empty() and event.is_action_pressed("flip"):
		flip()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("journal") and modal.is_empty() and get_parent().checkpoint.data.drawing:
		inspect("drawing")


