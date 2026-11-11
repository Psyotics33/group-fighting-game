extends State

@export var movement: movement_component
@export var death_time: int = 144

var death_timer: float = death_time

func enter() -> void:
	super()

func process_physics(delta: float) -> State:
	movement.apply_gravity(delta, 1, 1)
	
	movement.move(delta, 0)
	
	death_timer -= 1 * delta * 60
	if death_timer <= 0:
		
		# must be changed, only temporary
		get_tree().get_first_node_in_group("game_manager").change_scene("res://Assets/Scenes/UI/main_menu.tscn")
	
	return null
