extends CharacterBody2D
@onready var animate_symbol_2d = $AnimateSymbol2D
var direction = 0
var JUMP_SPEED = 700

# Called when the node enters the scene tree for the first time.
func _ready():
	animate_symbol_2d.play("mushroom scared")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	if not is_in_group("Grabbed"):
		if is_on_floor() and direction:
			animate_symbol_2d.play("mushroomjump")
			velocity.x += 500 * direction
			if $RayLeft.is_colliding() or $RayRight.is_colliding():
				JUMP_SPEED += 700
			else:
				JUMP_SPEED = 700
			velocity.y = -JUMP_SPEED
		else:
			velocity.y += 75
		if abs(velocity.x) > 800:
			if is_on_floor(): velocity.x -= 10 * direction
			else: velocity.x -= 6 * direction
		elif abs(velocity.x) < 10 and not is_on_floor():
				velocity.x = 300 * direction
		
		velocity.x = clamp(100, 1200, abs(velocity.x)) * direction
		move_and_slide()
	else:
		var player = get_tree().get_first_node_in_group("Player")
		player.heal()
		player.holding = false
		queue_free()





func _on_area_2d_left_body_entered(body):
	if body == get_tree().get_first_node_in_group("Player"):
		direction = 1


func _on_area_2d_right_body_entered(body):
	if body == get_tree().get_first_node_in_group("Player"):
		direction = -1
