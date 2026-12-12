extends Node2D



func _ready():
	$Teleporter.monitoring = true
	$Sprite2D.modulate.a = 0.5


func _on_power_switch_body_entered(body):
	if body.is_in_group("Treasure"):
		print("teleporp")
		$Teleporter.monitoring = false
		$Sprite2D.modulate.a = 1.0
		body.queue_free()



func _on_area_2d_body_entered(body):
	if body.is_in_group("Player"):
		var current_scene_file = get_tree().current_scene.scene_file_path
		var next_level_number = current_scene_file.to_int() + 1
		
		var next_level_path = "res://levels/level_" + str(next_level_number) + ".tscn"
		get_tree().change_scene_to_file(next_level_path)
