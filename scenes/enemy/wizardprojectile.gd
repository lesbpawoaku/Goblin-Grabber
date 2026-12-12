extends Area2D

@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D

var direction: Vector2
var speed = 800.0

func _ready():
	get_tree().create_timer(5).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	if direction:
		global_position += direction * speed * delta
		look_at(global_position + direction)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.take_damage(2, false)
		
		queue_free()
