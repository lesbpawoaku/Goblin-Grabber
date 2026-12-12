extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func _on_body_entered(body: Node2D) -> void:
		if body.is_in_group("Player"):
			if body.velocity.y > 0:
				body.take_damage(1, false)




func _on_area_entered(area):
	if area.is_in_group("Deadly"):
		if area.owner.velocity.y > 100:
				area.owner.add_to_group("Dead")
