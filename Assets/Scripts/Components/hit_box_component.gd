class_name hitbox_component
extends Area2D

@export var damage : int = 1
@export var knockback_x_force: float = 100.0
@export var knockback_y_force: float = 100.0
@export var parent: CharacterBody2D

func _ready() -> void:
	if parent.player_id == 1:
		set_collision_layer_value(2, true)
		set_collision_mask_value(3, true)
	if parent.player_id == 2:
		set_collision_layer_value(4, true)
		set_collision_mask_value(1, true)
		
	
