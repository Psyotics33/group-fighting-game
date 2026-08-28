class_name hurtbox_component
extends Area2D

@export var health: health_component
@export var movement: movement_component

func _on_area_entered(hitbox: hitbox_component) -> void:
	health.take_damage(hitbox.damage)
