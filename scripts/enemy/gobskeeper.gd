extends CharacterBody2D


func _process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("Player")
	var direction = global_position.direction_to(player.global_position)
	
	if direction:
		global_position += direction * 200 * delta
	
	velocity.y += 10
	
	move_and_slide()


func _on_insta_kill_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
