extends CharacterBody2D

signal healthChanged

const JUMP_SPEED = -1200.0
const HIGH_JUMP_SPEED = -1600
const GRAVITY = 75
const MAX_ACCEL_SPEED = 1000.0
const MAX_SPEED = 1400.0
const MIN_SPEED = 100
const MAX_FALL = 1500
const ACCEL = 25
const DACCEL = 40
const BOOST = 600
@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D
@onready var heart_containers: HBoxContainer = $CanvasLayer2/HeartContainers

var frames_since_jump = 0
var jump_timer = false
var grav_modifier = 1.0
var last_jump_type = ""

@export var max_health = 3
@onready var current_health : int = max_health

var crouching = false
var direction = 0

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var grab_box = $GrabBox


func _ready():
	heart_containers.setMaxHearts(max_health)
	add_to_group("Player")
	heart_containers.updateHearts(current_health)
	healthChanged.connect(heart_containers.updateHearts)

func _physics_process(_delta):
	if not is_on_floor():
		# apply gravity
		if velocity.y >= MAX_FALL:
			velocity.y = MAX_FALL
		else:
			velocity.y += GRAVITY * grav_modifier
	else:
		# reset jump timer and gravity
		jump_timer = false
		frames_since_jump = 0
		grav_modifier = 1.0
		#crouching
		if Input.is_action_pressed("Down"):
			crouching = true
		else: 
			crouching = false
		
	

	# jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		grav_modifier = 0.0
		jump_timer = true
		if direction:
			velocity.y = JUMP_SPEED
			velocity.x += BOOST * direction
		else:
			velocity.y = HIGH_JUMP_SPEED
			velocity.x = velocity.x / 2

	
	# frames since jump timer
	if jump_timer == true and not is_on_floor():
		frames_since_jump += 1
		if frames_since_jump == 3 and not Input.is_action_pressed("Jump"):
			last_jump_type = "low"
			grav_modifier = 1.5
		elif frames_since_jump == 9 and not Input.is_action_pressed("Jump"):
			if grav_modifier != 1.5: last_jump_type = "medium"
			grav_modifier = 1.5
		elif frames_since_jump == 16:
			if grav_modifier != 1.5: last_jump_type = "high"
			grav_modifier = 1.5

	# left right movement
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
				elif not abs(velocity.x) > MAX_ACCEL_SPEED:
					velocity.x += ACCEL * direction
	else:
		if abs(velocity.x) < MIN_SPEED:
			velocity.x = 0
		elif velocity.x > 0:
			velocity.x -= DACCEL
		elif velocity.x < 0:
			velocity.x += DACCEL
	if velocity.x > MAX_ACCEL_SPEED:
		if is_on_floor(): velocity.x -= 10
		else: velocity.x -= 6
	elif velocity.x < -MAX_ACCEL_SPEED:
		if is_on_floor(): velocity.x += 10
		else: velocity.x += 6
		
	# Animation code held together by duct tape
		
	if direction == 1 and crouching == false:
		animate_symbol_2d.loop = true
		animate_symbol_2d.play("wd-walk")
		animate_symbol_2d.flip_h = false
		animate_symbol_2d.offset.x = 0
	elif direction == -1 and crouching == false:
		animate_symbol_2d.loop = true
		animate_symbol_2d.play("wd-walk")
		animate_symbol_2d.flip_h = true
		animate_symbol_2d.offset.x = -162
	else:
		if crouching == true:
			animate_symbol_2d.play("duck")
		elif Input.is_action_just_pressed("Jump"):
			animate_symbol_2d.play("wd-jump")
			animate_symbol_2d.loop = false
		else:
			if is_on_floor():
				animate_symbol_2d.loop = true
				if animate_symbol_2d.flip_h == true:
					animate_symbol_2d.play("wd-idle")
					animate_symbol_2d.offset.x = -250
				else:
					animate_symbol_2d.play("wd-idle")
					animate_symbol_2d.offset.x = 0
				
		
	move_and_slide()
	
func pick_up(duration):
	set_physics_process(false)
	
	# add the animation player here!!!!!!!!!!!!!
		
	await get_tree().create_timer(duration).timeout
		
	set_physics_process(true)
		
func get_direction():
	if animate_symbol_2d.flip_h == true: return -1
	else: return 1
	
# Damage
func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("Damage"):
		current_health -= 1
		if current_health < 0:
			current_health = max_health
			
		healthChanged.emit(current_health)
