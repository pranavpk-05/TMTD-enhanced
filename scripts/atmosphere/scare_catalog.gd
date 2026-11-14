extends RefCounted

# Discovery keys are existing facts, never new narrative assertions. Zones are metres.
static func events() -> Array[Dictionary]:
	return [
		{"id":"drawing_pass", "source":"drawing", "zone":Vector3(0,0,-11), "radius":2.5, "point":Vector3(0,2.7,-9), "effect":"light", "sound":"creak", "priority":1},
		{"id":"staff_return", "source":"staff", "zone":Vector3(0,0,-10), "radius":2.0, "point":Vector3(3,1.6,3.8), "effect":"sound", "sound":"shift", "priority":2},
		{"id":"occupied_wall", "source":"receipts", "zone":Vector3(-6,0,-20), "radius":2.8, "point":Vector3(-8.7,1.3,-23), "effect":"sound", "sound":"knock", "priority":3},
		{"id":"apartment_settles", "source":"walker", "zone":Vector3(-4.5,0,-19.5), "radius":2.4, "point":Vector3(-7,1,-23), "effect":"sound", "sound":"shift", "priority":2},
		{"id":"empty_room_steps", "source":"stage_b", "zone":Vector3(-5.5,0,-21), "radius":2.2, "point":Vector3(-7.5,.2,-23), "effect":"steps", "sound":"soft_step", "priority":3},
		{"id":"sealed_door", "source":"log", "zone":Vector3(0,0,-14), "radius":2.2, "point":Vector3(1.48,1.2,-12), "effect":"panel", "sound":"creak", "priority":4},
		{"id":"intercom_break", "source":"replay", "zone":Vector3(0,0,-12), "radius":2.2, "point":Vector3(1,1.6,-16), "effect":"sound", "sound":"interruption", "priority":3},
		{"id":"trace_pipes", "source":"trace", "zone":Vector3(0,0,-24), "radius":2.0, "point":Vector3(1.3,1,-25), "effect":"sound", "sound":"pipe", "priority":4},
		{"id":"service_shadow", "source":"power", "zone":Vector3(0,0,-22), "radius":2.2, "point":Vector3(1.1,.025,-19.5), "effect":"shadow", "sound":"shift", "priority":5},
		{"id":"record_silence", "source":"record", "zone":Vector3(0,0,-23), "radius":2.0, "point":Vector3(1,1.6,-16), "effect":"silence", "sound":"interruption", "priority":6},
		{"id":"west_echo", "source":"power", "zone":Vector3(-5.5,0,-23.5), "radius":1.8, "point":Vector3(-8,1,-26), "effect":"sound", "sound":"knock", "priority":5},
        {"id":"six_promise", "source":"six_note", "zone":Vector3(-4.5,0,-19.5), "radius":2.2, "point":Vector3(-7,1.2,-23), "effect":"sound", "sound":"shutter", "priority":7},
        {"id":"six_missing", "source":"six_trace", "zone":Vector3(0,0,-14), "radius":2.2, "point":Vector3(1.48,1.2,-12), "effect":"panel", "sound":"knock", "priority":7},
        {"id":"six_intercom", "source":"six_replay", "zone":Vector3(0,0,-12), "radius":2.2, "point":Vector3(1,1.6,-16), "effect":"silence", "sound":"interruption", "priority":7},
        {"id":"six_negative", "source":"six_negatives", "zone":Vector3(0,0,-22), "radius":2.2, "point":Vector3(1.1,.025,-19.5), "effect":"shadow", "sound":"shutter", "priority":8}

	]
