extends State
class_name CrawblinSpike

@export var enemy : CharacterBody2D
@onready var cooldown_timer: Timer = $"../../CooldownTimer"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

# Called when the node enters the scene tree for the first time.
func Enter() -> void:
	animated_sprite_2d.play("death")
	cooldown_timer.start()
	
func Physics_Update(_delta: float):
	if cooldown_timer.is_stopped():
		Transitioned.emit(self, "enemyidle")
		print("back to walk")
	else:
		print("waiting")
