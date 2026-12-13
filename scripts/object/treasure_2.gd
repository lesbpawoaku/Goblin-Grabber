extends CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	remove_from_group("Dead")
	if is_on_floor():
		add_to_group("Grabbable")
		velocity = Vector2(0, 0)
	elif not is_in_group("Grabbed"):
		$FloorCollision.disabled = false
		velocity.y += 55
		animate_symbol_2d.playing = false
	else:
		animate_symbol_2d.playing = true
	if is_in_group("Grabbed"):
		$FloorCollision.disabled = true
	move_and_slide()
	
func _input(event):
	if event.is_action_pressed("Jump") and is_in_group("Grabbed"):
		var player = get_tree().get_first_node_in_group("Player")
		if player.can_fly:
			player.can_fly = false
			player.grav_modifier = 1
			player.velocity.y = -2000
		
