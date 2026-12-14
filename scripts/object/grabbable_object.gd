extends Area2D

var Grabbable = 0
var Grabbed = 0
var AnimationTime = 0.2
var ItemWeight = 1.0
var rotation_tween
var Kickable
var Kicked

# Called when the node enters the scene tree for the first time.
func _ready():
	owner.add_to_group("Grabbable")
	pass

func _on_body_entered(body):
	if body == get_tree().get_first_node_in_group("Player"):
		if not Grabbed: Grabbable = true

func _on_body_exited(body):
	if body == get_tree().get_first_node_in_group("Player"):
		Grabbable = false


func _physics_process(_delta: float) -> void:
	if owner.is_in_group("Thrown"):
		if owner.is_on_floor():
			owner.add_to_group("Grabbable")
			owner.remove_from_group("Thrown")
		if Kickable and owner.is_in_group("Kicked"):
			Kickable = false
			Kicked = true
	if owner.is_in_group("Dead"):
		var player = get_tree().get_first_node_in_group("Player")
		owner.add_to_group("Thrown")
		owner.reparent(get_tree().current_scene)
		owner.remove_from_group("Grabbed")
		if Grabbed:
			player.holding = false
			if rotation_tween:
				rotation_tween.kill()
			Grabbable = false
			Grabbed = false
			
func _input(_event: InputEvent):
	
	var player = get_tree().get_first_node_in_group("Player")
	var IsPlayerParent = owner.get_parent() == player
	
	# GRABBED
	
	if Grabbable and _event.is_action_pressed("Grab") and owner.is_in_group("Grabbable"):
		_pickup_animation()
		owner.velocity = Vector2(0,0)
		owner.remove_from_group("Grabbable")
		owner.add_to_group("Grabbed")
		Grabbable = false
		Grabbed = true
		if owner.is_in_group("Dead"):
			pass
		else:
			rotation_tween = create_tween().set_loops()
			rotation_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
			rotation_tween.tween_property(owner, "rotation", deg_to_rad(30), 0.8)
			rotation_tween.tween_property(owner, "rotation", deg_to_rad(-30), 0.8)
		
		
	# THROWN
		
	if Grabbed and IsPlayerParent and _event.is_action_pressed("Grab"):
		player.throw()
		rotation_tween.kill()
		owner.rotation = 0
		#rotation_tween = create_tween().set_loops(5)
		#rotation_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		#rotation_tween.tween_property(owner, "rotation", deg_to_rad(80), 0.8)
		#rotation_tween.tween_property(owner, "rotation", deg_to_rad(90), 0.8)
		owner.reparent(get_tree().current_scene)
		var throw_dir = player.get_facing()
		owner.add_to_group("Thrown")
		owner.remove_from_group("Grabbed")
		Grabbed = false
		if owner.is_in_group("Dead"):
			pass
		else:
			if Input.is_action_pressed("Up"):
				owner.velocity.x = 600 * throw_dir
				owner.velocity.y = -900 
			elif Input.is_action_pressed("Down") and player.is_on_floor():
				owner.velocity.x = 600 * throw_dir
				owner.velocity.y = 300
			elif Input.is_action_pressed("Down"):
				player.throw_jump()
				owner.velocity.y = 2500
			else:
				owner.velocity.x = 900 * throw_dir
				owner.velocity.y = -300
		
		
	
func _pickup_animation():
	var player = owner.get_tree().get_first_node_in_group("Player")
	
	player.pick_up(AnimationTime)
	
	var tween = get_tree().create_tween()
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property(owner, "global_position", player.global_position + Vector2(28, -200), AnimationTime)
	await tween.finished
	
	owner.reparent(player)


func _on_area_entered(area: Area2D) -> void:
	if owner.is_in_group("Thrown") and area.is_in_group("KickingBox"):
		print("KICKED!!!!")
