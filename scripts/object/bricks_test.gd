extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	if is_in_group("Grabbed"):
		$CollisionShape2D.disabled = true
	
	if not is_on_floor() and is_in_group("Thrown"):
		velocity += get_gravity() * delta
		move_and_slide()
		$CollisionShape2D.disabled = false
