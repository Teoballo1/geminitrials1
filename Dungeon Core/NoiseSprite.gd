extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	
	$".".texture.noise.seed = randi() % 10000

	print($".".texture.noise.seed)
	
	var ImageRandomizer = $"../../.."
	#ImageRandomizer.noiseisrandomized()

