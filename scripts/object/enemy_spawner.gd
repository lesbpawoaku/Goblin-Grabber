extends Node2D
var level = 0
var spawn_rate = 3
var cycles = 0
var spawn_amount = 1


const crawlbin = preload("uid://6cwqlqvngm3q")
const mushroom = preload("uid://dsxwcjurw2mj5")
const gobsquito = preload("uid://dwha3ke4d5h65")
const wizardgob = preload("uid://b2py68sy1ieay")
const gobrocket = preload("uid://btummkkfvvhrq")
var enemy_pool = []

# Called when the node enters the scene tree for the first time.
func _ready():
	enemy_pool.append(mushroom)
	enemy_pool.append(gobrocket)
	enemy_pool.append(crawlbin)
	enemy_pool.append(gobsquito)
	enemy_pool.append(wizardgob)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	pass
	
func spawn(list, pos):
	var enemy = list.pick_random().instantiate()
	get_tree().current_scene.add_child(enemy)
	enemy.global_position = pos
	
func _on_timer_timeout():
	cycles += 1
	if cycles <= spawn_rate:
		cycles = 0
		match spawn_amount:
			1:
				spawn(enemy_pool, $MarkerMiddle.global_position)
			2:
				spawn(enemy_pool, $MarkerLeft.global_position)
				spawn(enemy_pool, $MarkerRight.global_position)
			3:
				spawn(enemy_pool, $MarkerLeft.global_position)
				spawn(enemy_pool, $MarkerMiddle.global_position)
				spawn(enemy_pool, $MarkerRight.global_position)

	
func new_level():
	level += 1
	match level:
			1:
				pass
			2:
				pass
			3:
				spawn_amount += 1
			4:
				pass
			5:
				spawn_rate -= 1
			6:
				pass
			7:
				pass
			8:
				spawn_amount += 1
			9:
				spawn_rate -= 1
			10:
				pass
			11:
				pass
