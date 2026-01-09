extends MeshInstance3D


	# what i should do, is read this script next to a new empty one and write it all out logically from the start

	#when checking a block that isn't supposed to be in respective chunk, check appropriate neihbor

var chunkdict = {
	"chunk_verticies_0_0" : PackedVector3Array([]),   #Vector3(0,1,0), vert of shame...
	"chunk_indicies_0_0" : PackedInt32Array([]),   
	"chunk_normals_0_0" : PackedVector3Array([]),
	
	}
# chunk dict append "chunk_verticies_ + str(count)"
#[chunk1 = blocks and verticies]

#var blocktypes := PackedVector3Array([])	#color value (key to blocktypes)
#var verticies := PackedVector3Array([])
#var indicies := PackedInt32Array([])         # both blocktypes and indicies created on direct mesh gen # verts are too but first

var blocklocation

var countblock = 0
var countvert = 0
var counter = 0
var countmesh = 0

var filled = 0

var corner1               
var corner2
var corner3
var corner4
var corner5
var corner6
var corner7
var corner8

var image
var texture_path
var maptexture
var height_y
var lastimage

var block
var lowerimage
var upperimage

var coordsvar #= Vector3(0,0,0) #*

var mftt

var meshface= {
	meshvert1 = Vector3(),
	meshvert2 = Vector3(),
	meshvert3 = Vector3(),
	meshvert4 = Vector3(),
}

var secondarymeshface1
var secondarymeshface2
var nontargetmeshface


#moved up post dev
var chunknum = Vector3(0,0,0)		#(1-100 options)


#testing
func _ready():
	#blockhasbeenmodified("place", Vector3(30,1,10))
	pass



func blockhasbeenmodified(placeorbreak, coords):
	#print(coords)
	coordsvar = coords
	
	#for count in 100: # 100 chunks of 25x25   #why am i doing this? for 100? i'm not generating entire world
		# every time a block mod is called, do this count 100 times... probably very wrong
		
		#i do this because there will be 100 chunks if the world contains 250x250 b and a chunk is 10x10
		# uh... no, but leave it for now, it should be 10, for chunks of 25
	var chunkz = coords.z / 10
	var chunkx = coords.x / 10
	height_y = coords.y
	#print(chunkz)
	chunknum.z = int(floor(chunkz))
	chunknum.x = int(floor(chunkx))
	#print(chunknum.x)
		
	#the key, and the door creator
	if not "chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z) in chunkdict:
		chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)] = PackedVector3Array([])
		chunkdict["chunk_indicies_" + str(chunknum.x) + "_" + str(chunknum.z)] = PackedInt32Array([])
		
	blocklocation = coords
		
	
	#vert coord displacement      #corners 1 through 8 (labeled properly)
	corner1 = coords + Vector3(0.5,0.5,0.5)               #*       
	corner2 = coords + Vector3(0.5, 0.5, -0.5)
	corner3 = coords + Vector3(0.5, -0.5, 0.5)
	corner4 = coords + Vector3(0.5, -0.5, -0.5)
	corner5 = coords + Vector3(-0.5, 0.5, 0.5)
	corner6 = coords + Vector3(-0.5, 0.5, -0.5)
	corner7 = coords + Vector3(-0.5, -0.5, 0.5)
	corner8 = coords + Vector3(-0.5, -0.5, -0.5)   
	
	
	#load correct world image that will need to be modified, as said by above... err, a full chunk contains all world images
	# image that needs to be loaded is dependent on y axis, alright
	
	
	if lastimage != "res://World Image Files/"+ str(height_y) +".png":

		print("coordsvar")
		texture_path = "res://World Image Files/"+ str(height_y +1) +".png"
		maptexture= load(texture_path)
		image = maptexture.get_image()
		lastimage = "res://World Image Files/"+ str(height_y) +".png"
		
		
		
		#just duplicate so less potential for bugs, lower img and upper img for checking if blocks air
		var texture_path1 = "res://World Image Files/"+ str(height_y +0) +".png"
		var maptexture1= load(texture_path1)
		lowerimage = maptexture1.get_image()
		
		var texture_path2 = "res://World Image Files/"+ str(height_y +2) +".png"
		var maptexture2= load(texture_path2)
		upperimage = maptexture1.get_image()
		
		#print(coordsvar)
		#print("res://World Image Files/"+ str(height_y) +".png")
		#print(chunkdict["chunk_verticies_0_0"])
		#might not actually need huge changes.. its just lost somewhere before here
	
	# also load in above and below layers, for mesh air validation
	#create chunkverticies#  , to decide on block being modifieds selected chunk
	#p or b activeate
	
		#this now at bottom instead
	if placeorbreak == "place":
		#print(chunkdict["chunk_verticies_1_1"]) #gets here # nothing is being applied...
		#print("chunk_verticies_" + str(chunknum.x))
		blockhasbeenplaced()
			
	elif placeorbreak == "break":
		blockhasbeenbroken()

	else:
		print("wut (placeorbreak unknown)")
	
	
func blockhasbeenplaced():
	
	#pass
	#coordsvar needs to be added manually
	#print(coords)  # /  this now works  \\\coords only gets inputed a single time?!?!
	#print(chunkdict)       # solution, just merge the two scripts instead of awkwardly calling from another... uh but..
	cull()            # normally when modifying blocks the data needs to come from elsewhere
							# maybe i should check for modifications directly, and use a queue system instead of direct input
							# the important changes are the images afterall... i could just say img coords has been changed?
							# like command to do task, vs given task and do it according to self
	
	#here needs the actual mesh updates, stated below, tomorrows task is figuring out the proper line positions
func blockhasbeenbroken():
	pass
	#cull

func cull(): # once this is done everything can smoothly fall into place
	var blockinquestion = coordsvar
	
	# 1 and 2, access the correct image from their y coord, then use the base coords
	# 3 to 6 just convert to vector2 with their x and y coords and access the given image
	
	#dictionary instead of var
	var pixeldict = {   #:
	pixel1 = blockinquestion,					#Vector2(blockinquestion.x, blockinquestion.z),	 #up 1, then down 1
	pixel2 = blockinquestion,      				#they only need to use getpixel differently, not 3d stuffs
	
	pixel3 = blockinquestion + Vector3(1,0,0),
	pixel4 = blockinquestion + Vector3(-1,0,0),    #should be vector2   # technically not doing 3d.. 
	pixel5 = blockinquestion + Vector3(0,1,0),      #but i need to access top and bot still... 
	pixel6 = blockinquestion + Vector3(0,-1,0),
		
	}
	
	#var pixel1 = Vector2(blockinquestion.x, blockinquestion.z)	 #up 1, then down 1
	#var pixel2 = Vector2(blockinquestion.x, blockinquestion.z)      				#they only need to use getpixel differently, not 3d stuffs
	
	#var pixel3 = Vector2(blockinquestion.x, blockinquestion.z) + Vector2(1,0)
	#var pixel4 = Vector2(blockinquestion.x, blockinquestion.z) + Vector2(-1,0)    #should be vector2   # technically not doing 3d.. 
	#var pixel5 = Vector2(blockinquestion.x, blockinquestion.z) + Vector2(0,1)      #but i need to access top and bot still... 
	#var pixel6 = Vector2(blockinquestion.x, blockinquestion.z) + Vector2(0,-1)      #just load the top and bot images as well?
														 #
	for noth in 6:# check all
		
		
		countblock=countblock+1
		if countblock == 6:
			countblock = 1
		
		var texture_path = "res://World Image Files/"+ str(countblock) +".png"  # this is not counts job, its chunk job?
		var maptexture= load(texture_path)
		var image = maptexture.get_image()
		
		var pixeltarget = pixeldict["pixel" + str(countblock)]
							#bug here pixel get needs 2 args, pixel not nums
		
		if countblock == 1:
			block = upperimage.get_pixel(pixeltarget.x, pixeltarget.z)
		elif countblock == 2:
			block = lowerimage.get_pixel(pixeltarget.x, pixeltarget.z)
		else:
			if pixeltarget.x == -1 or pixeltarget.z == -1:
				block == $"../../WorldSettings".color_to_blocktype["air"]["color"]
			else:
				block = image.get_pixel(pixeltarget.x, pixeltarget.z)   #should be vector2 #its looking at non existant air blocks


		if block == $"../../WorldSettings".color_to_blocktype["air"]["color"]: # or transparent? not sure yet
			var chunkname = chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)]
			
			var chunkdatatomodify = chunkname #chunkdict[chunkname]
			
			
			
			# make this an array instead
			var verticies = {
			verticie1 = blockinquestion + Vector3(0.5,0.5,0.5), # the modified blocks verticies
			verticie2 = blockinquestion + Vector3(-0.5,0.5,-0.5),     #x,y,z
			verticie3 = blockinquestion + Vector3(-0.5,0.5,0.5),        #*  
			verticie4 = blockinquestion + Vector3(0.5,0.5,-0.5),
			verticie5 = blockinquestion + Vector3(0.5,-0.5,0.5),
			verticie6 = blockinquestion + Vector3(-0.5,-0.5,-0.5),
			verticie7 = blockinquestion + Vector3(-0.5,-0.5,0.5),
			verticie8 = blockinquestion + Vector3(0.5,-0.5,-0.5),
			}
			
			
			 # should i take the difference between modified block and target neib and cut between to 0.5 
			# seperate lower level ---
			
			for n in 8:
				var should_break
				if should_break == true:
					should_break = false
					countvert = 0
					counter = 0
					break
					
				countvert = countvert+1
				if countvert == 8:
					countvert = 1
				
				var thing = abs(verticies["verticie" +str(countvert)] - pixeltarget) # + count
			
				# there is a specific difference it should be, no need to mesure each of them
				if counter >= 4:
					counter = 0
				if thing.x >= 0.5 and thing.y >= 0.5 and thing.z >= 0.5:
					# it is one of the verticies next to the neihbor
					counter = counter+1
					meshface["meshvert"+str(counter)] = verticies["verticie" +str(countvert)]
					
					# there is not 8 faces, there is 8 verticies, so this should not be in this loop
					
					#finally actually add the mesh - but should i add the whole square at once?
					# temp holding block, to later add to mesh instance, with indi
			var targetmeshface = meshface["meshvert1"]          # issue because i haven't added anything to meshface yet... i also don't know what should be added yet... store this in other vert
					#this top meshface has a var, because the lower script need not check it
			meshface["meshvert2"] 
			meshface["meshvert3"]
			meshface["meshvert4"]
					
					#print(meshface["meshvert1"]) #*
					#print(meshface["meshvert3"])  #these values are supposed to vary wildly based on the coord input
					
					
					#if countmesh == 1: #make var for it if used
					#	countmesh = 0   #if num too
					# what data am i supposed to be taking?, 
					
					#ok so there are 4 values to check, then i need to access the meshface value with count?
					#the two things i'm calculating have the same source to begin with...
					# i think the data is supposed to be modded by one of the vert or block things, but its not in place
					#one of these two is grabbed from the wrong place, there should be a correct variable
					
					
					
#input = coordsvar (static block) + coordsvar+4verticie adjustments (the meshverts above)

					# !do i even need this? why can't i just randomly use the base things (yes i do)
					# because if i don't then i don't have the correct order to load the verticies in and my code breaks
					# the purpose is purely to order them by their coords
			var first = targetmeshface + Vector3(1,0,0)
			var second = targetmeshface + Vector3(0,1,0)
			var third = targetmeshface + Vector3(0,0,1)
			var first1 = targetmeshface + Vector3(-1,0,0)
			var second1 = targetmeshface + Vector3(0,-1,0)
			var third1 = targetmeshface + Vector3(0,0,-1)
			
			# if the difference of one number is 1, then the second number and third number would be the same
			# the opposite would just be diff by 2, thats all
					
					#first
			#print(first)
			#print(meshface["meshvert2"])
					#*
							# it did not work because i was looking for a difference of 0.5 rather then the proper 1
			#for z in 3:
			# nums to compare are, primarymesh, to the 3 others
			#var val1 = Vector3(1,0,0)
			#var atargetmeshface = Vector3(0,0,0)
			#print(val1.x)
			#print(atargetmeshface.x +1)
			#print("----")
			#if val1.x == targetmeshface.x +1 or val1.x == targetmeshface.x -1:
			#	print("yes")
			
			
			if meshface["meshvert2"] == first or meshface["meshvert2"] == second or meshface["meshvert2"] == third or meshface["meshvert2"] == first1 or meshface["meshvert2"] == second1 or meshface["meshvert2"] == third1:
				if filled == 0:
					secondarymeshface1 = meshface["meshvert2"]
					filled = 1
				elif filled == 1:
					secondarymeshface2 = meshface["meshvert2"]
					filled = 0
			else:
				nontargetmeshface = meshface["meshvert2"]
			#second
			
			if meshface["meshvert3"] == first or meshface["meshvert3"] == second or meshface["meshvert3"] == third or meshface["meshvert3"] == first1 or meshface["meshvert3"] == second1 or meshface["meshvert3"] == third1:
				if filled == 0:
					secondarymeshface1 = meshface["meshvert3"]
					filled = 1
				elif filled == 1:
					secondarymeshface2 = meshface["meshvert3"]
					filled = 0
			else:
				nontargetmeshface = meshface["meshvert3"]
			#third
			
			if meshface["meshvert4"] == first or meshface["meshvert4"] == second or meshface["meshvert4"] == third or meshface["meshvert4"] == first1 or meshface["meshvert4"] == second1 or meshface["meshvert4"] == third1:
				if filled == 0:
					secondarymeshface1 = meshface["meshvert4"]
					filled = 1
				elif filled == 1:
					secondarymeshface2 = meshface["meshvert4"]
					filled = 0
			else:
				nontargetmeshface = meshface["meshvert4"]

						
			#print(secondarymeshface1)
			#print(secondarymeshface2)
			#print(nontargetmeshface)
			#print(first)
			#print(meshface["meshvert4"])
			#print("---")
			#print(filled)
					
					
					
					# coordinates are big themselves, so its difficult to compare by minus or plus
					# i should use abs, and compare them to eachother directly
					# there would be two that are greater and two less then.. one both as complete opposite
					# a difference of 1 variable for the neis i need, and two variables for the oppo
					







#purpose of the above, spit out the ordered verticies to be used for indicies

						# i am comparing #* #*
						# ... base coordinate values to modified verticie values, for 1 face, to order them, i have one so far
			#if meshvertx doesnt exist in appended state...
			# i can order the coords in appropriate positions and instead of using find directly check the
			# location it should be, this is also more optimal for my lower find code
			# do i want to make the array a dictionary? ... er still a problem to search
			
			#new trials ------------------------
			# First, create an array and a Dictionary for the chunk if they don't exist

			# the core of what i actually need to do would be, every time i append a thing just save it in some var
			# then check it before appending a thing again
			# what data structure would i want to use though? it would hold all the verticies but only 1 copy
			# denying others entry... technically the vert thing itself should take this role, but then i need
			# to mess around with its data structure
			# this is actually a matter of every coordinate being placed, not just the chunk ones
			# so ill go with seperate which is fine 
			
			#-----------------------------
			
			chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(meshface["meshvert1"])
			chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(meshface["meshvert2"])
			chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(meshface["meshvert3"])
			chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(meshface["meshvert4"])
					#print(meshface)
					
					# if option is null, don't use it yet, and only use indicies once all options are something
					#* tomorrows target to clean up
						
						#but what are my next steps?
						#after wrapping this up, i should have functional mesh gen, if not go to genmush button, and, w img to blocks
						#then the actual world randomization, then the divine soul, then usable skills and player/npc actions.
			var t1
			var s1
			var s2 
			var nt1
					
			var theindicie1
			var theindicie2
					
					
			if targetmeshface != null:
				t1 = chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].find(targetmeshface)
			if secondarymeshface1 != null:
				s1 = chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].find(secondarymeshface1)
			if secondarymeshface2 != null:
				s2 = chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].find(secondarymeshface2)
			if nontargetmeshface != null:
				nt1 = chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].find(nontargetmeshface)
					#print(nontargetmeshface)
			if t1 != null and s1 != null and s2 != null and nt1 != null:
				
				var chunk_key = "chunk_indicies_" + str(chunknum.x) + "_" + str(chunknum.z)
				chunkdict[chunk_key].append_array([t1, nt1, s1, nt1, s1, s2])
				#chunkdict[chunk_key].append_array([t1, nt1, s1, nt1, s1, s2]) #1,2,3, 2,3,4
				#chunkdict[chunk_key].append_array([t1, s1, s2, nt1, s2, s1])
				
				
				# Usage: new thing that just calls an upper function
#		#		calculate_and_store_chunk_normals(chunknum, targetmeshface, secondarymeshface1, secondarymeshface2, nontargetmeshface, chunkdict)
				#calculate_and_store_chunk_normals(chunknum, t1, s1, s2, nt1, chunkdict)
				
				
				
				
				
				
				# new addon, for normals calc, getting replaced with ai temp
		#		var chunk_key2 = "chunk_normals_" + str(chunknum.x) + "_" + str(chunknum.z)
		#		var face1 = (s1 - t1).cross(s2 - t1).normalized()
		#		var face2 = (s2 - nt1).cross(s1 - nt1).normalized()
				
		#		chunkdict[chunk_key2].append_array([face1, face2])
				#make normals here too?
				# i need the finished indicies of a face
				
				
				
				
				#chunkdict[chunk_key].append_array([t1, s1, s2, nt1, s2, s1]) 
				#the problem should be something wrong with the upwards calcs
				#... multiple of the same coord?
				
				#theindicie1 = Vector3(t1,s1,s2)
				#theindicie2 = Vector3(nt1,s2,s1)
				#chunkdict["chunk_indicies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(theindicie1)
				#chunkdict["chunk_indicies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(theindicie2)
				#print("madeitbot")
				#print(theindicie1)
						
			if counter == 4:
				var difshould_break = true
						#print(targetmeshface)
						#possibly, calling the dict with nothing is creating the nulls
						#current prob, 0,1,14
					
					

		else:
			pass # second step repeat (this is for break)



# this disabled for now...
# down here is after the fact, the normals calculation
func calculate_and_store_chunk_normals(chunknum, t1, s1, s2, nt1, chunkdict):
	var chunk_key = "chunk_normals_" + str(chunknum.x) + "_" + str(chunknum.z)
	
	# Calculate face normals
	var face1_normal = (s1 - t1).cross(s2 - t1).normalized()
	var face2_normal = (s2 - nt1).cross(s1 - nt1).normalized()
	
	# Initialize the normals array for this chunk if it doesn't exist
	if not chunkdict.has(chunk_key):
		chunkdict[chunk_key] = PackedVector3Array()
	
	# Append normals for each vertex of both faces
	# Face 1: t1, s1, s2
	chunkdict[chunk_key].append(face1_normal)
	chunkdict[chunk_key].append(face1_normal)
	chunkdict[chunk_key].append(face1_normal)
	
	# Face 2: nt1, s2, s1
	chunkdict[chunk_key].append(face2_normal)
	chunkdict[chunk_key].append(face2_normal)
	chunkdict[chunk_key].append(face2_normal)







					
									  
					 #the order value of target and secondaries

					#i could potentially just connect them at random... pick a first then do the others by proximity to it?
					#i'll arbitrarily set a top corner of a face as the target, and the vert that overlaps
					#will be the vert that starts, it will be a diagonal line (where the tri split is)
					
					#chunkdict["chunk_verticies_" + str(chunknum.x) + "_" + str(chunknum.z)].append(meshface) #meshface else?
					
					#break out and reset everything from here
					
			
			
			
			
			
			
			# cut for now
		#	for none in 8:
		#		countvert = countvert+1
		#		if countvert == 8:
		#			countvert = 1
				
		#		var verttocheck = "verticie" + str(countvert)
		#		var blockneih = image.getpixel(verttocheck) # no get pixel? mesh? , only target specific face? how
				
		#		if blockneih:
					
				
				
				
				
			
	#		chunkdatatomodify.append()
			
			
			#place correct mesh... based on the position of the air block being looked at
			#access verts and indis in var
	#		indicies
			
			
			

			

		#verticies
	#	chunkdict
		#there are many potential chunkdicts, each holds - chunk indentifier: verticies array, indicies array	as 1 and 2
		#to store 2 bits of data within a dict, i need to make 2 dicts within existing
		



		#world image file, its needed in higher mesh?. get_pixel(pixel1)
		#no i don't think so, this is where all the modification happens






# decide on correct chunk
# decide on correct block location
# add the block coords to the 8 corner modifiers for verts

# for break, check if the chunk contains those values .. and check the neihboring blocks.. 
# first, because by the positions you already know the verts that need mod
# add flatly to the coords for each relavent block... 8? need to calculate
# if blocks relavent to the vert exist, do not remove the vert, pass

# for place, if chunk contains those values                             # may also need to debug the costs for potential failures
# then pass
# else, then add them























