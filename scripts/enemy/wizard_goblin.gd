extends StaticBody2D

@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animate_symbol_2d.play("wizardgoblin-idle")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animate_symbol_2d.loop = true
	pass
