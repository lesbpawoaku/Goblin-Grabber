extends Node2D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	
func _on_crawblin_music_easy() -> void:
	$AudioStreamPlayer.get_stream_playback().switch_to_clip_by_name("LabEasy")


func _on_crawblin_music_normal() -> void:
	$AudioStreamPlayer.get_stream_playback().switch_to_clip_by_name("LabNormal")
