extends CharacterBody2D

@onready var animate_symbol_2d: AnimateSymbol2D = $"../../RotationNode/AnimateSymbol2D"
@export var Entity : CharacterBody2D 
@onready var ray_cast_2d: RayCast2D = $RayCast2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_in_group("Grabbable"):
		velocity.y += 10
		move_and_slide()
	if is_on_floor():
		velocity = Vector2(0,0)

	if not is_on_floor() and is_in_group("Thrown"):
		velocity += get_gravity() * delta
		move_and_slide()
		
	# targeting
	

func _on_enemy_detection_area_entered(area: Area2D) -> void:
	if area.is_in_group("Deadly") and is_in_group("Thrown") and not is_in_group("Dead"):
		add_to_group("Dead")
		area.owner.add_to_group("Dead")
	if area.is_in_group("Explosion") and not is_in_group("Dead"):
		area.owner.remove_from_group("Deadly")
		remove_from_group("Deadly")
		add_to_group("Dead")
