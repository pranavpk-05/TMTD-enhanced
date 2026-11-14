extends Node

var graph := AStar3D.new()
var actor: CharacterBody3D
var player: SlicePlayer
var rejected_edges: Array = []
var points: Array[Vector3] = [Vector3(0,0,-9),Vector3(0,0,-13),Vector3(0,0,-16),Vector3(0,0,-19.5),Vector3(0,0,-23),Vector3(2.8,0,-19.5),Vector3(5,0,-19.5),Vector3(7.3,0,-19.5),Vector3(7.3,0,-22.7),Vector3(-3,0,-19.5),Vector3(-5,0,-19.5),Vector3(-7,0,-19.5),Vector3(2.8,0,-22.7)]

func clear_segment(from: Vector3, to: Vector3) -> bool:
	var shape := CapsuleShape3D.new()
	shape.radius = .27
	shape.height = 1.65
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = Transform3D(Basis(), from + Vector3(0,.9,0))
	query.motion = to - from
	query.collision_mask = 1
	query.exclude = [actor.get_rid(), player.get_rid()]
	var result := actor.get_world_3d().direct_space_state.cast_motion(query)
	return result.size() == 2 and result[0] >= .99

func build() -> void:
	for index in points.size():
		graph.add_point(index, points[index])
	for edge in [[0,1],[1,2],[2,3],[3,4],[3,5],[5,6],[6,7],[7,8],[3,9],[9,10],[10,11],[5,12]]:
		if clear_segment(points[edge[0]],points[edge[1]]):
			graph.connect_points(edge[0],edge[1])
		else:
			rejected_edges.append(edge)

func route(from: Vector3, desired: Vector3) -> PackedVector3Array:
	var start := graph.get_closest_point(from)
	var finish := graph.get_closest_point(desired)
	var path := graph.get_point_path(start,finish)
	var local := Vector3(desired.x,0,desired.z)
	if not path.is_empty() and allowed(local) and clear_segment(points[finish],local):
		path.append(local)
	if path.size() > 1 and clear_segment(from,path[1]):
		path.remove_at(0)
	return path

func allowed(point: Vector3) -> bool:
	var p := Vector2(point.x,point.z)
	return Rect2(-1.2,-23.6,2.4,15.6).has_point(p) or Rect2(-7.3,-20.1,10.1,1.3).has_point(p) or Rect2(2.5,-23.5,5.1,4.9).has_point(p)
