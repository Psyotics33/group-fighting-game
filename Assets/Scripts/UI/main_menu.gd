extends Control

@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var settings: Panel = $settings
@onready var start_button: Button = $VBoxContainer/StartButton

func _ready() -> void:
	v_box_container.visible = true
	settings.visible = false
	print(Input.get_connected_joypads())
	start_button.grab_focus()

func _on_start_button_pressed() -> void:
	print("Start Game")
	get_tree().change_scene_to_file("res://Assets/Scenes/Maps/map_1.tscn")


func _on_options_button_pressed() -> void:
	print("Open Options")
	v_box_container.visible = false
	settings.visible = true


func _on_exit_button_pressed() -> void:
	print("Exit Game")
	get_tree().quit()


func _on_back_button_pressed() -> void:
	print("Back to main menu")
	v_box_container.visible = true
	settings.visible = false
