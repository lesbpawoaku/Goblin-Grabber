extends State
class_name CrawlblinSpike

@export var Entity : CharacterBody2D
@onready var cooldown_timer: Timer = $"../../CooldownTimer"
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"
var spike_frames 

# Called when the node enters the scene tree for the first time.
func Enter() -> void:
	spike_frames = 0
	animate_symbol_2d.speed_scale = 1.4
	
	animate_symbol_2d.play("crawlblin-spike")
	cooldown_timer.start()
	
func Physics_Update(_delta: float):
	spike_frames += 1
	if spike_frames >= 20:
		$"../../SpikeHitbox".monitoring = true
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "crawlblindead")
	
	if cooldown_timer.is_stopped():
		animate_symbol_2d.speed_scale = 1
		Transitioned.emit(self, "crawlblinwalk")
	elif Entity.is_in_group("Grabbed"):
		animate_symbol_2d.speed_scale = 1
		Transitioned.emit(self, "crawlblingrabbed")
