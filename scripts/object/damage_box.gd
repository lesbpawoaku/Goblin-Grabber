extends Area2D

func _ready():
	add_to_group("Damage")
	
func _physics_process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		
		pass
