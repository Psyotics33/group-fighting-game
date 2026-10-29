class_name hurtbox_component
extends Area2D

@export var hit_state: State
@export var health: health_component
@export var movement: movement_component
@export var parent: CharacterBody2D

func _ready() -> void:
	if parent.player_id == 1:
		set_collision_layer_value(1, true)
		set_collision_mask_value(4, true)
	if parent.player_id == 2:
		set_collision_layer_value(3, true)
		set_collision_mask_value(2, true)
	

func _on_area_entered(hitbox: hitbox_component) -> void:
	parent.state_machine.change_state(hit_state)
	health.take_damage(hitbox.damage)
	movement.knockback(hitbox.parent.direction, hitbox.knockback_x_force, hitbox.knockback_y_force)
	print(hitbox.damage)
