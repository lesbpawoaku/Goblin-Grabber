extends State
class_name WizardGoblinGrabbed

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../RotationNode/AnimateSymbol2D"
@onready var damage_box: Area2D = $"../../DamageBox"
# Called when the node enters the scene tree for the first time.
func Enter():
	$"../../CharacterBody2D/CollisionShape2D".disabled = true
	animate_symbol_2d.play("wizardgoblin-grabbed")
	animate_symbol_2d.loop = true
	damage_box.monitoring = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	if Entity.is_in_group("Grabbed"):
		var direction = Input.get_axis("Left", "Right")
		if direction == -1:
			animate_symbol_2d.flip_h = false
		elif direction == 1:
			animate_symbol_2d.flip_h = true
	elif Entity.is_in_group("Thrown") and Entity.is_on_floor():
		Transitioned.emit(self, "wizardgoblinidle")
	elif Entity.is_in_group("Dead"):
		Transitioned.emit(self, "wizardgoblindead")
	
