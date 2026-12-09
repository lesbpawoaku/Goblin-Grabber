extends State

class_name JumpState
@export var player = CharacterBody2D

var JUMP_VELOCITY = -1200
const FALL_ACCEL = 45
const MAX_SPEED = 1000.0
const MIN_SPEED = 100
const MAX_FALL = 1000
const ACCEL = 30
const DACCEL = 70

func Enter():
	#Jump
		player.velocity.y = JUMP_VELOCITY

func Physics_Update(_delta: float):
# Gravity
	if player.velocity.y >= MAX_FALL:
		player.velocity.y = MAX_FALL
	else:
		player.velocity.y += FALL_ACCEL
# Horizontal Movement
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
	
	owner.move_and_slide()
	
	# Landing 
	if owner.is_on_floor():
		if direction != 0:
			Transitioned.emit(self, "walkstate")
		else:
			Transitioned.emit(self, "idlestate")
