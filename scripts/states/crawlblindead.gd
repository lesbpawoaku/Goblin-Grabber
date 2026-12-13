extends State
class_name CrawlblinDead

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"
@onready var floor_collision: CollisionShape2D = $"../../FloorCollision"
@onready var ray_cast_right: RayCast2D = $"../../RayCastRight"
@onready var ray_cast_left: RayCast2D = $"../../RayCastLeft"

var knockback_dir
var knockback : bool

# Called when the node enters the scene tree for the first time.
func Enter():
	$"../../AudioStreamPlayer2D".play()
	Entity.velocity = Vector2(0, 0)
	animate_symbol_2d.play("crawlblin-dead")
	floor_collision.disabled = true
	if animate_symbol_2d.flip_h == true:
		animate_symbol_2d.flip_h = false
	else:
		animate_symbol_2d.flip_h = true
		
	# Knockback
	knockback_dir = get_direction()
	knockback = true
	
	if knockback == true:
		Entity.velocity.y = -500
		Entity.velocity.x = 700 * knockback_dir
		knockback = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	
	pass
func get_direction():
	if animate_symbol_2d.flip_h == true: return -1
	else: return 1
