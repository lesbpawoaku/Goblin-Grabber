extends Control

@onready var tv: AnimatedSprite2D = $TV
@onready var crank_goblin: AnimateSymbol2D = $CrankGoblin

@export var tutorial : bool
var cranktimes = 0
var infcrank = false
var crankspeed : float = 1.0

var random_position : Vector2
func _ready():
	tv.play("1")
	$"11".hide()
func _process(delta: float) -> void:
	$"11".position = Vector2(randf_range(-130, -120), randf_range(25, 30))
	
func _on_time_scaling_new_scale(time: int) -> void:
	crank_fall()
	tv.play(str(time))
	if time == 11:
		$"11".show()
		infcrank = true

func crank_fall():
	crankspeed += 0.3
	crank_goblin.offset.x = 0
	crank_goblin.offset.y = 0
	crank_goblin.loop = false
	crank_goblin.play("crankgoblin-fall")
	
func crank_rise():
	crank_goblin.speed_scale = 1
	cranktimes = 0
	crank_goblin.offset.x = 30
	crank_goblin.offset.y = 100
	crank_goblin.loop = false
	crank_goblin.play("crankgoblin-rise")

func _on_crank_goblin_animation_finished() -> void:
	if crank_goblin.symbol == "crankgoblin-fall":
		crank_goblin.offset.x = 28.18
		crank_goblin.offset.y = 564.26
		crank_goblin.loop = true
		crank_goblin.play("crankgoblin-crank")
	if crank_goblin.symbol == "crankgoblin-crank":
		if infcrank == true:
			crank_goblin.speed_scale = 5
		else:
			crank_goblin.speed_scale = crankspeed
			await get_tree().create_timer(3).timeout
			crank_rise()
