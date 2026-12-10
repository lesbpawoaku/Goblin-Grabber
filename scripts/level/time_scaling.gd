extends Node2D
var time_scale = 1
var update_time : int
signal NormalMusic

signal newScale(time : int)

func _on_timer_timeout() -> void:
	if time_scale < 11:
		time_scale += 1
		update_time = time_scale
		newScale.emit(update_time)
	
	if time_scale == 4:
		NormalMusic.emit()
		
