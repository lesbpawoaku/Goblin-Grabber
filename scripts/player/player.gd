extends CharacterBody2D

const JUMP_VELOCITY = -1200.0
const FALL_ACCEL = 45
const MAX_SPEED = 1000.0
const MIN_SPEED = 100
const MAX_FALL = 1000
const ACCEL = 30
const DACCEL = 70
var crouching = false
var direction = 0

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var grab_box = $GrabBox


func _ready():
	add_to_group("Player")
	grab_box.add_to_group("GrabBox")

func _physics_process(_delta):
	# fall speed
	if not is_on_floor():
		if velocity.y >= MAX_FALL:
			velocity.y = MAX_FALL
		else:
			velocity.y += FALL_ACCEL
	else:
		#crouching
		if Input.is_action_pressed("Down"):
			crouching = true
		else: 
			crouching = false
			
		

	# jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	
		
	#left right movement
	if crouching == false:
		direction = Input.get_axis("Left", "Right")
	else:
		direction = 0
	if direction:
		if abs(velocity.x) < MIN_SPEED:
			velocity.x = MIN_SPEED * direction
		else:
			if velocity.x >= MAX_SPEED and direction == 1:
				velocity.x = MAX_SPEED
			elif velocity.x <= -MAX_SPEED and direction == -1:
				velocity.x = -MAX_SPEED
			else:
				if direction == 1 and velocity.x < 0:
					velocity.x += DACCEL * direction
				elif direction == -1 and velocity.x > 0:
					velocity.x += DACCEL * direction
				else:
					velocity.x += ACCEL * direction
	else:
		if abs(velocity.x) < MIN_SPEED:
			velocity.x = 0
		elif velocity.x > 0:
			velocity.x -= DACCEL
		elif velocity.x < 0:
			velocity.x += DACCEL
	
		
	move_and_slide()
	
func pick_up(duration):
	set_physics_process(false)
	
	# add the animation player here!!!!!!!!!!!!!
		
	await get_tree().create_timer(duration).timeout
		
	set_physics_process(true)
		
func get_direction():
	if animated_sprite_2d.flip_h == true: return -1
	else: return 1
