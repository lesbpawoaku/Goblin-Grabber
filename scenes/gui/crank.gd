extends Control

@onready var tv: AnimatedSprite2D = $TV

@export var tutorial : bool
var new_time
var shake_amt = 2
var shake_duration = 0.4
var tween
var tween_created = false
var random_position : Vector2
func _ready():
	tv.play("1")
	$"11".hide()
func _process(delta: float) -> void:
	$"11".position = Vector2(randf_range(-130, -120), randf_range(25, 30))
	
func _on_time_scaling_new_scale(time: int) -> void:
	tween_created = true
	tv.play(str(time))
	if time == 11:
		$"11".show()
