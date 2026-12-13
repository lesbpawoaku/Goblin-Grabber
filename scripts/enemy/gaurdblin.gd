extends CharacterBody2D
@onready var rotation_node = $RotationNode


var state = "idle"
var home = position
var detected = false
var direction = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	print(home)
	var player = get_tree().get_first_node_in_group("Player")
	velocity.x = 500
	move_and_slide()
	
	if direction > 0:
		rotation_node.scale.x = -1
	elif direction < 0:
		rotation_node.scale.x = 1
	
	
	if detected and state != "attacking":
		state = "gaurding"
	match state:
		"idle":
			pass
		"gaurding":
			direction = global_position.direction_to(player.global_position)
			velocity.x = 50 * direction.x
			move_and_slide()
		"giving up":
			velocity.x = 30 * direction.x
			direction = global_position.direction_to(home)
			if global_position in range(home - 20, home + 20):
				state = "idle"
			move_and_slide()
		"attacking":
			pass







func _on_detection_area_body_entered(body):
	if body.is_in_group("Player"):
		detected = true


func _on_detection_area_body_exited(body):
	if body.is_in_group("Player"):
		detected = false
