extends ColorRect
@export var FadeInTime: float
@export var FadeOutTime: float
var tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 1.0
	fade()
	
func fade():
	tween = create_tween()
	tween.tween_property(self, "modulate:a", 0, FadeInTime)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
