extends Node2D
var starting_position
var rand_position
@onready var anim: AnimateSymbol2D = $Anim

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = randf_range(10, 30)
	anim.loop = true
	reposition()
	
func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(10, 30)
	run()
	reposition()


func reposition():
	anim.loop = true
	rand_position = randf()
	if rand_position > 0.5:
		global_position.x = 2100
	else:
		global_position.x = -40
		
	var goblin = round((randf_range(1, 2)))
	anim.play("backgroundgoblin" + str(goblin))
	print(anim.symbol)
func run():
	pass
