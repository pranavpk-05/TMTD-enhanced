extends Node

const PATH := "user://nightfall-opening-checkpoint.json"
const VERSION := 1
var data: Dictionary = defaults()
var load_error: String = ""

static func defaults() -> Dictionary:
	return {"version": VERSION, "torch": false, "drawing": false, "clue": false,
		"event": false, "door": false, "complete": false, "charge": 70.0}

func valid(value: Variant) -> bool:
	if not value is Dictionary or value.get("version") != VERSION:
		return false
	for key in ["torch", "drawing", "clue", "event", "door", "complete"]:
		if not value.get(key) is bool:
			return false
	var charge_value: Variant = value.get("charge")
	if not (charge_value is float or charge_value is int):
		return false
	if not is_finite(float(charge_value)) or charge_value < 0 or charge_value > 100:
		return false
	if value.event and not (value.torch and value.drawing and value.clue):
		return false
	if value.door and not value.event:
		return false
	if value.complete and not value.door:
		return false
	if value.has("court"):
		if not value.court is Dictionary:
			return false
		for flag in value.court.values():
			if not flag is bool:
				return false
		if value.court.get("fitted", false) and not (value.court.get("fuse", false) and value.court.get("link", false)):
			return false
		if value.court.get("power", false) and not (value.court.get("fitted", false) and value.court.get("selector", false)):
			return false
	if value.has("finale"):
		if not value.finale is Dictionary:
			return false
		for flag in value.finale.values():
			if not flag is bool:
				return false
		if value.finale.get("isolated",false) and not (value.finale.get("sealed",false) or value.finale.get("private",false)):
			return false
	if value.has("scares"):
		if not value.scares is Dictionary:
			return false
		for flag in value.scares.values():
			if not flag is bool:
				return false
	if value.has("threat"):
		if not value.threat is Dictionary:
			return false
		for flag in value.threat.values():
			if not flag is bool:
				return false
	if value.has("memory"):
		if not value.memory is Dictionary:
			return false
		for flag in value.memory.values():
			if not flag is bool:
				return false
		if value.memory.get("stage_b", false) and not (value.drawing and value.memory.get("walker", false) and value.memory.get("annex", false)):
			return false
		if value.memory.get("stage_c", false) and not (value.memory.get("stage_b", false) and value.memory.get("record", false) and value.memory.get("trace", false) and value.memory.get("staff", false)):
			return false
	if value.has("nightfall"):
		if not value.nightfall is Dictionary: return false
		for flag in value.nightfall.values():
			if not flag is bool: return false
		if value.nightfall.get("decoded",false) and not value.nightfall.get("tape",false): return false
		if value.nightfall.get("isolated",false) and not value.nightfall.get("decoded",false): return false
		if value.nightfall.get("finished",false) and not value.nightfall.get("isolated",false): return false
		var n: Dictionary = value.nightfall
		if n.get("s04_started",false) and not (n.get("finished",false) and n.get("session_revealed",false)): return false
		for key in ["s04_a","s04_b","s04_order","s04_ledger","s04_double"]:
			if n.get(key,false) and not n.get("s04_started",false): return false
		if n.get("s04_test",false) and not (n.get("s04_a",false) and n.get("s04_b",false) and n.get("s04_order",false) and n.get("s04_ledger",false)): return false
		if n.get("s04_solved",false) and not n.get("s04_test",false): return false
		if n.get("s04_choice",false) and not n.get("s04_solved",false): return false
		if n.get("s04_erased",false) and not n.get("s04_choice",false): return false
		if n.get("s04_done",false) and not (n.get("s04_choice",false) and n.get("s04_double",false)): return false
	return true

func read_checkpoint() -> bool:
	load_error = ""
	if not FileAccess.file_exists(PATH):
		return false
	var parser := JSON.new()
	var error := parser.parse(FileAccess.get_file_as_string(PATH))
	var parsed: Variant = parser.data if error == OK else null
	if not valid(parsed):
		load_error = "Checkpoint unreadable or from an unsupported version. File preserved. Start a new visit from the pause menu."
		return false
	data = parsed
	return true

func write_checkpoint() -> bool:
	if not valid(data):
		return false
	# Never replace an unknown/corrupt save implicitly.
	if FileAccess.file_exists(PATH):
		var parser := JSON.new()
		var parse_error := parser.parse(FileAccess.get_file_as_string(PATH))
		var old: Variant = parser.data if parse_error == OK else null
		if not valid(old):
			return false
	var file := FileAccess.open(PATH + ".tmp", FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(data))
	file.flush()
	var error := file.get_error()
	file.close()
	if error != OK:
		return false
	if FileAccess.file_exists(PATH):
		var backup_error := DirAccess.copy_absolute(PATH, PATH + ".bak")
		if backup_error != OK:
			return false
	return DirAccess.rename_absolute(PATH + ".tmp", PATH) == OK

func reset() -> void:
	for suffix in ["", ".tmp", ".bak"]:
		if FileAccess.file_exists(PATH + suffix):
			DirAccess.remove_absolute(PATH + suffix)
	data = defaults()

