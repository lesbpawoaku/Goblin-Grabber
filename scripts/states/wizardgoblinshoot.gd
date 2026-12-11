extends State
class_name WizardGoblinShoot

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"
@onready var rotation_node: Node2D = $"../../RotationNode"
@onready var marker_2d: Marker2D = $"../../RotationNode/Marker2D"

const WIZARDPROJECTILE = preload("uid://dgxsadsvsugui")

var isShooting = false

# Called when the node enters the scene tree for the first time.
func Enter():
	animate_symbol_2d.play("wizardgoblin-shoot")
	animate_symbol_2d.loop = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	
	if animate_symbol_2d.frame == 2:
		_create_projectile()
		
	if not isShooting:
		shoot()
	
	if isShooting:
		return
func shoot():
	isShooting = true
	
		
func _create_projectile():
	var projectileNode = WIZARDPROJECTILE.instantiate()
	
	var player = get_tree().get_first_node_in_group("Player")
	projectileNode.direction = owner.global_position.direction_to(player.global_position)
	
	get_tree().current_scene.add_child(projectileNode)
	projectileNode.global_position = marker_2d.global_position
	
	_set_animation()
func _set_animation():
	var player = get_tree().get_first_node_in_group("Player")
	
	if not player: return
	
	var playerPosition = player.global_position
	var direction = owner.global_position.direction_to(playerPosition)
	
	if direction.x > 0:
		rotation_node.scale.x = 1
	elif direction.x < 0:
		rotation_node.scale.x = -1

func _on_animate_symbol_2d_animation_finished() -> void:
	if animate_symbol_2d.playing == true:
		isShooting = false
	pass # Replace with function body.
