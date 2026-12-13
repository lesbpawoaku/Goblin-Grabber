extends ColorRect
@export var FadeInTime: float
@export var FadeOutTime: float
@export var WaitTime: float
var tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	fade()
	
func fade():
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_symbol_changed() -> void:
	if $"../Player/Animation".symbol == "wd-idlehold":
		tween = create_tween()
		tween.tween_property(self, "modulate:a", 1, 0)
		tween.tween_interval(WaitTime)
		tween.tween_property(self, "modulate:a", 0, FadeInTime)
		get_tree().create_timer(0.1).timeout.connect(queue_free)
