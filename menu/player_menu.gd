extends Node2D

@onready var animation: AnimateSymbol2D = $Animation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.loop = false
	animation.play("wd-crouchsuperjump")


func _on_animation_animation_finished() -> void:
	if animation.symbol == "wd-crouchsuperjump":
		print("hi")
