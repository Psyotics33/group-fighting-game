extends State

@export var fall_state: State
@export var move_state: State
@export var jump_state: State
@export var movement: movement_component

@export var recovery: int = 30
@export var dash_x_force: float = 300
@export var dash_y_force: float = 300

var recovery_timer: float = recovery
var wants_to_jump: bool = false

func enter() -> void:
	recovery_timer = recovery
	movement.dash(dash_x_force, dash_y_force, parent.direction)
	super()

func process_input(_event: InputEvent) -> State:
	if Input.is_action_pressed("down_p%s" %[parent.player_id]):
		parent.set_collision_mask_value(6, false)
	else:
		parent.set_collision_mask_value(6, true)
	
	return null

func process_physics(_delta: float) -> State:
	
	return null

func process_frame(delta: float) -> State:
	#if Input.is_action_pressed("jump_p%s" %[parent.player_id]):
		#wants_to_jump = true
	
	recovery_timer -= 1 * delta * 60
	
	if recovery_timer <= recovery * 0.5:
		movement.apply_gravity(delta, 1, 1)
		movement.move(delta, 0)
	
	if recovery_timer <= 0:
		exit()
		if parent.is_on_floor():
			#if wants_to_jump:
				#wants_to_jump = false
				#return jump_state
			return move_state
		else:
			return fall_state
	
	return null

func exit() -> void:
	movement.stop()
	recovery_timer = recovery
