extends Control

@onready var label: Label = $AnimatedSprite2D/Label
var new_time = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_time_scaling_new_scale(time: int) -> void:
	new_time = time
	label.text = str(time)
