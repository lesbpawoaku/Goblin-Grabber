extends State
class_name WizardGoblinIdle

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../RotationNode/AnimateSymbol2D"
@onready var projectile_timer: Timer = $"../../Projectile timer"

# Called when the node enters the scene tree for the first time.
func Enter():
	$"../../Floor Collision".disabled = false
	$"../../DamageBox".monitoring = true
	$"../../CharacterBody2D/CollisionShape2D".disabled = false
	animate_symbol_2d.play("wizardgoblin-idle")
	animate_symbol_2d.loop = true
	projectile_timer.start()
@onready var rotation_node: Node2D = $"../../RotationNode"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	var player = get_tree().get_first_node_in_group("Player")
	var direction = owner.global_position.direction_to(player.global_position)
	
	if direction.x > 0:
		rotation_node.scale.x = -1
	elif direction.x < 0:
		rotation_node.scale.x = 1
	
	if Entity.is_in_group("Grabbed"):
		Transitioned.emit(self, "wizardgoblingrabbed")
		
	if projectile_timer.is_stopped():
		Transitioned.emit(self, "wizardgoblinshoot")
		
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "wizardgoblindead")
	pass
