extends State

class_name IdleState
@export var player = CharacterBody2D

# Called when the node enters the scene tree for the first time.
func Enter():
	print("enter idle state")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	if Input.is_action_pressed("Left") or Input.is_action_pressed("Right"):
		Transitioned.emit(self, "walkstate")
	elif Input.is_action_just_pressed("Jump"):
		Transitioned.emit(self, "jumpstate")
