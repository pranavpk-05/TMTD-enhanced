extends Node
var owner_slice: Node
var state: Dictionary:
	get: return owner_slice.state
var hush: float:
	get: return owner_slice.hush
	set(value): owner_slice.hush = value
func stop_details() -> void:
	owner_slice.stop_details()
