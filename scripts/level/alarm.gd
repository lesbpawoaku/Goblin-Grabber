extends CanvasModulate

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()

func _on_time_scaling_new_scale(time: int) -> void:
	if time == 11:
		$Showtimer.start()


func _on_hidetimer_timeout() -> void:
	hide()
	$Showtimer.start()


func _on_showtimer_timeout() -> void:
	show()
	$Hidetimer.start()
