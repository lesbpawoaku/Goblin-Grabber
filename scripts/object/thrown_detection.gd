extends Area2D

func _ready() -> void:
	pass


func check():
	if owner.is_in_group("Breakable"):
		owner.break_object()


func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("Projectile"):
		if area.owner.is_in_group("Thrown"):
			if area.owner.is_in_group("Enemy"):
				area.owner.add_to_group("Dead")
				area.owner.break_object()
				check()
			elif area.owner.is_in_group("Breakable"):
				area.owner.break_object()
				check()
			else:
				check()
