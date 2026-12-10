extends Area2D

func _ready():
	pass
	
func _physics_process(_delta: float) -> void:
	pass



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.take_damage(0.5, false)
