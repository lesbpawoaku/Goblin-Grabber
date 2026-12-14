extends CharacterBody2D
var movements = 0
var direction: Vector2
var moving = false
var timer = 0
var speed = 1700
var state = "roaming"
const BLOOD = preload("uid://bx5rrol383y3w")
@onready var marker_2d = $Node2D/Marker2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	match state:
		"roaming":
			timer += 1
			if timer >= 15:
				timer = 0
				do_movement()
			if direction and moving:
				global_position += direction * speed * delta
			
			move_and_slide()
		"shooting":
			timer += 1
			match timer:
				40:
					state = "roaming"
				10:
					shoot()
				20:
					shoot()
				30:
					shoot()
		"dead":
			$DamageBox.get_child(0).disabled = true
			velocity.y += 30
			rotate(1)
			move_and_slide()
			
			await get_tree().create_timer(5).timeout
			queue_free()
			

	

func do_movement():
	var player = get_tree().get_first_node_in_group("Player")
	direction = global_position.direction_to(player.global_position + Vector2(randf_range(-30, 30),randf_range(-100, -900)))
	movements += 1
	match movements:
		1: 
			$AnimateSymbol2D.play("gobsquito-idle")
			moving = true
		2:
			moving = false
			timer += 5
		3:
			moving = true
		4:
			moving = false
			timer += 5
		5:
			moving = true
			direction = -direction
		6:
			moving = true
			
		7:
			moving = false
		8:
			moving = true
			direction = global_position.direction_to(player.global_position + Vector2(randf_range(-30, 30),randf_range(-1000, -1100)))
		9:
			$AnimateSymbol2D.play("gobsquito-shoot")
			moving = false
			movements = 0
			timer = 0
			state = "shooting"
			
		
func shoot():
	var projectileNode = BLOOD.instantiate()
	
	get_tree().current_scene.add_child(projectileNode)
	projectileNode.global_position = marker_2d.global_position
	
	var player = get_tree().get_first_node_in_group("Player")
	projectileNode.direction = global_position.direction_to(player.global_position + Vector2(randf_range(-400, 400), 0))

func die():
	$AnimateSymbol2D.play("gobsquito-death")
	state = "dead"
	velocity.y = -800
	$VisibleOnScreenEnabler2D.queue_free()
	
func _on_area_2d_area_entered(area):
	if not area.is_in_group("Projectile"):
		if area.is_in_group("Deadly") and not is_in_group("Dead") and not area.owner.is_in_group("Gobsquito"):
			add_to_group("Dead")
			area.owner.add_to_group("Dead")
			die()
		if area.is_in_group("Explosion") and not is_in_group("Dead"):
			area.owner.remove_from_group("Deadly")
			remove_from_group("Deadly")
			add_to_group("Dead")
			die()
		if area.is_in_group("Deadly") and area.owner.is_in_group("Thrown") and not is_in_group("Dead"):
			add_to_group("Dead")
