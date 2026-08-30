class_name health_component
extends Node

@export var max_health : int = 3

@onready var current_health : int = max_health

signal no_health
signal healing(healing_amount: int)
signal taking_damage(damage: int)

func take_damage(damage: int) -> void:
	print("ouch")
	emit_signal("taking_damage", damage)
	current_health -= damage
	if current_health <= 0:
		current_health = 0
		emit_signal("no_health")

func heal(healing_amount: int) -> void:
	emit_signal("healing", healing_amount)
	if current_health < max_health:
		current_health += healing_amount
	if current_health > max_health:
		current_health = max_health
