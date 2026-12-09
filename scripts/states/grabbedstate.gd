extends State
class_name GrabbedState

@export var Entity : CharacterBody2D

func Enter():
	print("Hi im grabbed")
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	
	if Entity.is_in_group("Thrown") and Entity.is_on_floor():
		Transitioned.emit(self, "crawblinwalk")

	#if thrown and colliding with enemy:
		#kill	
	
