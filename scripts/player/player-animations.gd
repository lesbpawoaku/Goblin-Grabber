extends AnimateSymbol2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if owner.direction == 1 and owner.crouching == false:
		
		flip_h = false
	elif owner.direction == -1 and owner.crouching == false:
		play("wd-walk")
		flip_h = true
	else:
		if owner.crouching == true:
			play("duck")
		elif Input.is_action_just_pressed("Jump"):
			play("wd-jump")
		else:
			play("wd-idle")
