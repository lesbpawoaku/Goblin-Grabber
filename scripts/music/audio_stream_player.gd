extends Node2D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()


func _on_time_scaling_normal_music() -> void:
	$AudioStreamPlayer.get_stream_playback().switch_to_clip_by_name("LabNormal")
