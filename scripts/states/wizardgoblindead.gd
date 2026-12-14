extends State
class_name WizardGoblinDead

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../RotationNode/AnimateSymbol2D"
@onready var floor_collision: CollisionShape2D = $"../../Floor Collision"

var knockback_dir
var knockback : bool

# Called when the node enters the scene tree for the first time.
func Enter():
	$"../../AudioStreamPlayer2D".play()
	$"../../DamageBox".queue_free()
	owner.velocity = Vector2(0, 0)
	animate_symbol_2d.play("wizardgoblin-dead")
	floor_collision.disabled = true
	if animate_symbol_2d.flip_h == true:
		animate_symbol_2d.flip_h = false
	else:
		animate_symbol_2d.flip_h = true
	
	
	
	# Knockback
	knockback_dir = -get_direction()
	knockback = true
	
	if knockback == true:
		owner.velocity.y = -500
		owner.velocity.x = 700 * knockback_dir
		knockback = false
	
	deathqueue()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	pass
func get_direction():
	if animate_symbol_2d.flip_h == true: return 1
	else: return -1

func deathqueue():
	await get_tree().create_timer(5).timeout
	Entity.queue_free()
