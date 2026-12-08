extends State
class_name GrabbedState

func Enter():
	owner.AnimatedSprite2D.play("grabbed")
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	pass
