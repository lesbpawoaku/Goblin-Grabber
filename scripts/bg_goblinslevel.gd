extends Node2D
var starting_position
var rand_position
var final_position
var goblin
@onready var anim: AnimateSymbol2D = $Anim
var camera
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera = owner.get_tree().get_first_node_in_group("Camera")
	$Timer.wait_time = randf_range(10, 30)
	anim.loop = true
	
func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(1, 2)
	run()
	
func reposition():
	anim.loop = true
	rand_position = randf()
	if rand_position > 0.5:
		global_position = camera.get_screen_center_position() + Vector2.RIGHT
		final_position = camera.get_screen_center_position() - Vector2.RIGHT
		anim.flip_h = false
	else:
		anim.flip_h = true
		global_position.x = camera.get_screen_center_position() - 200
		final_position = camera.camera.get_screen_center_position() + 2100
		
	goblin = int(round((randf_range(1, 2))))
	anim.play("backgroundgoblin" + str(goblin))
	
func run():
	var tween = create_tween()
	tween.tween_property(self,"global_position:x", final_position, 0.8)
	await tween.finished
	reposition()
