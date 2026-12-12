extends Node2D
@export var next_level_path : String
@onready var texture_rect: TextureRect = $TextureRect
var can_leave
var tween
var start_pos : float
var end_pos : float
func _ready():
	start_pos = global_position.y
	end_pos = start_pos - 20
	texture_rect.visible = false
	$Teleporter.monitoring = false
	$Sprite2D.modulate.a = 0.5

func _input(_event: InputEvent) -> void:
	if can_leave == true and Input.is_action_just_pressed("Confirm"):
		next_level()
		


func _on_power_switch_body_entered(body):
	if body.is_in_group("Treasure") and body.is_in_group("Thrown"):
		$Teleporter.monitoring = true
		$Sprite2D.modulate.a = 1.0
		body.queue_free()



func _on_area_2d_body_entered(body):
	
	
	if body.is_in_group("Player"):
		tween = create_tween().set_loops()
		texture_rect.visible = true
		get_tree().create_timer(2)
		can_leave = true
		
		#tweening
		texture_rect.position.y = -220
		tween.set_trans(Tween.TRANS_SINE)
		tween.set_ease(Tween.EASE_IN_OUT)
		tween.tween_property(texture_rect, "position:y", -180, 1)
		tween.tween_property(texture_rect, "position:y", -220, 1)
		
		if Input.is_action_pressed("Confirm"):
			next_level()
			
		#var current_scene_file = get_tree().current_scene.scene_file_path \\\\ old code for changing scenes b4 export var
		#var next_level_number = current_scene_file.to_int() + 1
		#var next_level_path = "res://levels/level_" + str(next_level_number) + ".tscn"
			
func _on_teleporter_body_exited(_body: Node2D) -> void:
	texture_rect.visible = false
	can_leave = false
	tween.kill()
	

func next_level():
	var player = get_tree().get_first_node_in_group("Player")
	
	
	get_tree().change_scene_to_file("res://levels/" + str(next_level_path) + str(".tscn"))
