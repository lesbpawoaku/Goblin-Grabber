extends State
class_name WizardGoblinShoot

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../RotationNode/AnimateSymbol2D"
@onready var rotation_node: Node2D = $"../../RotationNode"
@onready var marker_2d: Marker2D = $"../../RotationNode/Marker2D"
@onready var projectile_cooldown: Timer = $"../../ProjectileCooldown"

const WIZARDPROJECTILE = preload("uid://dgxsadsvsugui")

var isShooting = false

# Called when the node enters the scene tree for the first time.
func Enter():
	animate_symbol_2d.play("wizardgoblin-shoot")
	animate_symbol_2d.loop = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	var player = get_tree().get_first_node_in_group("Player")
	var direction = owner.global_position.direction_to(player.global_position)
	
	if not isShooting:
		if animate_symbol_2d.frame == 2:
			isShooting = true
			_create_projectile()
	
	if direction.x > 0:
		rotation_node.scale.x = -1
	elif direction.x < 0:
		rotation_node.scale.x = 1
		
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "wizardgoblindead")
		
func _create_projectile():
	var projectileNode = WIZARDPROJECTILE.instantiate()
	
	get_tree().current_scene.add_child(projectileNode)
	projectileNode.global_position = marker_2d.global_position
	
	var player = get_tree().get_first_node_in_group("Player")
	projectileNode.direction = owner.global_position.direction_to(player.global_position)
	

func _on_animate_symbol_2d_animation_finished() -> void:
	isShooting = false
	Transitioned.emit(self, "wizardgoblinidle")
