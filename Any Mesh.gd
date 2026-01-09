extends Node3D

func _ready():
	# Create a new MeshInstance node
	var mesh_instance = MeshInstance3D.new()
	
	# Generate the mesh
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.add_vertex(Vector3(0, 0, 0))
	st.add_vertex(Vector3(1, 0, 0))
	st.add_vertex(Vector3(0, 1, 0))
	st.add_triangle_fan([0, 1, 2])
	st.generate_normals()
	var mesh = st.commit()
	
	# Assign the mesh to the MeshInstance node
	mesh_instance.mesh = mesh
	
	# Position the MeshInstance node
	mesh_instance.translate(Vector3(0, 0, 5))  # Move it 5 units along the Z-axis
	
	# Add the MeshInstance node to the scene
	add_child(mesh_instance)
