extends Control

@onready var label: Label = $AnimatedSprite2D/Label

var new_time

var shake = 0

var tween
var tween_created = false

func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_time_scaling_new_scale(time: int) -> void:
	tween_created = true
	#new_time = time
	#shake += 0.2
	#tween = create_tween().set_loops()
	label.text = str(time)
