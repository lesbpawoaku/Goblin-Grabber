extends Node2D

@onready var animation: AnimateSymbol2D = $Animation
@onready var timer: Timer = $"../Timer"
var started

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../PanelContainer2".show()
	for noded in get_tree().get_nodes_in_group("HideMenu"):
			noded.hide()
	animation.offset.x = 0
	animation.loop = false
	animation.visible = false
	

func _physics_process(delta: float) -> void:
	pass

func _on_animation_animation_finished() -> void:
	if animation.symbol == "wd-crouchsuperjump":
		animation.play("wd-jump")
		animation.offset.x -= 20
		animation.frame = 4
	if animation.symbol == "wd-jump":
		grabanim()
	if animation.symbol == "wd-pickup":
		for noded in get_tree().get_nodes_in_group("HideMenu"):
			noded.show()
		animation.play("wd-idlehold")
		$"../PanelContainer2".hide()
		animation.loop = true
	
func grabanim():
	animation.play("wd-pickup")
	animation.offset.x -= 20
	
func _on_timer_timeout() -> void:
	var tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_ELASTIC)
	
	tween.tween_property(self, "position:y", 350, 0.4)
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SPRING)
	tween.tween_property(self, "position:y", 800, 0.3)
	
	animation.visible = true
	animation.play("wd-crouchsuperjump")
