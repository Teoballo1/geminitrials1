extends MeshInstance3D

var meshchunk1 = ArrayMesh.new()




func gen_mesh():
	var chunkdict = $"../Mesh Manager".chunkdict
	var verticies
	var indicies
	#var normals
	
	for x in 10:
		for z in 10:
			var chunkvert = "chunk_verticies_"+str(x)+"_"+str(z)
			var chunkind = "chunk_indicies_"+str(x)+"_"+str(z)
			#print("chunk_verticies_"+str(x)+"_"+str(z))
			if chunkvert in chunkdict and chunkind in chunkdict:
				verticies = chunkdict["chunk_verticies_0_0"]
				indicies = chunkdict["chunk_indicies_0_0"]
	#			normals = chunkdict["chunk_normals_0_0"]
	
	print("Verticies: ")
	print(chunkdict["chunk_verticies_0_0"])
	
	print("Indicies: ")
	print(chunkdict["chunk_indicies_0_0"])
	
#	print("Normals: ")
#	print(chunkdict["chunk_normals_0_0"])
	
	
	#for i in range(normals.size()):
	#	normals[i] = -normals[i]
	
	
	var array = []
	array.resize(Mesh.ARRAY_MAX)
	array[Mesh.ARRAY_VERTEX] = verticies
	array[Mesh.ARRAY_INDEX] = indicies
#	array[Mesh.ARRAY_NORMAL] = normals
	meshchunk1.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, array)
	mesh = meshchunk1

#	var material = StandardMaterial3D.new()
#	material.params_cull_mode = StandardMaterial3D.CULL_DISABLED
#	meshchunk1.override_material = material






func _unhandled_input(event):
	if event.is_action_pressed("Generate2"):
		var temp = "chunk_verticies_1_1"
		gen_mesh()
		
	if event.is_action_pressed("Generate1"):
		$"../../World Image to Blocks".loadtheworld()






