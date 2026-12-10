extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direction = 0
var explo_timer = 0
var explo_time = 400

func _ready():
	$GobrocketFall.freeze = true
	$GobrocketFall/Sprite2D.hide() 
	
	
func _physics_process(delta):
	explo_timer += 1
	if explo_timer > explo_time:
		queue_free()
		pass
	if direction == 1:
		$AnimatedSprite2D.flip_h = true
		$DamageBox.position.x = 60
	else:
		$AnimatedSprite2D.flip_h = false
		$DamageBox.position.x = -60
		
	if is_in_group("Thrown"):
		if explo_timer == 20:
			$DamageBox.get_child(0).disabled = false
		$AnimatedSprite2D.play("thrown")
		velocity.y = 0
		if abs(velocity.x) > 600: velocity.x += 2 * direction
	
	
	
	if not is_in_group("Grabbed"):
		if velocity.x < 600:
			velocity.x -= 15
			velocity.y = 0
			explo_timer += 1
		move_and_slide()
	else:
		$DamageBox.get_child(0).disabled = true
		explo_timer = 0
		var player = get_tree().get_first_node_in_group("Player")
		$AnimatedSprite2D.play("grabbed")
		$GobrocketFall.freeze = false
		$GobrocketFall/Sprite2D.visible = true
		direction = player.facing


func _on_damage_box_area_entered(area):
	if area.get_child(0).disabled != true:
		explo_time = explo_timer + 1
