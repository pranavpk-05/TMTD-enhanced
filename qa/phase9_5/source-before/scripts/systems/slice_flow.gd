extends Node3D

const END_SCENE = preload("res://scenes/slice/SliceComplete.tscn")
@onready var checkpoint = $Checkpoint
@onready var player: SlicePlayer = $Player
@onready var torch = $Player/Head/Camera3D/Torch
@onready var interactor = $Player/Head/Camera3D/Interactor
@onready var hud = $HUD
@onready var door = $CorridorDoor
var event_count: int = 0

func _ready() -> void:
	checkpoint.read_checkpoint()
	torch.acquired = checkpoint.data.torch
	torch.charge = checkpoint.data.charge
	$TorchPickup.visible = not torch.acquired
	$TorchPickup/CollisionShape3D.disabled = torch.acquired
	$Drawing.visible = not checkpoint.data.drawing
	$Drawing/CollisionShape3D.disabled = checkpoint.data.drawing
	door.set_open(checkpoint.data.door, false)
	interactor.target_changed.connect(func(text: String) -> void: hud.prompt.text = text)
	interactor.activated.connect(interact)
	torch.charge_changed.connect(func(value: float) -> void: hud.status.text = "WIND-UP TORCH %03d%%  |  Hold R to wind" % int(value) if torch.acquired else "Find the torch on the reception counter")
	torch.cranked.connect(func() -> void: $CrankAudio.play())
	door.toggled.connect(func(_opened: bool) -> void: $DoorAudio.play(); save())
	hud.inspection_closed.connect(check_progress)
	hud.restart_requested.connect(restart)
	hud.reload_requested.connect(reload_checkpoint)
	hud.save_requested.connect(save)
	$Exit.body_entered.connect(exit_entered)
	get_window().focus_exited.connect(focus_lost)
	$Ambience.finished.connect($Ambience.play)
	update_objective()
	if checkpoint.load_error != "":
		hud.notify(checkpoint.load_error, 20)
	else:
		hud.notify("MARIGOLD COURT / Retrieval visit\nYusuf [live phone]: The photograph they sent. That's her drawing. It was in the rent tray.", 12)
	print("SLICE_READY | 0.3.0-phase3 | ", RenderingServer.get_current_rendering_method())
	check_progress.call_deferred()

func set_modal(value: bool) -> void:
	player.set_locked(value)

func focus_lost() -> void:
	if hud.modal.is_empty():
		hud.inspect("pause")

func interact(target: Node) -> void:
	if player.locked:
		return
	if target == door:
		if not checkpoint.data.event:
			hud.notify("Take the torch and compare the drawing with the premises board before leaving reception.")
			return
		door.set_open(not door.opened)
		return
	match target.evidence_id:
		"torch":
			if torch.acquired:
				return
			checkpoint.data.torch = true
			torch.acquired = true
			target.hide()
			target.get_node("CollisionShape3D").set_deferred("disabled", true)
			$CrankAudio.play()
		"drawing":
			checkpoint.data.drawing = true
			target.hide()
			target.get_node("CollisionShape3D").set_deferred("disabled", true)
			hud.inspect("drawing")
		"board":
			checkpoint.data.clue = checkpoint.data.drawing
			hud.inspect("board")
	update_objective()
	save()
	if hud.modal.is_empty():
		check_progress()

func check_progress() -> void:
	if checkpoint.data.torch and checkpoint.data.drawing and checkpoint.data.clue and not checkpoint.data.event:
		checkpoint.data.event = true
		event_count += 1
		$WarningAudio.play()
		hud.notify("INTERCOM [recorded procedure]: West shutter closing. Stand clear.\n[Two bell strikes, then a motor beyond the reception wall.] The corridor door is available.", 14)
		var light := $ReceptionLight as OmniLight3D
		var tween := create_tween()
		tween.tween_property(light, "light_energy", 0.6, 0.3)
		tween.tween_property(light, "light_energy", 2.4, 0.8)
		save()
	update_objective()

func update_objective() -> void:
	if not checkpoint.data.torch:
		hud.objective.text = "01 / Take the wind-up torch at reception"
	elif not checkpoint.data.drawing:
		hud.objective.text = "02 / Inspect Tara's drawing in the retrieval tray"
	elif not checkpoint.data.clue:
		hud.objective.text = "03 / Compare the drawing with the premises board"
	else:
		hud.objective.text = "04 / Open the corridor door and follow the yellow handrail"

func save() -> void:
	checkpoint.data.charge = torch.charge
	checkpoint.data.door = door.opened
	if not checkpoint.write_checkpoint():
		hud.notify("Checkpoint could not be saved. Existing file preserved.")

func reload_checkpoint() -> void:
	get_tree().reload_current_scene()

func restart() -> void:
	checkpoint.reset()
	get_tree().change_scene_to_file("res://scenes/slice/Reception.tscn")

func exit_entered(body: Node3D) -> void:
	if body != player or not checkpoint.data.event or not door.opened:
		return
	checkpoint.data.complete = true
	save()
	get_tree().call_deferred("change_scene_to_packed", END_SCENE)

func _exit_tree() -> void:
	for audio_name in ["Ambience", "WarningAudio", "CrankAudio", "DoorAudio"]:
		var audio := get_node_or_null(audio_name) as AudioStreamPlayer
		if audio != null:
			audio.stop()
