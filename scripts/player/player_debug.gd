extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	$CanvasLayer/Label.text = "VelocityY: " + str(owner.velocity.y) + "\nVelocityX: " + str(owner.velocity.x) + "\nJumpType: " + str(owner.last_jump_type)
