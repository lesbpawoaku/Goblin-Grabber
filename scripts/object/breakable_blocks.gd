extends StaticBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
var active : bool


func _on_thrown_detection_area_entered(area: Area2D) -> void:
	if not area.is_in_group("Projectile"):
		if area.owner.is_in_group("Thrown") and area.owner.is_in_group("Enemy"):
			area.owner.add_to_group("Dead")
			queue_free()
		if area.owner.is_in_group("Thrown") and area.owner.is_in_group("Breakable"):
			area.owner.break_object()
			area.owner.add_to_group("Broken")
			queue_free()
