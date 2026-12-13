extends Node2D
var level = 0
var spawn_rate = 3
var cycles = 0
var spawn_amount = 1
var active = false


const crawlbin = preload("uid://6cwqlqvngm3q")
const mushroom = preload("uid://dsxwcjurw2mj5")
const gobsquito = preload("uid://dwha3ke4d5h65")
const wizardgob = preload("uid://b2py68sy1ieay")
const gobrocket = preload("uid://btummkkfvvhrq")
var enemy_pool = []

# Called when the node enters the scene tree for the first time.
func _ready():
	enemy_pool.append(crawlbin)
	enemy_pool.append(crawlbin)

	
func spawn(list, pos):
	$AnimateSymbol2D.play("elevator2-open")
	var enemy = list.pick_random().instantiate()
	get_tree().current_scene.add_child(enemy)
	enemy.global_position = pos
	await $AnimateSymbol2D.animation_finished
	$AnimateSymbol2D.play("elevator2-halfopen")
	await $AnimateSymbol2D.animation_finished
	$AnimateSymbol2D.play("elevator2")
	
func _on_timer_timeout():
	cycles += 1
	if active:
		if cycles >= spawn_rate:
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
				enemy_pool.append(crawlbin)
			2:
				enemy_pool.append(gobrocket)
			3:
				enemy_pool.append(wizardgob) 
			4:
				enemy_pool.append(gobrocket)
				enemy_pool.append(wizardgob) 
			5:
				spawn_amount += 1
			6: 
				pass
				# append gobgaurd
			7:
				enemy_pool.append(gobsquito) 
			8:
				spawn_amount += 1
			9:
				spawn_rate -= 1
			10:
				enemy_pool.append(gobsquito) 
				# append gob gaurd
			11:
				pass
				# the dude comes OUT


func _on_visible_on_screen_notifier_2d_screen_entered():
	active = true
	

func _on_visible_on_screen_notifier_2d_screen_exited():
	active = false
