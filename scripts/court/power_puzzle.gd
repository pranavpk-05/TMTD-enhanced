extends Node

func attempt(id: String, state: Dictionary) -> String:
	match id:
		"selector":
			if state.get("power", false):
				return "SERVICE supply is stable. RETURN stays isolated."
			state.selector = not state.get("selector", false)
			return "Selector: SERVICE. Occupied-call RETURN remains isolated." if state.selector else "Selector: OFF. Fit components before selecting SERVICE."
		"panel":
			if not state.get("fuse", false):
				return "Missing service fuse. Check 102 STORAGE."
			if not state.get("link", false):
				return "Missing insulated service link. Check Mina's tool shelf in 101."
			state.fitted = true
			return "Fuse and service link fitted. Select SERVICE, then start the inspection supply."
		"generator":
			if not state.get("fitted", false):
				return "Panel incomplete. Read the warning, fit fuse and service link first."
			if not state.get("selector", false):
				return "Selector OFF. Choose SERVICE; do not energize RETURN."
			state.power = true
			return "SERVICE restored. West-route access released. RETURN remains isolated."
	return ""
