extends Node3D

const Materials = preload("res://scripts/visuals/material_library.gd")
const Dressing = preload("res://scripts/visuals/environment_dressing.gd")
const Lighting = preload("res://scripts/visuals/court_lighting.gd")
const Atmosphere = preload("res://scripts/visuals/atmosphere_visuals.gd")
const RoundPresentation = preload("res://scripts/visuals/round_presentation.gd")
const PropDetails = preload("res://scripts/visuals/prop_details.gd")
const FurnitureFinish = preload("res://scripts/visuals/furniture_finish.gd")
const EvidenceArt = preload("res://scripts/visuals/evidence_art.gd")
const SignageFinish = preload("res://scripts/visuals/signage_finish.gd")
var materials: RefCounted
var dressing: Node3D
var lighting: Node3D
var effects: Node3D
var round_visual: Node3D
var furniture_finish: Node3D
var evidence_art: Node3D
var signage_finish: Node3D
var ready_for_qa := false
var treated_meshes := 0
@onready var flow = get_parent()

func _ready() -> void:
	build.call_deferred()

func build() -> void:
	materials = Materials.new()
	treated_meshes = materials.apply_existing(flow)
	for child in flow.get_node("ThreatDirector").get_children():
		if child is Label3D:
			child.pixel_size = .0028
			child.modulate = Color(.69,.75,.64)
			child.visibility_range_end = 10
	var title: Label3D = flow.get_node("DeskSign")
	title.pixel_size = .005
	title.visibility_range_end = 18
	dressing = Node3D.new()
	dressing.set_script(Dressing)
	dressing.name = "Dressing"
	add_child(dressing)
	dressing.build(materials)
	var details := Node3D.new()
	details.set_script(PropDetails)
	details.name = "PropDetails"
	add_child(details)
	details.setup(flow,materials)
	furniture_finish = Node3D.new()
	furniture_finish.set_script(FurnitureFinish)
	furniture_finish.name = "FurnitureFinish"
	add_child(furniture_finish)
	furniture_finish.setup(flow,materials)
	evidence_art = Node3D.new()
	evidence_art.set_script(EvidenceArt)
	evidence_art.name = "EvidenceArt"
	add_child(evidence_art)
	evidence_art.setup(flow)
	signage_finish = Node3D.new()
	signage_finish.set_script(SignageFinish)
	signage_finish.name = "SignageFinish"
	add_child(signage_finish)
	signage_finish.setup(flow,materials)
	lighting = Node3D.new()
	lighting.set_script(Lighting)
	lighting.name = "Lighting"
	add_child(lighting)
	lighting.setup(flow,dressing)
	effects = Node3D.new()
	effects.set_script(Atmosphere)
	effects.name = "MotionAndDust"
	add_child(effects)
	effects.setup(flow,materials)
	round_visual = Node3D.new()
	round_visual.set_script(RoundPresentation)
	round_visual.name = "Presentation"
	add_child(round_visual)
	round_visual.setup(flow,materials)
	ready_for_qa = true
	print("PHASE7_VISUAL_READY meshes=",treated_meshes," details=",dressing.geometry_count)
