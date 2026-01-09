extends Node

var debug_mesh: ImmediateMesh
var debug_material: SpatialMaterial

func _init():
	debug_mesh = ImmediateMesh.new()
	debug_material = SpatialMaterial.new()
	debug_material.flags_unshaded = true
	debug_material.flags_use_point_size = true
	debug_material.albedo_color = Color.blue

	var debug_instance = MeshInstance.new()
	debug_instance.mesh = debug_mesh
	debug_instance.material_override = debug_material
	add_child(debug_instance)

func visualize_normals(target_mesh: Mesh, length: float = 0.1):
	debug_mesh.clear_surfaces()
	debug_mesh.surface_begin(Mesh.PRIMITIVE_LINES)

	var mdt = MeshDataTool.new()
	mdt.create_from_surface(target_mesh, 0)

	for i in range(mdt.get_vertex_count()):
		var vertex = mdt.get_vertex(i)
		var normal = mdt.get_vertex_normal(i)
		
		debug_mesh.surface_add_vertex(vertex)
		debug_mesh.surface_add_vertex(vertex + normal * length)

	debug_mesh.surface_end()
