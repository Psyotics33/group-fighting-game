extends State

@export var fall_state: State
@export var move_state: State
@export var jump_state: State
@export var attack_state: State
@export var movement: movement_component

func enter() -> void:
	super()

func process_input(_event: InputEvent) -> State:
	if Input.is_action_pressed("down_p%s" %[parent.player_id]) and Input.is_action_pressed("jump_p%s" %[parent.player_id]):
		parent.set_collision_mask_value(6, false)
	else:
		parent.set_collision_mask_value(6, true)
	if Input.is_action_pressed("jump_p%s" %[parent.player_id]) and parent.is_on_floor():
		return jump_state
	if Input.is_action_pressed("left_p%s" %[parent.player_id]) or Input.is_action_pressed("right_p%s" %[parent.player_id]):
		return move_state
	if Input.is_action_pressed("base_attack_p%s" %[parent.player_id]):
		return attack_state
	return null

func process_physics(delta: float) -> State:
	movement.move(delta, 0)
	
	if !parent.is_on_floor():
		return fall_state
	return null
