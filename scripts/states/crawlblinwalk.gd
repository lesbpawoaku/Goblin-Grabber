extends State
class_name EnemyIdle
var direction = -1
@export var Entity: CharacterBody2D

@onready var ray_cast_right: RayCast2D = $"../../RayCastRight"
@onready var ray_cast_left: RayCast2D = $"../../RayCastLeft"
@onready var spike_timer: Timer = $"../../SpikeTimer"
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"


func Enter():
	spike_timer.start()
	
	$"../../SpikeHitbox".monitoring = false
	animate_symbol_2d.play("crawlblin-walk")
	animate_symbol_2d.loop = true
	$"../../DamageBox".monitoring = true
	pass

func Physics_Update(_delta: float):
	if ray_cast_right.is_colliding():
		direction = -1
	if ray_cast_left.is_colliding():
		direction = 1
	if direction == -1:
		animate_symbol_2d.flip_h = true
	else:
		animate_symbol_2d.flip_h = false
	
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "crawlblindead")
	
	if not Entity.is_in_group("Grabbed"):
		if spike_timer.is_stopped(): 
			Transitioned.emit(self, "crawlblinspike")
		else:
			owner.position.x += (5 * direction)	
	else:
		Transitioned.emit(self, "crawlblingrabbed")
