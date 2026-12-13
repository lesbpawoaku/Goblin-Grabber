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
	
	if update_time == 10:
		NormalMusic.emit()
		
