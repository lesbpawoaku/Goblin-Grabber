extends Node2D
@export var timer_toggle : bool
@export var scale_speed : float
var current_time : int = 1
var update_time : int = 1
signal NormalMusic

signal newScale(time : int)
func _ready() -> void:
	if timer_toggle == true:
		$Timer.start()
		$Timer.wait_time = scale_speed


func _on_timer_timeout() -> void:
	if update_time < 11:
		update_time += current_time
		newScale.emit(update_time)
	
	
	else:
		if update_time == 5:
			NormalMusic.emit()
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		update_time += 1
		newScale.emit(update_time)
		NormalMusic.emit()
