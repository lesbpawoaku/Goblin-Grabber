extends StaticBody2D
var enabled = true
var queued = false
@onready var animated_sprite_2d = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _physics_process(_delta):
	if queued and enabled and $Timer.is_stopped():
		$Timer.start()
		animated_sprite_2d.play("shaking")
		queued = false

func _on_area_2d_body_entered(body):
	if body.is_in_group("Player") and body.is_on_floor():
		queued = true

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
