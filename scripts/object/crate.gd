extends CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	remove_from_group("Dead")
	if is_on_floor():
		add_to_group("Grabbable")
		velocity = Vector2(0, 0)
	elif not is_in_group("Grabbed"):
		velocity.y += 55
	move_and_slide()

func break_object():
	$CollisionShape2D.disabled = true
	get_tree().create_timer(4)
	queue_free()
