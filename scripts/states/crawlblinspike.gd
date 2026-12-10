extends State
class_name CrawlblinSpike

@export var enemy : CharacterBody2D
@onready var cooldown_timer: Timer = $"../../CooldownTimer"
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"

# Called when the node enters the scene tree for the first time.
func Enter() -> void:
	owner.musicEasy.emit()
	$"../../SpikeHitbox".monitoring = true
	if $"../../SpikeHitbox".monitoring == true:
		print_debug("it worky")
	animate_symbol_2d.play("crawlblin-dead")
	cooldown_timer.start()
	
func Physics_Update(_delta: float):
	if cooldown_timer.is_stopped():
		Transitioned.emit(self, "crawlblinwalk")
	elif enemy.is_in_group("Grabbed"):
		Transitioned.emit(self, "crawlblingrabbed")
