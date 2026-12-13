extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".play()

func _on_time_scaling_hard_music() -> void:
	$".".get_stream_playback().switch_to_clip_by_name("LabHard")


func _on_time_scaling_normal_music() -> void:
	$".".get_stream_playback().switch_to_clip_by_name("LabNormal")
