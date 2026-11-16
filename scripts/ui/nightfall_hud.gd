extends "res://scripts/ui/slice_hud.gd"
var dialogue_active: bool = false

func _ready() -> void:
	super._ready()
	move_child(subtitle,get_child_count()-1)

func show_dialogue(text: String) -> void:
	dialogue_active = true
	subtitle.text = text

func clear_dialogue() -> void:
	dialogue_active = false
	subtitle.text = ""
	notice_time = 0

func notify(text: String, seconds: float = 8.0) -> void:
	if not dialogue_active: super.notify(text,seconds)

func _process(delta: float) -> void:
	if not dialogue_active: super._process(delta)
	subtitle.visible = modal != "pause"

func inspect(kind: String) -> void:
	if kind == "pause":
		super.inspect(kind)
		return
	modal = kind
	drawing_mode = false
	picture.hide()
	panel.show()
	for index in buttons.size():
		buttons[index].visible = index == 0
	match kind:
		"relay":
			title.text = "RELAY / SYNTHESIZED REPLY"
			description.text = "03:54 / TOMORROW\n'I volunteered. Let the transmission finish.'\nThe words join without a breath. The signature is yours.\nThe archive note says she refused. Which source preserves her testimony? Select that source to keep it out of the outgoing signal."
		"local_preview":
			title.text = "LOCAL / UNALTERED SOURCE"
			description.text = "'I did not volunteer. My brother is the template.'\nThis was recorded before transmission. Compare the RELAY reply before committing a source. Select the authentic source after comparing both."
		"drawing":
			title.text = "03:50 / RECOVERED CALL"
			description.text = "Seven years without her voice. Now this.\nI'm still here. You have ten minutes before they play the recording again. Don't believe anything you hear in your own voice.\nThe phone pins the old emergency broadcast facility. Its residential wing has been closed since the accident. The call log claims this conversation lasted seven years.\nSecurity keeps a local copy before each transmission. Compare its log on the west wall."
		"board":
			title.text = "PROJECT ECHO / SECURITY LOG"
			description.text = "03:50 — Subject returned.\n03:51 — Visitor follows the handrail.\n03:54 — Final behavioral recording begins.\nThe date is tomorrow. Beneath the entry is your signature, including the stroke you always cross out.\nLOCAL COPY PRECEDES TRANSMISSION. Archive channel: 03.\nA handwritten addition: If it tells you where you are, it has already heard you."
		"facility_note":
			title.text = "101 / HER LAST NIGHT"
			description.text = "She slept here while investigating ECHO. A cup has left seven overlapping rings beside the recorder.\nHer note: I removed the archive feed link. They cannot overwrite the local tapes without it. Refit it in CONTROL across the junction. LOCAL precedes RELAY. Keep my refusal, not their reply.\nArchive link collected."
		"tape":
			title.text = "LOCAL / BEFORE THE RELAY"
			description.text = "My sister's handwritten note: LOCAL is recorded before transmission. RELAY plays the system's reply. They changed my refusal into consent. Keep the local copy. Never send the reply back into the microphone.\nThe recording transcript: 'I did not volunteer. My brother is the template. If he comes here, the system can finish the missing voice.'\nReturn to the receiver in CONTROL / 102. Compare its two sources."
		"decoded":
			title.text = "AUTHENTIC TESTIMONY RECOVERED"
			description.text = "The local tape preserves her refusal. The relay changes the same sentence into consent, with tomorrow's timestamp.\nShe was trying to stop an imitation of you. This call did not prove she survived.\nDisconnect the outgoing relay after it releases. Keep the local recording."
		"slice_end":
			title.text = "SESSION 03 / THE ORIGINAL VOICE"
			description.text = "Seven years ago. Your name. Your voice authorizing the final take.\nCALLER: SYNTHETIC / SOURCE: SESSION 03\nThe call was assembled from your recording. But the refusal on the local tape is hers.\nBehind the glass, the figure waits for you to speak first.\nWhy were you here before she vanished?\nClose this record. Use the RETURN AUDIT terminal beside the suite to continue."
		_:
			title.text = "ARCHIVE / UNREADABLE RECORD"
			description.text = "The label has been removed. Look for an original local copy in the archive."
	get_parent().set_modal(true)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
