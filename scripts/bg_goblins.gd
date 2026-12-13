extends Node2D
var starting_position
var rand_position
var final_position
var goblin
@onready var anim: AnimateSymbol2D = $Anim

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = randf_range(10, 30)
	anim.loop = true
	reposition()
	
func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(1, 2)
	run()
	
func reposition():
	anim.loop = true
	rand_position = randf()
	if rand_position > 0.5:
		global_position.x = 2100
		final_position = -200
		anim.flip_h = false
	else:
		anim.flip_h = true
		global_position.x = -200
		final_position = 2100
		
	goblin = int(round((randf_range(1, 3))))
	if goblin == 3:
		anim.play("backgroundgoblinyosoy")
	else:
		anim.play("backgroundgoblin" + str(goblin))
	
func run():
	var tween = create_tween()
	tween.tween_property(self,"global_position:x", final_position, 0.8)
	await tween.finished
	reposition()
