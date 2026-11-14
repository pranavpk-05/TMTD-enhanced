extends RefCounted

# Render-only bevels derived from Godot's indexed BoxMesh. Preserve face winding,
# UVs and collider owners; share geometry by size/radius.
var cache: Dictionary = {}

func rounded_box(size: Vector3, radius := .025) -> ArrayMesh:
	var key := str(size)+str(radius)
	if cache.has(key):
		return cache[key]
	var cube := BoxMesh.new()
	cube.size = size
	cube.subdivide_width = 4
	cube.subdivide_height = 4
	cube.subdivide_depth = 4
	var arrays := cube.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var bevel := minf(radius,minf(size.x,minf(size.y,size.z))*.35)
	var inner := size*.5-Vector3.ONE*bevel
	for index in vertices.size():
		var point := vertices[index]
		var nearest := point.clamp(-inner,inner)
		var normal := (point-nearest).normalized()
		vertices[index] = nearest+normal*bevel
		normals[index] = normal
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
	cache[key] = mesh
	return mesh

func add_box(parent: Node3D, point: Vector3, size: Vector3, mat: Material, radius := .025) -> MeshInstance3D:
	var model := MeshInstance3D.new()
	model.mesh = rounded_box(size,radius)
	model.position = point
	model.material_override = mat
	parent.add_child(model)
	return model
