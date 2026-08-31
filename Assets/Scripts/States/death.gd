extends State

@export var movement: movement_component
@export var death_time: int = 60

var death_timer: float = death_time

func enter() -> void:
	super()

func process_physics(delta: float) -> State:
	movement.apply_gravity(delta, 1, 1)
	
	movement.move(delta, 0)
	
	death_timer -= 1 * delta * 60
	if death_timer <= 0:
		parent.queue_free()
	
	return null
