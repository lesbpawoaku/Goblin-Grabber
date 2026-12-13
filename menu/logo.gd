extends TextureRect

func _on_timer_timeout() -> void:
	var tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "rotation", deg_to_rad(15), 2)
	tween.tween_property(self, "rotation", deg_to_rad(-15), 2)
