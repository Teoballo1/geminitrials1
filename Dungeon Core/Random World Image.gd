extends Node

var basenoise



func noiseisrandomized():
	basenoise = $SubViewportContainer/SubViewport
	
	await RenderingServer.frame_post_draw
	
	var capture = basenoise.get_viewport().get_texture().get_image()
	print(capture)

	# world images = capture.get_pixel(x,y both x 2)
	
	# ect, create image function



# randomize environmental stats 	(random asignment)																				(maybe based on universal position, based on real world) (could use extremity rating, so a desert... how about just random asignment)
var climate1 = randi() % 100
var climate2 = randi() % 100
var climate3 = randi() % 100

# pull the blocks of choice, based on weighting based on environmental stats
var blockdict = $"../WorldSettings".color_to_blocktype

var blockcount = $"../WorldSettings".blockcount

func _ready():
	pass





#use blockcount to know how many options there are
#... for loop through the dictionaries env stats, add up all vector3 variables, 
#give weights accordingly (arbitrary weighting based on proximity to/fatherest from ideal)
#exclude past chosen/already variables

#	for key in blockdict:
#		var value = dict[key]
#		doSomethingWith(key, value)


# save blocks of choice to variables, with name, color8, and base spawn weighting

# (begin pixel generation?) randomize, and end with FinalBlockType (utlize the block names and their weightings)

# (finalblocktype is = to the data holder of the block that has been chosen)
# getpixel(x,z) = FinalBlockType.color (out of name, color, and weight) (the old world image gen test logic)


















