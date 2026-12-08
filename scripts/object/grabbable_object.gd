extends Area2D

var Grabbable = 0
var Grabbed = 0
var AnimationTime = 0.2

@onready var collision_shape_2d = $"../CollisionShape2D"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func _on_body_entered(body):
	if body == get_tree().get_first_node_in_group("Player"):
		print("yesss")
		if not Grabbed: Grabbable = true

func _on_body_exited(body):
	if body == get_tree().get_first_node_in_group("Player"):
		Grabbable = false

func _input(_event: InputEvent):
	
	var player = get_tree().get_first_node_in_group("Player")
	var IsPlayerParent = owner.get_parent() == player
	
	if Grabbable and _event.is_action_pressed("Grab"):
		collision_shape_2d.queue_free()
		_pickup_animation()
		Grabbable = false
		Grabbed = true
		
	if Grabbed and IsPlayerParent and _event.is_action_pressed("Grab"):
		owner.reparent(get_tree().current_scene)
		var xForse = player.get_direction() * 900
		owner.add_to_group("Thrown")
		owner.velocity.x = xForse
		owner.velocity.y = -400
		#dumbass left forse lmao
		
		# change to thrown state (use the xForce for x vel)
	
func _pickup_animation():
	var player = owner.get_tree().get_first_node_in_group("Player")
	
	player.pick_up(AnimationTime)
	
	var tween = get_tree().create_tween()
	tween.tween_property(owner, "global_position", player.global_position + Vector2(0, -128), AnimationTime)
	await tween.finished
	
	owner.reparent(player)
