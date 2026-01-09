@tool
extends MeshInstance3D

@export var update = false

var meshverticies
#

var meshchunk1 = ArrayMesh.new()


var blocktype := "null"


var verticies := PackedVector3Array(
	[
	Vector3(0,1,0),            #real coords        # mesh generation, can be different from verticie and indicie gen
	Vector3(1,1,0),                                # gen mesh can have a function that tells it what chunk to gen
	Vector3(1,1,1),                                # after that specific vert and indi has been changed
	Vector3(0,1,1),                                # just generate 100 empty chunks off the bat?
												   # i guess placeblock could generate the meshinstances when they don't yet exist
	]                                              # #if chunkvalue doesn't exist, start new, gen mesh can be flexible
)
	
var indices := PackedInt32Array(
	[
		0,1,2,
		0,2,3
		
	]
)


func _ready():
	gen_mesh()
	
func gen_mesh():			 # update mesh? manually call gen_mesh when needed (upon every change..)
	
	var array = []
	array.resize(Mesh.ARRAY_MAX)
	array[Mesh.ARRAY_VERTEX] = verticies
	array[Mesh.ARRAY_INDEX] = indices
	meshchunk1.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, array)
	mesh = meshchunk1
	
	
	
	# rough for now, example script
	
	

	
