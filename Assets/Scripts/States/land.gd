extends State

@export var fall_state: State
@export var move_state: State
@export var jump_state: State
@export var attack_state: State
@export var movement: movement_component
@export var cloud_puff: CPUParticles2D

@export var recovery: int = 1

var recovery_timer: float = recovery
var wants_to_jump: bool = false

func enter() -> void:
	super()
	cloud_puff.emitting = true

func process_input(_event: InputEvent) -> State:
	if Input.is_action_pressed("down_p%s" %[parent.player_id]) and Input.is_action_pressed("jump_p%s" %[parent.player_id]):
		parent.set_collision_mask_value(6, false)
	else:
		parent.set_collision_mask_value(6, true)
	if Input.is_action_pressed("base_attack_p%s" %[parent.player_id]):
		return attack_state
	return null

func process_physics(delta: float) -> State:
	var move_direction: float = Input.get_axis("left_p%s" %[parent.player_id], "right_p%s" %[parent.player_id])
	
	movement.move(delta, move_direction)
	
	if !parent.is_on_floor():
		cloud_puff.emitting = false
		return fall_state
	return null

func process_frame(delta: float) -> State:
	if Input.is_action_pressed("jump_p%s" %[parent.player_id]):
		wants_to_jump = true
	
	recovery_timer -= 1 * delta * 60
	if recovery_timer <= 0:
		recovery_timer = recovery
		cloud_puff.emitting = false
		if wants_to_jump:
			wants_to_jump = false
			return jump_state
		return move_state
	
	
	return null
