extends Control
## Minimal entry point for the independent project's Phase 1 foundation.


func _ready() -> void:
	print("PHASE_1_BOOTSTRAP_READY | engine=%s | renderer=%s | platform=%s" % [
		Engine.get_version_info().get("string", "unknown"),
		RenderingServer.get_current_rendering_method(),
		OS.get_name(),
	])
