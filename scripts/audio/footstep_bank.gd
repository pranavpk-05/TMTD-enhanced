extends RefCounted
const SURFACES = ["concrete","tile","wood","metal","carpet"]
static var streams: Dictionary = {}
static func sample(surface: String, variant: int) -> AudioStream:
	if surface not in SURFACES: surface = "concrete"
	var key := "%s_%d" % [surface,posmod(variant,3)]
	if not streams.has(key): streams[key] = load("res://assets/audio/footsteps/"+key+".wav")
	return streams[key]
