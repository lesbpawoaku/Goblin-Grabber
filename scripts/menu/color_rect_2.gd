extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_symbol_changed() -> void:
	if $"../Player/Animation".symbol == "wd-idlehold":
		visible = true
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 1, 0)
		tween.tween_property(self, "modulate:a", 0, 0.5)
		get_tree().create_timer(0.5).timeout.connect(queue_free)
