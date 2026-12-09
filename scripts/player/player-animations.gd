extends AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if owner.direction == 1 and owner.crouching == false:
		play("walk")
		flip_h = false
	elif owner.direction == -1 and owner.crouching == false:
		play("walk")
		flip_h = true
	else:
		if owner.crouching == true:
			play("duck")
<<<<<<< Updated upstream
=======
		elif Input.is_action_just_pressed("Jump"):
			play("hold-idle")
>>>>>>> Stashed changes
		else:
			play("duck")
