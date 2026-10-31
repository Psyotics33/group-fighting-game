extends State

@export var fall_state: State
@export var special_attack: State
@export var movement: movement_component

@export var max_charge_time: int = 120

var charge_time: float = 0.0

func enter() -> void:
	super()
	charge_time = 0.0


func process_input(_event: InputEvent) -> State:
	if !Input.is_action_pressed("special_p%s" %[parent.player_id]):
		exit()
		return special_attack
	return null


func process_physics(delta: float) -> State:
	
	movement.stop()
	
	charge_time += 1 * delta * 60
	if charge_time >= max_charge_time:
		exit()
		return special_attack
	return null


func exit() -> void:
	charge_time = 0
	
