extends Control

@export var load_scene : PackedScene
@export var load_time : float = 0.5
@export var fade_in_time : float = 1.5
@export var pause_time : float = 1
@export var fade_out_time : float = 0.5
@onready var splash_screen: TextureRect = $CenterContainer/TextureRect
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fade()

func fade() -> void:
	splash_screen.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_interval(load_time)
	tween.tween_property(splash_screen, "modulate:a", 1.0, fade_in_time)
	tween.tween_interval(pause_time)
	tween.tween_property(splash_screen, "modulate:a", 0, fade_out_time)
	tween.tween_interval(load_time)
	await tween.finished
	get_tree().change_scene_to_file("res://menu/main_menu.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
