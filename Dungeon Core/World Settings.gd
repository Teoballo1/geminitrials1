extends Node





# color code == specific block type      (list of matched codes to blocks, for conversions in the image to mesh script)


# there is functions for both noise to pixel
# and pixel to mesh
#name, color, weight
#environmental stat preferences?


# can't i just pull the whole dictionary as a varible and use it as needed?

var blockcount = 2

var color_to_blocktype = {
	"orangeblock": {		 													# orangeblock (name is not needed)?
		"color": Color8(200, 100, 0),
		"spawn weight": 50,
		"env stats": Vector3(0,0,0),
		},
		
	"other": {
		"color": Color8(0, 0, 0),
	},
	"air": {
		"color": Color8(0, 0, 0),
	},
}



#postion is the number key, name is the label, color is the data in the dict




#var existingblocksnum = 2

#var block0 = "orange"
#var blockcolor0 = Color8(250, 100, 0)



#var block1 = "not orange"
#var blockcolor1 = Color8(200, 100, 0)




#i could have a colors dictionary and block data dict?

#data a block needs
# texture, durability, color code




#problem, the flexible get node isn't working theirfore the correct data type is not passed
