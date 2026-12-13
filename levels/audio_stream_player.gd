extends AudioStreamPlayer

func _ready() -> void:
	$".".play()


func _on_time_scaling_normal_music() -> void:
	$".".get_stream_playback().switch_to_clip_by_name("LabNormal")


func _on_time_scaling_hard_music() -> void:
	$".".get_stream_playback().switch_to_clip_by_name("LabHard")
