extends State

@export var idle_state: State
@export var fall_state: State
@export var movement: movement_component

func enter() -> void:
	super()
	movement.jump()

func process_input(_event: InputEvent) -> State:
	#if Input.is_action_just_released("jump_p%s" %[parent.player_id]):
		#parent.velocity.y = 0.0
	return null

func process_physics(delta: float) -> State:
	var move_direction: float = Input.get_axis("left_p%s" %[parent.player_id], "right_p%s" %[parent.player_id])
	
	movement.apply_gravity(delta)
	
	if parent.velocity.y >= 0:
		return fall_state
	
	movement.move(delta, move_direction)
	
	return null
