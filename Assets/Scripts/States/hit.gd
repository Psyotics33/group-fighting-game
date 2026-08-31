extends State

@export var fall_state: State
@export var move_state: State
@export var movement: movement_component

@export var recovery: int = 30

var recovery_timer: float = recovery

func enter() -> void:
	super()
	var blink_tween: Tween = get_tree().create_tween()
	blink_tween.tween_method(set_shader_blink_intensity, 1.0, 0.0, 0.5)

func process_physics(delta: float) -> State:
	
	movement.move(delta, 0)
	movement.apply_gravity(delta, 1, 1)
	
	recovery_timer -= 1 * delta * 60
	if recovery_timer <= 0:
		if parent.is_on_floor():
			return move_state
		else:
			return fall_state
	return null

func set_shader_blink_intensity(new_value: float) -> void:
	parent.sprite.material.set_shader_parameter("blink_intensity", new_value)

func exit() -> void:
	recovery_timer = recovery
	
