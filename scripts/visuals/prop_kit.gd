extends Node3D

# Batch decorative geometry per material and per room. No collision or interaction.
var batches: Dictionary = {}
var instance_total := 0

func box(point: Vector3, size: Vector3, material: Material, turn := Vector3.ZERO) -> void:
	add_shape("box", Transform3D(Basis.from_euler(turn).scaled_local(size),point),material)

func pipe(a: Vector3, b: Vector3, radius: float, material: Material) -> void:
	var offset := b-a
	var basis := Basis(Quaternion(Vector3.UP,offset.normalized())).scaled_local(Vector3(radius,offset.length(),radius))
	add_shape("pipe",Transform3D(basis,(a+b)*.5),material)

func add_shape(kind: String, pose: Transform3D, material: Material) -> void:
	var key := kind + str(material.get_instance_id())
	if not batches.has(key):
		batches[key] = {"kind":kind,"material":material,"poses":[]}
	batches[key].poses.append(pose)
	instance_total += 1

func label(text: String, point: Vector3, turn := Vector3.ZERO, size := .003) -> Label3D:
	var node := Label3D.new()
	node.text = text
	node.position = point
	node.rotation = turn
	node.font_size = 48
	node.pixel_size = size
	node.modulate = Color(.83,.8,.63)
	node.outline_size = 3
	node.visibility_range_end = 14
	add_child(node)
	return node

func flush() -> void:
	for batch in batches.values():
		var mesh: PrimitiveMesh
		if batch.kind == "box":
			var cube := BoxMesh.new()
			cube.size = Vector3.ONE
			mesh = cube
		else:
			var cylinder := CylinderMesh.new()
			cylinder.top_radius = 1
			cylinder.bottom_radius = 1
			cylinder.height = 1
			cylinder.radial_segments = 12
			cylinder.rings = 1
			mesh = cylinder
		mesh.material = batch.material
		var multi := MultiMesh.new()
		multi.transform_format = MultiMesh.TRANSFORM_3D
		multi.mesh = mesh
		multi.instance_count = batch.poses.size()
		for index in batch.poses.size():
			multi.set_instance_transform(index,batch.poses[index])
		var instance := MultiMeshInstance3D.new()
		instance.multimesh = multi
		instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(instance)
	batches.clear()
