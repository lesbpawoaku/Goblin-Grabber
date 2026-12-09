extends State
class_name EnemyIdle
var direction = 1
@export var enemy: CharacterBody2D



@onready var ray_cast_right: RayCast2D = $"../../RayCastRight"
@onready var ray_cast_left: RayCast2D = $"../../RayCastLeft"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
@onready var spike_timer: Timer = $"../../SpikeTimer"

func Enter():
	print("crawblinwalk")
	spike_timer.start()
	animated_sprite_2d.play("walk")
	pass

func Physics_Update(delta: float):
	if ray_cast_right.is_colliding():
		animated_sprite_2d.flip_h = true
		direction = -1
	if ray_cast_left.is_colliding():
		animated_sprite_2d.flip_h = false
		direction = 1
		owner.velocity.y += 75 * delta
	
	if not enemy.is_in_group("Grabbed"):
		if spike_timer.is_stopped(): 
			Transitioned.emit(self, "crawblinspike")
		else:
			owner.position.x += (5 * direction)
		
	if enemy.is_in_group("Grabbed"):
		Transitioned.emit(self, "grabbedstate")
