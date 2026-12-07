extends State

class_name WalkState
@export var player = CharacterBody2D

const MAX_SPEED = 1000.0
const MIN_SPEED = 100
const MAX_FALL = 1000
const ACCEL = 30
const DACCEL = 70
const FALL_ACCEL = 45

func Enter():
	print("enter walk state")

func Physics_Update(_delta: float):
	var direction = Input.get_axis("Left", "Right")
	
	if direction:
		if abs(player.velocity.x) < MIN_SPEED:
			player.velocity.x = MIN_SPEED * direction
		else:
			if player.velocity.x >= MAX_SPEED and direction == 1:
				player.velocity.x = MAX_SPEED
			elif player.velocity.x <= -MAX_SPEED and direction == -1:
				player.velocity.x = -MAX_SPEED
			else:
				if direction == 1 and player.velocity.x < 0:
					player.velocity.x += DACCEL * direction
				elif direction == -1 and player.velocity.x > 0:
					player.velocity.x += DACCEL * direction
				else:
					player.velocity.x += ACCEL * direction
	else:
		if abs(player.velocity.x) < MIN_SPEED:
			player.velocity.x = 0
		elif player.velocity.x > 0:
			player.velocity.x -= DACCEL
		elif player.velocity.x < 0:
			player.velocity.x += DACCEL
			
	if direction == 0:
		Transitioned.emit(self, "idlestate")
		return
		
	if Input.is_action_just_pressed("Jump") and owner.is_on_floor():
		Transitioned.emit("jumpstate")
	
	owner.move_and_slide()
	
	if player.velocity.y >= MAX_FALL:
		player.velocity.y = MAX_FALL
	else:
		player.velocity.y += FALL_ACCEL
	
	
	
	
