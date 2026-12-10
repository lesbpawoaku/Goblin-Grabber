extends Node2D
var timer = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	add_to_group("Explosion")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	timer += delta
	if timer > 0.5: 
		queue_free()
