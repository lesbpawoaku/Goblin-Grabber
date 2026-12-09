extends State
class_name GrabbedState

@export var Entity : CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func Enter():
	animated_sprite_2d.play("grabbed")
	print("Hi im grabbed")
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	
	if Entity.is_in_group("Thrown") and Entity.is_on_floor():
		Transitioned.emit(self, "crawblinwalk")

	#if thrown and colliding with enemy:
		#kill	
	
