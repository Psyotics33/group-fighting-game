extends State

@export var idle_state: State
@export var fall_state: State
@export var movement: movement_component
@export var cloud_puff: CPUParticles2D

func enter() -> void:
	super()
	cloud_puff.emitting = true
	movement.jump()

func process_input(_event: InputEvent) -> State:
	#if Input.is_action_just_released("jump_p%s" %[parent.player_id]):
		#parent.velocity.y = 0.0
	return null

func process_physics(delta: float) -> State:
	var move_direction: float = Input.get_axis("left_p%s" %[parent.player_id], "right_p%s" %[parent.player_id])
	
	if Input.is_action_pressed("down_p%s" %[parent.player_id]):
		movement.apply_gravity(delta, 2, 1.2)
	else:
		movement.apply_gravity(delta, 1, 1)
	
	if parent.velocity.y >= 0:
		exit()
		return fall_state
	
	movement.move(delta, move_direction)
	
	return null

func exit() -> void:
	cloud_puff.emitting = false
	
