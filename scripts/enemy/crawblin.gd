extends CharacterBody2D
class_name Crawblin
@onready var floor_collision: CollisionShape2D = $FloorCollision
@onready var collision_shape_2d: CollisionShape2D = $CharacterBody2D/CollisionShape2D

func _physics_process(delta: float) -> void:
	
	if not is_on_floor() and is_in_group("Thrown"):
		velocity += get_gravity() * delta
		move_and_slide()
	
#chatgbt how do i codce
