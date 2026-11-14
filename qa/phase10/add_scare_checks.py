from pathlib import Path
p=Path('enhanced-edition/tests/six_runtime.gd');s=p.read_text();anchor='\tprint("SIX_QA_RESULT';pos=s.index(anchor);s=s[:pos]+'''	var scares = world.get_node("Atmosphere/Scares")
	var effects = world.get_node("Atmosphere/Effects")
	var mix = world.get_node("Atmosphere/Mix")
	scares.set_process(false)
	for event in scares.events:
		if not event.id.begins_with("six_"):
			continue
		world.player.position = event.zone
		memory.state.erase(event.source)
		check(not scares.eligible(event), "Character beat requires discovery: " + event.id)
		memory.state[event.source] = true
		check(scares.eligible(event), "Character beat unlocked: " + event.id)
		scares.cooldown = 38
		check(not scares.start_event(event), "Character beat respects cooldown: " + event.id)
		effects.begin(event)
		effects.advance(.8)
		check(effects.audio.bus == "Effects" and effects.audio.stream != null, "Spatial character audio: " + event.id)
		effects.cleanup()
		check(not effects.audio.playing and not effects.figure.visible, "Character cleanup: " + event.id)
		mix.reduced_effects = true
		effects.begin(event)
		effects.advance(.8)
		check(not effects.figure.visible, "Reduced character reveal: " + event.id)
		effects.cleanup()
		mix.reduced_effects = false
'''+s[pos:];p.write_text(s)
