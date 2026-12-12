extends StaticBody2D
var enabled = true
var queued = false
var in_area = false
@onready var animated_sprite_2d = $AnimatedSprite2D


#func _physics_process(_delta):
#	if in_area and enabled and $Timer.is_stopped():
#		$Timer.start()
#		animated_sprite_2d.play("shaking")
#		queued = false

func _on_area_2d_body_entered(body):
	if body.is_in_group("Player") and body.is_on_floor():
		in_area = true
		if enabled:
			$Timer.start()
		
func _on_area_2d_body_exited(body):
	if  body.is_in_group("Player"):
		if enabled:
			call_deferred("close")
		in_area = false

func _on_timer_timeout():
	match enabled:
		true:
			open()
		false:
			if in_area:
				close()
				shake()
			else:
				close()
			
func open():
	animated_sprite_2d.play("falling")
	$CollisionShape2D.disabled = true
	enabled = false
	$Timer.start(1)
	
func close():
	animated_sprite_2d.play("normal")
	$CollisionShape2D.disabled = false
	enabled = true
	
func shake():
	$Timer.start()
	animated_sprite_2d.play("shaking")
