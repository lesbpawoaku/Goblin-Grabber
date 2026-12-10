extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direction = 0

func _ready():
	$RigidBody2D.freeze = true
	$RigidBody2D/Sprite2D.hide() 
	
	
func _physics_process(delta):
	if direction == 1:
		$AnimatedSprite2D.flip_h = true
		$DamageBox.position.x = 60
	else:
		$AnimatedSprite2D.flip_h = false
		$DamageBox.position.x = -60
		
	if is_in_group("Thrown"):
		$AnimatedSprite2D.play("thrown")
		velocity.y = 0
		if velocity.x > 600: velocity.x += 2 * direction
	
	
	
	if not is_in_group("Grabbed"):
		if velocity.x < 600:
			velocity.x -= 15
			velocity.y = 0
		move_and_slide()
	else:
		var player = get_tree().get_first_node_in_group("Player")
		$AnimatedSprite2D.play("grabbed")
		$RigidBody2D.freeze = false
		$RigidBody2D/Sprite2D.visible = true
		direction = player.facing
	
	


func _on_damage_box_body_entered(body):
	queue_free()
