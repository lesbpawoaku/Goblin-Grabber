extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direction = 0
var explo_timer = 0
var explo_time = 200
var explosion = preload("res://scenes/objects/explosion.tscn").instantiate()
var exploded = false
var just_grabbed = false

@onready var animation = $AnimatedSprite2D


func _ready():
	$GobrocketFall.freeze = true
	$GobrocketFall/Sprite2D.hide() 
	
	
func _physics_process(_delta):
	explo_timer += 1
	if explo_timer > explo_time:
		explode()
		pass
	if direction == 1:
		animation.flip_h = true
		$Area2D.position.x = 60
	else:
		animation.flip_h = false
		$Area2D.position.x = -60
		
	if is_in_group("Thrown"):
		if explo_timer == 20:
			$Area2D/CollisionShape2D.disabled = false
		if str(animation.animation) != "thrownticking":
			animation.play("thrown")
		velocity.y = 0
		if abs(velocity.x) > 600: velocity.x += 2 * direction
	
	
	
	if not is_in_group("Grabbed"):
		if velocity.x < 600:
			velocity.x -= 15
			velocity.y = 0
		move_and_slide()
	else:
		if not just_grabbed:
			explo_timer = 0
			just_grabbed = true
		$Area2D/CollisionShape2D.disabled = true
		var player = get_tree().get_first_node_in_group("Player")
		if str(animation.animation) != "grabbedticking":
			animation.play("grabbed")
		$GobrocketFall.freeze = false
		$GobrocketFall/Sprite2D.visible = true
		direction = player.facing
		
	if explo_timer == explo_time - 50 and "ticking" not in animation.animation:
		animation.play(str(animation.animation) + "ticking")



		
func explode():
	if not exploded:
		add_child(explosion)
		get_node("Explosion").scale = Vector2(0.5, 0.5)
		get_node("Explosion").reparent(get_tree().current_scene)
		exploded = true
		queue_free()

func _on_area_2d_area_entered(area):
	if area.get_child(0).disabled != true:
		call_deferred("explode")
