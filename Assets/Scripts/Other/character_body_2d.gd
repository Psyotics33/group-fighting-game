extends CharacterBase
class_name Player

@export var death_state: State
@export var fall_state: State
@export var jump_state: State
@export var player_id: int = 1
@export var coyote_time: int = 10

var coyote_timer: float = coyote_time
var available_coyote_time: bool = true
var can_air_jump: bool = false

func _process(delta: float) -> void:
	super(delta)
	if state_machine.current_state == fall_state and coyote_timer > 0 and available_coyote_time and can_air_jump and Input.is_action_pressed("jump_p%s" %[player_id]):
		state_machine.change_state(jump_state)
		available_coyote_time = false
		can_air_jump = false
	
	if Input.is_action_just_released("jump_p%s" %[player_id]):
		can_air_jump = true
	
	if state_machine.current_state == jump_state:
		available_coyote_time = false
	
	if is_on_floor():
		coyote_timer = coyote_time
		available_coyote_time = true
	else:
		coyote_timer -= 1 * delta * 60

func _on_health_component_no_health() -> void:
	state_machine.change_state(death_state)

func _on_health_component_taking_damage(_damage: int) -> void:
	pass
