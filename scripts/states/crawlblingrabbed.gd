extends State
class_name CrawlblinGrabbed

@export var Entity : CharacterBody2D
@onready var animate_symbol_2d: AnimateSymbol2D = $"../../AnimateSymbol2D"


func Enter():
	$"../../SpikeHitbox".monitoring = false
	$"../../DamageBox".monitoring = false
	animate_symbol_2d.play("crawlblin-grabbed")
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func Physics_Update(_delta: float):
	if owner.is_in_group("Grabbed"):
		var direction = Input.get_axis("Left", "Right")
		if direction == -1:
			animate_symbol_2d.flip_h = true
		elif direction == 1:
			animate_symbol_2d.flip_h = false
	
	if Entity.is_in_group("Dead"):
		Transitioned.emit(self, "crawlblindead")
	
	if Entity.is_in_group("Thrown") and Entity.is_on_floor():
		Transitioned.emit(self, "crawlblinwalk")

	#if thrown and colliding with enemy:
		#kill	
