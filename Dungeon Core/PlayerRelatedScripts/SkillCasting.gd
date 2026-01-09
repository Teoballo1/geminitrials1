extends Node


# Called when the node enters the scene tree for the first time.
func _unhandled_input(event):
	if event.is_action_pressed("CastSpell"):
		var spellscene = load("res://PlayerRelatedScripts/FireballSpell.tscn")
		var spellscene_instance = spellscene.instance()
		var downtorig = $"RigidBodyFireball" # problem?
		spellscene_instance.downtorig.castdirection
							  #??? eh?
		
