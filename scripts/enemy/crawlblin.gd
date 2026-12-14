extends CharacterBody2D
class_name Crawlblin
@onready var floor_collision: CollisionShape2D = $FloorCollision


func _physics_process(delta: float) -> void:
	
	if is_in_group("Grabbable"):
		velocity.y += 75
		move_and_slide()
	if is_on_floor():
		velocity = Vector2(0,0)
	
	if not is_on_floor() and is_in_group("Thrown"):
		velocity += get_gravity() * delta
		move_and_slide()
		
#chatgbt how do i codce



func _on_enemy_detection_area_entered(area: Area2D) -> void:
	if not area.is_in_group("Projectile"):
		# Enemy on Enemy
		if area.is_in_group("Deadly") and is_in_group("Thrown") and not is_in_group("Dead"):
			add_to_group("Dead")
			area.owner.add_to_group("Dead")
			
		# Explosion on Enemy
		if area.is_in_group("Explosion") and not is_in_group("Dead"):
			area.owner.remove_from_group("Deadly")
			remove_from_group("Deadly")
			add_to_group("Dead")
		
		if area.is_in_group("Deadly") and area.owner.is_in_group("Thrown") and not is_in_group("Dead"):
			add_to_group("Dead")
