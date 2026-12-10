extends Node2D
var time_scale = 1
var update_time : int
signal NormalMusic

signal newScale(time : int)


func _ready():
	print("this works")

func _on_timer_timeout() -> void:
	time_scale += 1
	print("scale time")
	print(time_scale)
	update_time = time_scale
	newScale.emit(update_time)
	
	if time_scale == 3:
		NormalMusic.emit()
		
