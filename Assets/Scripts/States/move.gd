extends State

@export var idle_state: State
@export var jump_state: State
@export var fall_state: State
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
	if Input.is_action_pressed("base_attack_p%s" %[parent.player_id]):
		return attack_state
	return null

func process_physics(delta: float) -> State:
	var move_direction: float = Input.get_axis("left_p%s" %[parent.player_id], "right_p%s" %[parent.player_id])
	
	movement.move(delta, move_direction)
	
	if parent.velocity.x == 0:
		return idle_state
	
	if !parent.is_on_floor():
		return fall_state
	
	return null
