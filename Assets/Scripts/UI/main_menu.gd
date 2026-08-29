extends Control



func _on_start_button_pressed() -> void:
	print("Start Game")
	get_tree().change_scene_to_file("res://Assets/Scenes/Maps/map_1.tscn")


func _on_options_button_pressed() -> void:
	print("Open Options")


func _on_exit_button_pressed() -> void:
	print("Exit Game")
	get_tree().quit()
