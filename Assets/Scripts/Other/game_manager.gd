extends Node2D
class_name GameManager


func _ready() -> void:
	change_scene("res://Assets/Scenes/UI/main_menu.tscn")


func change_scene(scene_path: String) -> void:
	# load new scene then check if the scene has propely loaded otherwise don't change the scene
	var new_scene: Node = load(scene_path).instantiate()
	if !new_scene:
		print("Failed to load scene :", scene_path)
		return
	
	# remove the previous scene
	for child in get_children():
		child.queue_free()
		await child.tree_exited
	print("previous scene destroyed")
	
	# create the new scene
	if new_scene.is_in_group("menus"):
		var canvas_layer: CanvasLayer = CanvasLayer.new()
		add_child(canvas_layer)
		canvas_layer.add_child(new_scene)
	else:
		add_child(new_scene)
	
	if new_scene.is_in_group("maps"):
		# must be modified when character chooser is created to allow different characters to be loaded
		var player_1: Node = load("res://Assets/Scenes/Characters/invader.tscn").instantiate()
		var player_2: Node = load("res://Assets/Scenes/Characters/invader.tscn").instantiate()
		
		# assign player IDs (important to do before creating the nodes)
		player_1.player_id = 1
		player_2.player_id = 2
		
		# create player nodes
		new_scene.add_child(player_1)
		new_scene.add_child(player_2)
		
		# teleport P1 to his start location
		player_1.position.x = new_scene.x_P1_start_location
		player_1.position.y = new_scene.y_P1_start_location
		
		# teleport P2 to his start location
		player_2.position.x = new_scene.x_P2_start_location
		player_2.position.y = new_scene.y_P2_start_location
		
	
	print("new scene succesfully loaded !")
