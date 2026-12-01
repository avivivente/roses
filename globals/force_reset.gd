extends Node

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("force_reset"):
		get_tree().paused = false
		
		if Dialogic.current_timeline != null:
			Dialogic.end_timeline()
		Dialogic.clear()
		Dialogic.VAR.reset()
		
		State.reset()
		PlayerStats.reset_health()
		NavigationManager.current_level_tag = "base_level"
		NavigationManager.spawn_door_tag = null
		get_tree().change_scene_to_file("res://splashscreen.tscn")
