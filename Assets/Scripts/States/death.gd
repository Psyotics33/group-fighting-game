extends State

@export var movement: movement_component

func enter() -> void:
	super()

func process_physics(delta: float) -> State:
	movement.apply_gravity(delta)
	
	if abs(parent.velocity.x) > 0.0:
		parent.velocity.x = move_toward(parent.velocity.x, 0.0, parent.decelaration) * delta * 60
	else:
		parent.velocity.x = 0.0
	
	return null
