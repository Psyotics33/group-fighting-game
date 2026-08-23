extends CharacterBase
class_name Player

@export var death_state: State
@export var player_id: int = 1

func _on_health_component_no_health() -> void:
	state_machine.change_state(death_state)

func _on_health_component_taking_damage(_damage: int) -> void:
	pass
