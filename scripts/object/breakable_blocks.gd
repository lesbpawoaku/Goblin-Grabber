extends StaticBody2D

var collision : bool
var sprite : bool = true

func break_object():
	if collision:
		$CollisionShape2D.queue_free()
		collision = false
	if sprite:
		$Sprite2D.queue_free()
		sprite = false
	$CPUParticles2D.emitting = true
	await $CPUParticles2D.finished
	queue_free()
