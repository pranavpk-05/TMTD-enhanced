extends "res://tests/memory_runtime.gd"

var director: Node
var actor: CharacterBody3D
var bus: Node
var observed: Array[String] = []
var heard_events: Array[Dictionary] = []
var audible_states: Array[String] = []

func pose(actor_point: Vector3, player_point: Vector3, facing: float = PI) -> void:
	actor.global_position = actor_point + Vector3(0,.02,0)
	player.global_position = player_point + Vector3(0,.02,0)
	actor.rotation.y = facing
	actor.confirmation = 0
	actor.lost_time = 0
	actor.grace = 0
	actor.windup = 0
	actor.velocity = Vector3.ZERO
	actor.path.clear()
	actor.repath_clock = 0
	bus.events.clear()

func run() -> void:
	if not OS.get_user_data_dir().replace("\\","/").contains("/audit/phase-3/"):
		quit(2)
		return
	var fixture = load("res://scripts/systems/checkpoint.gd").new()
	fixture.reset()
	fixture.free()
	world = load("res://scenes/threat/ThreatCourt.tscn").instantiate()
	root.add_child(world)
	current_scene = world
	player = world.player
	await frames(10)
	director = world.get_node("ThreatDirector")
	actor = director.actor
	bus = director.bus
	actor.state_changed.connect(func(s: String) -> void: observed.append(s))
	actor.state_changed.connect(func(s: String) -> void:
		if director.CUES.has(s) and actor.get_node("Cue").playing:
			audible_states.append(s))
	actor.heard.connect(func(event: Dictionary) -> void: heard_events.append(event))
	check(actor.state == "dormant" and not actor.visible,"Dormant before reception discovery")
	var home := actor.position
	bus.emit_noise(home,"glass",1,20,1)
	await frames(90)
	check(actor.state == "dormant" and actor.position == home,"Dormant actor ignores noise and does not move")
	check(bus.events.is_empty(),"Noise expires in actual physics time")
	check(director.nav.rejected_edges.is_empty(),"All 12 capsule-swept graph edges accepted")
	for index in director.nav.points.size():
		check(director.nav.graph.get_point_path(0,index).size()>0,"Connected reachable waypoint " + str(index))
	check(not director.nav.allowed(Vector3(-10,0,-20)) and not director.nav.allowed(Vector3(0,-2,-35)),"Graph excludes annex and lower SERVICE")
	check(director.is_safe(Vector3(-10,0,-20)) and director.is_safe(Vector3(0,-2,-35)) and director.is_safe(Vector3(0,0,-6)),"All three protected retreat branches recognized")
	actor.activate(0)
	pose(Vector3(0,0,-19.5),Vector3(0,0,-12))
	actor.switch("listening",20)
	check(actor.visible_player(),"Clear corridor sight within radius and front cone")
	player.position.z = -8.2
	check(not actor.visible_player(),"Player outside 10m radius not detected")
	player.position = Vector3(0,0,-22)
	check(not actor.visible_player(),"Behind threat outside front cone not detected")
	pose(Vector3(0,0,-19.5),Vector3(-5,0,-22))
	actor.rotation.y = atan2(5,2.5)
	check(not actor.visible_player(),"Apartment wall occludes sight")
	pose(Vector3(0,0,-19.5),Vector3(-10.5,0,-19.5))
	actor.rotation.y = PI/2
	check(not actor.visible_player(),"Annex hidden resident cannot be detected even down doorway")
	pose(Vector3(0,0,-19.5),Vector3(0,0,3))
	actor.switch("listening",20)
	var quiet_goal: Vector3 = actor.goal
	bus.emit_noise(Vector3(1,0,-20),"ambience",1,20,2)
	await frames(20)
	check(actor.state == "listening" and actor.goal == quiet_goal,"Ordinary ambience ignored")
	bus.emit_noise(Vector3(1,0,-20),"glass",.1,20,2)
	await frames(20)
	check(actor.state == "listening","Subthreshold stimulus ignored")
	bus.emit_noise(Vector3(0,0,-9),"glass",1,3,2)
	await frames(20)
	check(actor.state == "listening","Noise outside its radius ignored")
	var event: Dictionary = bus.emit_noise(Vector3(5,0,-19.5),"shelf",1,16,3)
	await frames(20)
	check(actor.state == "investigating" and actor.goal.is_equal_approx(event.position),"Shelf noise selects source position, not player position")
	check(director.flags.get("B",false),"Investigation encounter B comes from hearing")
	var strength: float = bus.strength(event)
	await frames(30)
	check(bus.strength(event)<strength,"Stimulus strength decays over time")
	await frames(330)
	print("QA_NAV_OBSERVED ",actor.position," state=",actor.state," goal=",actor.goal)
	check(actor.position.x > 4.5,"Actor traverses doorway to actual shelf-noise source")
	check(observed.has("searching"),"Reached sound source enters search")
	await frames(700)
	check(observed.has("lost") and observed.has("cooldown") and observed.has("listening"),"Finite search resolves through lost and cooldown")
	check(not director.failed,"Noise investigation does not automatically capture distant player")
	# Traverse the opposite apartment with collision, independent of player detection.
	pose(Vector3(5,0,-19.5),Vector3(0,0,3))
	actor.switch("listening",30)
	bus.emit_noise(Vector3(-7,0,-19.5),"shelf",1,30,3)
	await frames(480)
	check(actor.position.x < -4.5,"Navigation physically traverses cross-court route into 101")
	# A missed startup pulse must not permanently suppress the maintenance beat.
	pose(Vector3(0,0,-9),Vector3(0,0,3))
	actor.switch("listening",20)
	director.maintenance_pending = true
	director.relay_clock = 0
	await frames(2)
	check(director.get_node("GeneratorRelayAudio").playing,"Generator stimulus has actual spatial source audio")
	await frames(40)
	check(not director.flags.get("D",false) and director.maintenance_pending,"Out-of-range generator pulse does not falsely trigger or discard encounter")
	pose(Vector3(0,0,-19.5),Vector3(0,0,3))
	actor.switch("listening",20)
	await frames(220)
	check(director.flags.get("D",false) and not director.maintenance_pending,"Later relay pulse is heard in range and resolves pending maintenance trigger")
	# Existing body-enter hazards now publish physical positions to the same bus.
	pose(Vector3(0,0,-23),Vector3(2.8,0,-21))
	actor.switch("listening",20)
	await frames(3)
	await walk_to(Vector3(2.8,0,-22.7))
	await frames(15)
	check(heard_events.any(func(e: Dictionary) -> bool: return e.kind == "glass" and e.position.is_equal_approx(Vector3(2.9,1,-22.7))),"Real glass body-entry emits source-position stimulus and is heard")
	await walk_to(Vector3(2.8,0,-21))
	var memory = world.get_node("Memories")
	var ml = memory.get_node("Layout")
	await use_target(ml.get_node("sweep"),Vector3(3,1.1,-22))
	await key(KEY_E)
	var trips: int = ml.get_node("glass").trigger_count
	await walk_to(Vector3(2.8,0,-22.7))
	check(ml.get_node("glass").trigger_count == trips,"Cleared glass produces no further alert stimulus")
	pose(Vector3(0,0,-19.5),Vector3(7.5,0,-19.5))
	actor.switch("listening",20)
	await frames(3)
	await walk_to(Vector3(7.5,0,-18.8))
	await frames(15)
	check(heard_events.any(func(e: Dictionary) -> bool: return e.kind == "shelf" and e.position.is_equal_approx(Vector3(6.8,1,-18.8))),"Real loose-shelf body-entry alerts threat")
	check(not director.failed,"Warned physical noise is not immediate capture")
	pose(Vector3(0,0,-19.5),Vector3(0,0,3))
	actor.switch("listening",20)
	bus.emit_noise(Vector3(1,0,-20),"wire",1,20,2,false)
	await frames(20)
	check(actor.state == "listening","Electrical hazard is not an indiscriminate enemy alert")
	var fading: Dictionary = bus.emit_noise(Vector3(1,0,-20),"glass",1,20,1)
	bus.clock += 1.1
	await frames(20)
	check(actor.state == "listening" and bus.strength(fading)==0,"Expired stimulus cannot attract a later listening round")
	# A real wall, without a protected-zone exemption, breaks pursuit.
	pose(Vector3(0,0,-19.5),Vector3(0,0,-16))
	actor.switch("listening",20)
	await frames(50)
	check(actor.state == "pursuing","Occlusion fixture begins with confirmed pursuit")
	player.position = Vector3(-5,0,-22)
	await frames(75)
	check(actor.state == "lost" and not actor.visible_player(),"Breaking sight behind apartment wall loses target")
	var unseen_goal: Vector3 = actor.goal
	player.position.x = -6
	await frames(15)
	check(actor.goal == unseen_goal,"Search retains last observation behind a wall")
	# Real perception drives pursuit, then the player physically runs to reception.
	pose(Vector3(0,0,-19.5),Vector3(0,0,-15.5))
	actor.switch("listening",20)
	await frames(20)
	check(actor.state != "pursuing","Detection requires sustained confirmation")
	await frames(25)
	check(actor.state == "pursuing" and director.flags.get("C",false),"Confirmed sight starts pursuit and corridor encounter C")
	await capture("pursuit")
	var chase_start: Vector3 = actor.position
	Input.action_press("run")
	await walk_to(Vector3(0,0,-6.5))
	Input.action_release("run")
	check(not director.failed and actor.position.distance_to(chase_start) > 1,"Player outruns moving pursuer into reception")
	await frames(75)
	check(actor.state != "pursuing" and not actor.visible_player(),"Protected boundary breaks target tracking")
	var remembered: Vector3 = actor.goal
	player.position.x = 3
	await frames(20)
	check(actor.goal == remembered,"Lost target position does not follow hidden player")
	await frames(600)
	check(actor.position.z < -7.7,"Threat does not enter reception during search or cooldown")
	# Modal inspection freezes perception, timers, movement and noise decay.
	pose(Vector3(0,0,-19.5),Vector3(0,0,-18.8))
	actor.switch("listening",20)
	world.hud.inspect("drawing")
	var before: Vector3 = actor.position
	var before_clock: float = bus.clock
	await frames(120)
	check(actor.position == before and bus.clock == before_clock and not director.failed,"Reading is protected from simulation and attacks")
	world.hud.close_modal()
	await frames(15)
	check(actor.grace > 0,"Closing inspection provides resume grace")
	# Capture is a warned retry, not immediate death or lost inventory.
	pose(Vector3(0,0,-19.5),Vector3(0,0,-18.8))
	actor.switch("listening",20)
	await frames(65)
	check(actor.windup > 0 and actor.windup < 1.2 and not director.failed,"Close pursuit gives warning before capture")
	await capture("attack-warning")
	Input.action_press("run")
	await walk_to(Vector3(0,0,-15))
	Input.action_release("run")
	check(actor.windup == 0 and not director.failed,"Moving out of reach cancels warned attack")
	pose(Vector3(0,0,-19.5),Vector3(0,0,-18.8))
	actor.switch("listening",20)
	await frames(180)
	check(director.failed and player.locked and not world.hud.can_resume,"Sustained contact opens explicit checkpoint retry")
	world.hud.close_modal()
	check(player.locked and world.hud.buttons[0].disabled and not world.hud.buttons[3].disabled,"Caught state cannot be dismissed but Reload remains available")
	await capture("caught-retry")
	for cue in ["listening","investigating","searching","pursuing","lost","cooldown","attack_warning"]:
		check(audible_states.has(cue),"Spatial temporary audio actually starts for " + cue)
	# Save compatibility: use real defaults plus earned encounter flags.
	check(world.checkpoint.valid(world.checkpoint.data),"Encounter history is compatible with version 1 saves")
	var corrupt: Dictionary = world.checkpoint.data.duplicate(true)
	corrupt.threat = {"A":"yes"}
	check(not world.checkpoint.valid(corrupt),"Nonboolean encounter state rejected")
	world.reload_checkpoint()
	await frames(20)
	world = current_scene
	player = world.player
	director = world.get_node("ThreatDirector")
	check(not director.failed and not player.locked and player.position.z > 0,"Reload recovers at safe reception without losing controls")
	check(director.flags.get("B",false) and director.flags.get("C",false),"Earned encounter history persists")
	print("THREAT_QA_RESULT checks=",checks," failures=",failures.size())
	current_scene.queue_free()
	await frames(3)
	for index in 15:
		OS.delay_msec(20)
		await frames(2)
	quit(0 if failures.is_empty() else 1)
