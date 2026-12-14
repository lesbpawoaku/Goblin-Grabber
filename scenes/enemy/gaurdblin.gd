extends Node2D
@onready var rotation_node = $Enemy/RotationNode
@onready var enemy = $Enemy
@onready var animate_symbol_2d = $Enemy/RotationNode/AnimateSymbol2D


var state = "idle"
var detected = false
var direction = Vector2(0, 0)
var timer = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	$Enemy/DamageBox.monitoring = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	var player = get_tree().get_first_node_in_group("Player")
	
	if not enemy.is_on_floor():
		enemy.velocity.y += 100
	
	if direction.x > 0:
		rotation_node.scale.x = -1
	elif direction.x < 0:
		rotation_node.scale.x = 1
	
	
	if detected and state != "attacking" and state != "stunned":
		state = "gaurding"
	match state:
		"idle":
			pass
		"gaurding":
			direction = enemy.global_position.direction_to(player.global_position)
			enemy.velocity.x = 500 * direction.x
			enemy.move_and_slide()
			if not detected:
				state = "giving up"
		"giving up":
			direction = enemy.global_position.direction_to(position)
			enemy.velocity.x = 300 * direction.x
			if int(enemy.global_position.x) in range(global_position.x, global_position.x + 20):
				state = "idle"
			enemy.move_and_slide()
		"attacking":
			timer += 1
			match timer:
				1:
					animate_symbol_2d.play("guardblin-punch")
				3:
					$Enemy/DamageBox.monitoring = true
				20:
					$Enemy/DamageBox.monitoring = false
					animate_symbol_2d.play("guardblin-idle")
					state = "giving up"
					timer = 0
		"stunned":
			$Enemy/DamageBox.monitoring = false
			timer += 1
			match timer:
				8:
					animate_symbol_2d.flip_h = true
				16:
					animate_symbol_2d.flip_h = false
				24:
					animate_symbol_2d.flip_h = true
				32:
					animate_symbol_2d.flip_h = true
					$Enemy/DamageBox.monitoring = true
					state = "giving up"
		


func _on_detection_range_body_entered(body):
	if body.is_in_group("Player"):
		detected = true



func _on_detection_range_body_exited(body):
	if body.is_in_group("Player"):
		detected = false
		



func _on_hurt_body_entered(body):
	if body.is_in_group("Player"):
		state = "attacking"
		
		
	


func _on_punch_detection_area_entered(area):
	if area.is_in_group("Deadly") and is_in_group("Thrown") and not is_in_group("Dead"):
		area.owner.add_to_group("Dead")
		state = "stunned"
		timer = 0
	if area.is_in_group("Explosion") and not is_in_group("Dead"):
		area.owner.remove_from_group("Deadly")
		remove_from_group("Deadly")
		state = "stunned"
		timer = 0
