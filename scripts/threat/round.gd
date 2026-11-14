extends CharacterBody3D

signal state_changed(value: String)
signal heard(event: Dictionary)
signal detected
signal caught
@export var sight_radius: float = 10.0
@export var hearing_radius: float = 30.0
@export var walk_speed: float = 1.4
@export var chase_speed: float = 3.1
var state: String = "dormant"
var player: SlicePlayer
var bus: Node
var nav: Node
var safe: Callable
var timer: float = 0
var grace: float = 0
var confirmation: float = 0
var windup: float = 0
var seen_noise: int = 0
var goal := Vector3.ZERO
var path := PackedVector3Array()
var waypoint: int = 0
var think_clock: float = 0
var repath_clock: float = 0
var foot_clock: float = 0
var lost_time: float = 0
var was_locked: bool = false
var escalated: bool = false
var patrol_index: int = 0

func switch(next: String, seconds: float = 0) -> void:
	if state == next:
		if seconds > 0:
			timer = seconds
		return
	state = next
	timer = seconds
	windup = 0
	state_changed.emit(state)

func activate(seconds: float = 4.0) -> void:
	visible = true
	grace = seconds
	rotation.y = PI
	switch("listening",seconds)

func visible_player() -> bool:
	if safe.call(player.global_position):
		return false
	var offset := player.global_position - global_position
	if offset.length() > sight_radius:
		return false
	var flat := Vector3(offset.x,0,offset.z)
	if flat.length() > 1.2 and (-global_basis.z).dot(flat.normalized()) < cos(deg_to_rad(70)):
		return false
	return clear_sight(player.camera.global_position)

func clear_sight(point: Vector3) -> bool:
	var query := PhysicsRayQueryParameters3D.create(global_position + Vector3(0,1.5,0),point,1,[get_rid()])
	var result := get_world_3d().direct_space_state.intersect_ray(query)
	return result.is_empty() or result.get("collider") == player

func receive_noise() -> void:
	for event in bus.events:
		if event.id <= seen_noise:
			continue
		seen_noise = event.id
		if not event.investigate or bus.strength(event) < .25:
			continue
		if not event.kind in ["glass","shelf","generator","door","sprint","crank"]:
			continue
		var radius: float = minf(hearing_radius,event.radius)
		# Generator vibration follows the service conduit; other sources are muffled.
		if event.kind != "generator" and not clear_sight(event.position + Vector3(0,.5,0)):
			radius *= .55
		if global_position.distance_to(event.position) > radius:
			continue
		if state != "pursuing":
			goal = event.position
			repath_clock = 0
			switch("investigating",8)
			heard.emit(event)

func _physics_process(delta: float) -> void:
	if state == "dormant" or not is_instance_valid(player):
		return
	if player.locked:
		was_locked = true
		velocity = Vector3.ZERO
		return
	if was_locked:
		was_locked = false
		grace = maxf(grace,.8)
		windup = 0
	grace = maxf(0,grace-delta)
	timer -= delta
	think_clock -= delta
	repath_clock -= delta
	if grace <= 0 and think_clock <= 0:
		think_clock = .2
		if state != "cooldown":
			receive_noise()
			if visible_player():
				confirmation += .2
				lost_time = 0
				if confirmation >= .6:
					if state != "pursuing":
						switch("pursuing")
						detected.emit()
					goal = player.global_position # Only updated by a successful sight check.
			else:
				confirmation = 0
				lost_time += .2
				if state == "pursuing" and lost_time > .8:
					switch("lost",2)
	if state == "listening" and timer <= 0 and grace <= 0:
		var patrol := [2,4,6,9] if escalated else [2,4]
		patrol_index = (patrol_index + 1) % patrol.size()
		goal = nav.points[patrol[patrol_index]]
		switch("investigating",8)
		repath_clock = 0
	elif state == "searching" and timer <= 0:
		switch("lost",1.5)
	elif state == "lost" and timer <= 0:
		switch("cooldown",6)
	elif state == "cooldown" and timer <= 0:
		switch("listening",2)
	if state == "searching":
		rotation.y += delta * .8
	if state in ["investigating","pursuing","lost"] and grace <= 0:
		if repath_clock <= 0:
			path = nav.route(global_position,goal)
			waypoint = 0
			repath_clock = .5
		while waypoint < path.size() and global_position.distance_to(path[waypoint]) < .25:
			waypoint += 1
		if waypoint < path.size():
			var direction := path[waypoint] - global_position
			direction.y = 0
			if direction.length() > .01:
				rotation.y = atan2(-direction.x,-direction.z)
			var speed := chase_speed if state == "pursuing" else walk_speed
			velocity = direction.normalized() * speed
			if not nav.allowed(global_position + velocity * delta):
				velocity = Vector3.ZERO
		else:
			velocity = Vector3.ZERO
			if state == "investigating":
				switch("searching",3)
		if state == "investigating" and timer <= 0:
			switch("searching",3)
	else:
		velocity = Vector3.ZERO
	velocity.y = -1.0
	move_and_slide()
	foot_clock -= delta
	if Vector2(velocity.x,velocity.z).length() > .1 and foot_clock <= 0:
		$Footsteps.play()
		foot_clock = .45 if state == "pursuing" else .85
	if state == "pursuing" and grace <= 0 and global_position.distance_to(player.global_position) < 1.05 and visible_player():
		if windup == 0:
			state_changed.emit("attack_warning")
		windup += delta
		if windup >= 1.2:
			caught.emit()
			switch("cooldown",8)
	else:
		windup = 0

func _exit_tree() -> void:
	$Footsteps.stop()
	$Cue.stop()
