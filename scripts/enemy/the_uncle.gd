extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func take_damage():
	print("domage taken")

func _on_area_2d_area_entered(area):
	if area.is_in_group("Deadly") and not is_in_group("Dead"):
		add_to_group("Dead")
		area.owner.add_to_group("Dead")
		take_damage()
	if area.is_in_group("Explosion") and not is_in_group("Dead"):
		area.owner.remove_from_group("Deadly")
		remove_from_group("Deadly")
		add_to_group("Dead")
		take_damage()
