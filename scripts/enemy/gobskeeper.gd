extends CharacterBody2D

@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D

func _process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("Player")
	var direction = global_position.direction_to(player.global_position)
	
	if direction:
		global_position += direction * 200 * delta
	
	#if direction > 1:
	#	animate_symbol_2d.flip_h = false
	#else:
		#animate_symbol_2d.flip_h = true
	
	velocity.y += 10
	
	move_and_slide()


func _on_insta_kill_body_entered(body: Node2D) -> void:
	body.instakill()
