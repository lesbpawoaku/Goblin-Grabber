extends CharacterBody2D	
var player
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	remove_from_group("Dead")
	if is_on_floor():
		add_to_group("Grabbable")
		velocity = Vector2(0, 0)
	elif not is_in_group("Grabbed"):
		$FloorCollision.disabled = false
		velocity.y += 55
	if is_in_group("Grabbed"):
		$FloorCollision.disabled = true
	move_and_slide()
	if is_in_group("Grabbed"):
		player = get_tree().get_first_node_in_group("Player")
		player.anchored = true
	else:
		if is_in_group("Thrown"):
			player.anchored = true
			add_to_group("Deadly")
		else:
			remove_from_group("Deadly")

		
	

		
