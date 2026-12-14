extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direction = -1
var explo_timer = 0
var explo_time = 200
var explosion = preload("res://scenes/objects/explosion.tscn").instantiate()
var just_grabbed = false
var just_thrown = false
var exploded = false
var goblindead = false
var explodesoon = false

@onready var animation = $AnimatedSprite2D
@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D


func _ready():
	$GobrocketFall.freeze = true
	$GobrocketFall/Gobrocketfall.hide() 
	$Area2D/CollisionShape2D.disabled = true
	
	
	
	
func _physics_process(_delta):
	
	explo_timer += 1
	if explo_timer > explo_time:
		explode()
	if direction == -1:
		animate_symbol_2d.flip_h = false
		$Area2D.position.x = -60
	elif direction == 1:
		animate_symbol_2d.flip_h = true
		$Area2D.position.x = 60
		
	if is_in_group("Thrown"):
		if not just_thrown:
			velocity.x = 100 * direction
			explo_timer = 0
			just_thrown = true
		#if animate_symbol_2d.symbol != "rocket-flashing":
			#animate_symbol_2d.play("rocket-flame")
		velocity.y = 0
		if abs(velocity.x) > 600: velocity.x += 15 * direction
		
	
	
	
	if not is_in_group("Grabbed"):
		if velocity.x < 600:
			velocity.x += 15 * direction
			velocity.y = 0
			if goblindead == false:
				if explodesoon == true:
					animate_symbol_2d.play("rocketgoblin-fly-flashing")
				else:
					animate_symbol_2d.play("rocketgoblin-fly")
			else:
				if explodesoon == true:
					animate_symbol_2d.play("rocket-flashing")
				else:
					animate_symbol_2d.play("rocket-flame")
		if explo_timer == 20:
			$Area2D/CollisionShape2D.disabled = false
		move_and_slide()
	else:
		if not just_grabbed:
			animate_symbol_2d.play("rocket-flame")
			goblindead = true
			$GobrocketFall.freeze = false
			$GobrocketFall/Gobrocketfall.visible = true
			$GobrocketFall.reparent(get_tree().current_scene)
			
			explo_timer = 0
			just_grabbed = true
		$Area2D/CollisionShape2D.disabled = true
		var player = get_tree().get_first_node_in_group("Player")
		if str(animate_symbol_2d.symbol) != "rocket-flashing":
			animate_symbol_2d.play("rocket-flashing")
		direction = player.facing
		
	if explo_timer == explo_time - 50:
		explodesoon = true
func explode():
	if not exploded:
		exploded = true
		add_child(explosion)
		#get_node("Explosion").scale = Vector2(0.5, 0.5)
		get_node("Explosion").reparent(get_tree().current_scene)
		if get_parent().is_in_group("Player"):
			get_parent().holding = false
		queue_free()

func _on_area_2d_area_entered(area):
	if not area.is_in_group("Ignorable") and not area.is_in_group("Explosion"):
		call_deferred("explode")
