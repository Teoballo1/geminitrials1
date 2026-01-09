extends Node3D

# verticies
# lines between?

# summoning


# system to place the verticies, according to the image file
#

#for?
#pixel 1 blocktype = x y (z layer) (coordinates in world)

#var orangeblocktype (world settings holds the blockname data) = get_pixel(1,1)
var WorldSettings
var spawnblock

var count=0
var image
var texture_path
var maptexture

var placeorbreak
var coords


func _ready():
	WorldSettings = $"../WorldSettings"

	spawnblock = preload("res://BlockTest.tscn")


#func _on_image_to_block_timer_timeout():
func loadtheworld():   # is still null
	
	for y in 1:  # y is 0, but kinda should be 1+ for testing
		print(y)
		count = count+1
		#texture = load_external_tex("res://World Image Files/"+ str(count) +".png", ImageScale)
		
		texture_path = "res://World Image Files/"+ str(count) +".png"
		maptexture= load(texture_path)
		
		#image = Image.new()
		image = maptexture.get_image()
		#var dog = image.get_size()
		#print(dog)
		
		
		#world image randomizer
		
		
		for x in 1: #249 same below
			print("z")
			for z in 51:
				
	
				for item in WorldSettings.color_to_blocktype:
					

					var blocktype = WorldSettings.color_to_blocktype[item]["color"]
					
					var pixel_color = image.get_pixel(x, y)
					#print(pixel_color)
					#print(blocktype)
					if pixel_color == blocktype:
						
		# mesh generation based on world settings data		# this below would call, modify block, with the coords
						placeorbreak = "place"
						coords = Vector3(x,1,z) #y = 1
						#print(coords)
						#await get_tree().create_timer(0.1).timeout
						$"../World mesh/Mesh Manager".blockhasbeenmodified(placeorbreak, Vector3(coords.x,coords.y,coords.z))
						#print(Vector3(coords.x,coords.y,coords.z))
						
					else:
						pass











# spawn mesh of the appropriate block type (it should contain a third var of data for this)
									# perhaps i can just use built in culling and not worry here
					
	
	
	
	
	
	
	
	
	
	
				#for blocktypes in WorldSettings.blocktypes:
				#	var currentblock = WorldSettings.blocktypes[blocktypes]
				#		if currentblock[0] == "res://World Image Files/1.png".get_pixel(x,y):
				#			pass
		
		# both for get pixel, and for check blocktypes?
		# get pixel should have priority, then cycle blocks
	
	
	
	
	
	
	
	
	
	
	
	
	
