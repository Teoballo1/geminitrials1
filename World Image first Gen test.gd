extends Node3D

# this script will be redundent once Random World Image is complete (its contents will be moved)


var image
var identifier = -1
var blockcolor = Color8(200, 100, 0) # this will represent dirt
var blockcolor2 = Color8(0, 0, 0)


func _on_timer_timeout():
	
	for y in 20:
		
		identifier = identifier+1
		if identifier <= 0:
			image = Image.create(250,250,false,Image.FORMAT_RGB8)
			
		else:
			var identifierstring = str(identifier)
			image.save_png("res://World Image Files/"+identifierstring + ".png")
			image = Image.create(250,250,false,Image.FORMAT_RGB8)
			
		for x in 249:
			for z in 249:
				
				var blocktypetemp = randi() % 2
				
				if blocktypetemp == 1:
					image.set_pixel(x,z,blockcolor.to_rgba32())
				else:
					image.set_pixel(x,z,blockcolor2.to_rgba32())



#ill consider this script complete, and focus on the editing script, as i need that to understand this
# mesh gen, then editing
