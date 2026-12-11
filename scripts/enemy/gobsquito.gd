extends CharacterBody2D
var movements = 0
var direction: Vector2
var moving = false
var timer = 0
var speed = 1700

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	timer += 1
	if timer == 10:
		timer = 0
		do_movement()
	if direction and moving:
		global_position += direction * speed * delta
		look_at(global_position + direction)
	
	move_and_slide()
func do_movement():
	var player = get_tree().get_first_node_in_group("Player")
	direction = global_position.direction_to(player.global_position + Vector2(randf_range(-30, 30),randf_range(-100, -800)))
	movements += 1
	match movements:
		1: 
			moving = true
		2:
			moving = false
			timer += 5
		3:
			moving = true
		4:
			moving = false
			timer += 5
		5:
			moving = true
			direction = -direction
		6:
			moving = true
			
		7:
			moving = false
		8:
			moving = true
			movements = 0
		
