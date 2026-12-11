extends State
class_name WizardGoblinIdle

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"
@onready var projectile_timer: Timer = $"../../Projectile timer"

# Called when the node enters the scene tree for the first time.
func Enter():
	animate_symbol_2d.play("wizardgoblin-idle")
	animate_symbol_2d.loop = true
	projectile_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	
	if Entity.is_in_group("Grabbed"):
		Transitioned.emit(self, "wizardgoblingrabbed")
		
	if projectile_timer.is_stopped():
		Transitioned.emit(self, "wizardgoblinshoot")
		
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "wizardgoblindead")
	pass
