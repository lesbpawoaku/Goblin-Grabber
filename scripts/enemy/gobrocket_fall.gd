extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready():
	freeze = true
	$Sprite2D.hide() 
	set_process(false)
	linear_velocity.y = 30


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func fall():
	$Sprite2D.visible = true
	freeze = false
	set_process(true)
	reparent(get_tree().current_scene)
