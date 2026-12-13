extends CharacterBody2D

signal healthChanged
signal Death

const JUMP_SPEED = -1200.0
const HIGH_JUMP_SPEED = -1600
const SMALL_JUMP_SPEED = -600.0
const GRAVITY = 75
const MAX_ACCEL_SPEED = 1000.0
const MAX_SPEED = 1400.0
const MIN_SPEED = 100
const MAX_FALL = 1500
const ACCEL = 25
const DACCEL = 40
const CACCEL = 10
const BOOST = 600
const ANCHOR_SPEED = 600
const ANCHOR_BOOST = 300
@onready var animate_symbol_2d: AnimateSymbol2D = $AnimateSymbol2D
@onready var heart_containers: HBoxContainer = $CanvasLayer2/HeartContainers
@onready var kicking_box = $KickingBox/CollisionShape2D
# @onready var sfx: AudioStreamPlayer = $WalkSFX


@export var max_health = 5
@onready var current_health : int = max_health

var frames_since_jump = 0
var jump_timer = false
var grav_modifier = 1.0
var last_jump_type = ""
var doing_throw_jump = false
var crouching = false
var holding = false
var kicking = false
var can_kick = false
var can_fly = false
var doing_small_jump = false
var crouch_timer = 0
var kick_timer = false
var frames_since_kick = 0
var direction = 0
var facing = 1
var knockback : bool
var knockback_dir : int
var hurt : bool
var iframe_timer : int = 100
var can_take_damage: bool = true
var super_jump : bool 
var anchored = false

# NO PLAYER STATE MACHINE FUCK IT 

func _ready():
	Engine.time_scale = 1
	heart_containers.setMaxHearts(max_health)
	add_to_group("Player")
	$CanvasLayer2/GameOver.hide()
	heart_containers.updateHearts(current_health)
	healthChanged.connect(heart_containers.updateHearts)
	kicking_box.disabled = true

func _physics_process(_delta):
	if not is_on_floor():
		# apply gravity
		if velocity.y >= MAX_FALL:
			velocity.y = MAX_FALL
		else:
			velocity.y += GRAVITY * grav_modifier
	else:
		jump_timer = false
		doing_throw_jump = false
		frames_since_jump = 0
		grav_modifier = 1.0
		can_fly = true
		# changes facing direction value
		if direction and not kicking and not crouching:
			facing = direction
		# changes kicking hit direction 
		if facing == -1:
			kicking_box.position.x = -105
		else: 
			kicking_box.position.x = 150

		#crouching
		if Input.is_action_pressed("Down") and not holding and not kicking:
			crouching = true
			$CrouchCollision.disabled = false
			$CollisionShape2D.disabled = true
		else: 
			crouching = false
	if crouching == false:
		$CollisionShape2D.disabled = false
		$CrouchCollision.disabled = true




	# jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		doing_small_jump = false
		if not anchored:
			grav_modifier = 0.0
		else:
			grav_modifier = 0.4
		jump_timer = true
		if direction:
			if not crouching:
				if not anchored:
					velocity.x += BOOST * direction
				else:
					velocity.x += ANCHOR_BOOST * direction
			else:
				velocity.x += abs(velocity.x) * 0.2 * direction
		if not crouching:
			velocity.y = JUMP_SPEED
		else:
			if crouch_timer > 35:
				crouching = false
				velocity.y = HIGH_JUMP_SPEED
				super_jump = true
			else:
				doing_small_jump = true
				velocity.y = SMALL_JUMP_SPEED

	# kicking
	if Input.is_action_just_pressed("Kick") and can_kick and not kicking and not is_on_floor():
		start_kick()
		
	if is_on_floor():
		can_kick = true
		
	# kick timer
	if kick_timer == true:
		frames_since_kick += 1
		if frames_since_kick == 3:
			grav_modifier = 0.0
			velocity.x += 800 * facing
			velocity.y = -800
		if frames_since_kick == 5:
			kicking_box.disabled = false
			grav_modifier = 1.5
		if frames_since_kick == 16:
			end_kick()


# Knockback
	if knockback == true:
		velocity.y = -1000
		velocity.x = 2300 * knockback_dir
		knockback = false
	
	# frames since jump timer
	if jump_timer and not is_on_floor():
		frames_since_jump += 1
		if frames_since_jump == 3: 
			if not Input.is_action_pressed("Jump") and not doing_throw_jump:
				last_jump_type = "low"
				grav_modifier = 1.5
			elif doing_small_jump:
				last_jump_type = "ultra_low"
				grav_modifier = 1.5
		elif frames_since_jump == 9 and not Input.is_action_pressed("Jump") and not doing_throw_jump:
			if grav_modifier != 1.5: last_jump_type = "medium"
			grav_modifier = 1.5
		elif frames_since_jump == 16:
			if grav_modifier != 1.5: last_jump_type = "high"
			$SFX/LongJump.play()
			grav_modifier = 1.5
	
	# crouch timer
	if crouching and is_on_floor():
		crouch_timer += 1
	else:
		crouch_timer = 0
		

	# left right movement
	direction = Input.get_axis("Left", "Right")
	if direction:
		if abs(velocity.x) < MIN_SPEED and not crouching:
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
					if not crouching or not is_on_floor():
						velocity.x += ACCEL * direction
					else:
						if velocity.x > 0 and is_on_floor():
							velocity.x -= CACCEL
						if velocity.x < 0 and is_on_floor():
							velocity.x += CACCEL
	else:
		if abs(velocity.x) < MIN_SPEED:
			velocity.x = 0
		elif velocity.x > 0:
			velocity.x -= DACCEL
		elif velocity.x < 0:
			velocity.x += DACCEL
			
	
	if not anchored:
		if velocity.x > MAX_ACCEL_SPEED:
			if is_on_floor(): velocity.x -= 10
			else: velocity.x -= 6
		elif velocity.x < -MAX_ACCEL_SPEED:
			if is_on_floor(): velocity.x += 10
			else: velocity.x += 6
	else:
		if velocity.x > ANCHOR_SPEED:
			if is_on_floor(): velocity.x -= 10
			else: velocity.x -= 6
		elif velocity.x < -ANCHOR_SPEED:
			if is_on_floor(): velocity.x += 10
			else: velocity.x += 6
		
	
	move_and_slide()
	
	#SFX
	if Input.is_action_just_pressed("Jump"):
		if last_jump_type == "low":
			$SFX/QuickJump.play()
		elif last_jump_type == "medium":
			$SFX/QuickJump.stop()
			$SFX/MediumJump.play()
			
		elif last_jump_type == "high" and super_jump == false:
			$SFX/MediumJump.stop()
			$SFX/LongJump.play()
			
		elif last_jump_type == "high" and super_jump == true:
			$SFX/LongJump.stop()
			$SFX/SuperJump.play()
			
	
	if animate_symbol_2d.symbol == "wd-walk" or animate_symbol_2d.symbol == "wd-walkhold":
		match animate_symbol_2d.frame:
			3:
				$SFX/WalkSFX.play()
			9:
				$SFX/WalkSFX.play()
	
	# Animation code held together by duct tape
	if holding == true:
		if is_on_floor():
			animate_symbol_2d.offset.y = -30
			if direction == 1 and crouching == false:
				animate_symbol_2d.loop = true
				animate_symbol_2d.play("wd-walkhold")
				animate_symbol_2d.flip_h = false
			elif direction == -1 and crouching == false:
				animate_symbol_2d.loop = true
				animate_symbol_2d.play("wd-walkhold")
				animate_symbol_2d.flip_h = true
			else:
				animate_symbol_2d.loop = true
				animate_symbol_2d.play("wd-idlehold")
		else:
			if hurt == true:
				animate_symbol_2d.play("wd-hurt")
				animate_symbol_2d.loop = true
			else:
				animate_symbol_2d.play("wd-jumphold")
				animate_symbol_2d.loop = false
	else:
		animate_symbol_2d.offset.y = 0
		if is_on_floor():
			if direction == 1 and crouching == false:
				animate_symbol_2d.loop = true
				animate_symbol_2d.play("wd-walk")
				animate_symbol_2d.flip_h = false
			elif direction == -1 and crouching == false:
				animate_symbol_2d.loop = true
				animate_symbol_2d.play("wd-walk")
				animate_symbol_2d.flip_h = true
			else:
				if crouching == true:
					if crouch_timer < 35:
						animate_symbol_2d.play("wd-crouch")
						animate_symbol_2d.loop = false
					else:
						animate_symbol_2d.play("wd-crouchcharged")
						animate_symbol_2d.loop = true
				elif Input.is_action_just_pressed("Kick"):
					animate_symbol_2d.play("wd-kick")
					animate_symbol_2d.loop = false
					if animate_symbol_2d.animation_finished:
						animate_symbol_2d.play("wd-idle")
						animate_symbol_2d.loop = false
				else:
					animate_symbol_2d.loop = true
					animate_symbol_2d.play("wd-idle")
		# Ultra spaghetti after adding holding sprites ToT
		else:
			if hurt == true:
				animate_symbol_2d.play("wd-hurt")
				animate_symbol_2d.loop = true
			elif super_jump == true:
				animate_symbol_2d.play("wd-crouchsuperjump")
				animate_symbol_2d.loop = false
			elif Input.is_action_just_pressed("Kick"):
				animate_symbol_2d.play("wd-kick")
				animate_symbol_2d.loop = false
				if animate_symbol_2d.animation_finished:
					animate_symbol_2d.play("wd-jump")
					animate_symbol_2d.loop = false
			elif Input.is_action_just_pressed("Jump"):
				animate_symbol_2d.play("wd-jump")
				animate_symbol_2d.loop = false
				
	if kicking == true:
		animate_symbol_2d.loop = false
		animate_symbol_2d.play("wd-kick")
	

		
	if super_jump == true and frames_since_jump > 1 and is_on_floor() :
		super_jump = false
	
	if hurt == true:
		if is_on_floor():
			hurt = false
	if iframe_timer == 0:
		iframe_timer = 100
	
func throw():
	holding = false
	
func pick_up(duration):
	holding = true
	crouching = false
	set_physics_process(false)
	
	animate_symbol_2d.play("wd-pickup")
		
	await get_tree().create_timer(duration).timeout
		
	set_physics_process(true)
		
func get_facing():
	return facing
	
func throw_jump():
	doing_throw_jump = true
	frames_since_jump = 0
	jump_timer = true
	grav_modifier = 0.0
	velocity.y = -900
	velocity.x += BOOST * direction
	facing = direction

# Damage
func take_damage(invincible_time: float = 0.0, ingore_invincible: bool = false):
	if can_take_damage == true:
		knockback_dir = -get_facing()
		knockback = true
		hurt = true
		current_health -= 1
		
		if current_health <= 0:
			death()
		if current_health >= 0:
			healthChanged.emit(current_health)
	if invincible_time > 0.0:
		can_take_damage = false
		var invincible_tween = create_tween().set_trans(Tween.TRANS_SINE)
		invincible_tween.tween_property($AnimateSymbol2D, "modulate:a", 0, invincible_time/4.0)
		invincible_tween.chain().tween_property($AnimateSymbol2D, "modulate:a", 1, invincible_time/4.0)
		invincible_tween.chain().tween_property($AnimateSymbol2D, "modulate:a", 0, invincible_time/4.0)
		invincible_tween.chain().tween_property($AnimateSymbol2D, "modulate:a", 1, invincible_time/4.0).finished.connect(func(): can_take_damage = true)

func instakill():
	current_health = 0

func heal():
	if current_health < max_health:
		current_health += 3
		healthChanged.emit(current_health)
	
func start_kick():
	#play da kicking animation
	can_kick = false
	kicking = true
	crouching = false
	kick_timer = true
	frames_since_kick = 0
		
	
func end_kick():
	grav_modifier = 1.5
	kicking_box.disabled = true
	velocity.x -= 350 * facing
	kicking = false


func _on_animate_symbol_2d_animation_finished() -> void:
	kicking = false


func _on_kicking_box_body_entered(_body: Node2D) -> void:
	velocity.x = 1000 * -facing
	velocity.y = -500


func death():
	#may why the fuck is this your solution
	#global_position = Vector2(-50000, 50000)
	# ^ pin of shame
	Death.emit()
	set_process(false)
	set_physics_process(false)
	Engine.time_scale = 0.5
	for audio in get_tree().get_nodes_in_group("Audio"):
		audio.volume_linear = 0.0
	for gui in get_tree().get_nodes_in_group("GUI"):
		gui.hide()
	#$Hitbox/CollisionShape2D.call_deferred()
	$SFX/DeathSFX.play()
	await get_tree().create_timer(2).timeout
	$CanvasLayer2/GameOver.show()
	
	


func _on_try_again_pressed() -> void:
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	get_tree().quit()
