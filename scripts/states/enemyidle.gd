extends State
class_name EnemyIdle
var direction = 1
@export var enemy: CharacterBody2D

@onready var ray_cast_right: RayCast2D = $"../../RayCastRight"
@onready var ray_cast_left: RayCast2D = $"../../RayCastLeft"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
@onready var spike_timer: Timer = $"../../SpikeTimer"

func Enter():
	spike_timer.start()
	animated_sprite_2d.play("walk")
	print("hi i entered")
	pass

func Physics_Update(delta: float):
	const SPEED = 60
	if ray_cast_right.is_colliding():
		animated_sprite_2d.flip_h = true
		direction = -1
	if ray_cast_left.is_colliding():
		animated_sprite_2d.flip_h = false
		direction = 1
	if spike_timer.is_stopped():
		Transitioned.emit(self, "crawblinspike")
	else:
		enemy.position.x += (4 * direction)
