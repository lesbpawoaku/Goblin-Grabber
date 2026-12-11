extends StaticBody2D
var enabled = true
@onready var animated_sprite_2d = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _on_area_2d_body_entered(body):
	if body.is_in_group("Player"):
		if enabled and body.is_on_floor() and $Timer.is_stopped():
			$Timer.start()
			animated_sprite_2d.play("shaking")
			
func _on_timer_timeout():
	match enabled:
		true:
			animated_sprite_2d.play("falling")
			$CollisionShape2D.disabled = true
			enabled = false
			$Timer.start(1)
		false:
			animated_sprite_2d.play("normal")
			$CollisionShape2D.disabled = false
			enabled = true
