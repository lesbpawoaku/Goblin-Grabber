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

@onready var animation = $AnimatedSprite2D
@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D


func _ready():
	$GobrocketFall.freeze = true
	$GobrocketFall/Gobrocketfall.hide() 
	$CanvasLayer/Control/Panel/DangerWarning.modulate.a = 0.5
	$Area2D/CollisionShape2D.disabled = true
	$CanvasLayer/Control/Panel/DangerWarning.position.y
	
	
	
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
		if str(animate_symbol_2d.symbol) != "rocket-flashing":
			animate_symbol_2d.play("rocket")
		velocity.y = 0
		if abs(velocity.x) > 600: velocity.x += 15 * direction
		
	
	
	
	if not is_in_group("Grabbed"):
		if velocity.x < 600:
			velocity.x += 15 * direction
			velocity.y = 0
		if explo_timer == 20:
			$Area2D/CollisionShape2D.disabled = false
		move_and_slide()
	else:
		if not just_grabbed:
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
		
	if explo_timer == explo_time - 50 and "ticking" not in animate_symbol_2d.symbol:
		animate_symbol_2d.play("rocket-flashing")
		#animate_symbol_2d.play(str(animation.animation) + "-flashing") \ liam needs to add variants



		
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


func _on_visible_on_screen_notifier_2d_screen_entered():
	$CanvasLayer/Control/Panel/DangerWarning.hide()
