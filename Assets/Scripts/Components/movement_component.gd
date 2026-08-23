class_name movement_component
extends Node

@export var parent: CharacterBase

@export var speed : float = 100.0
@export var jump_force : float = 100.0
@export var acceleration: float = 4.0
@export var gravity_acceleration: float = 4.0
@export var in_air_acceleration: float = 2.0

func _physics_process(_delta: float) -> void:
	if parent.velocity.x < 0:
		parent.direction = -1
	if parent.velocity.x > 0:
		parent.direction = 1
	parent.orientation.scale.x = parent.direction
	
	parent.move_and_slide()

func apply_gravity(delta: float) -> void:
	if parent.velocity.y < parent.gravity:
		parent.velocity.y = move_toward(parent.velocity.y, parent.gravity, gravity_acceleration) * delta * 60
	else:
		parent.velocity.y = parent.gravity
	

func move(delta: float) -> void:
	var movement : float = Input.get_axis("left_p%s" %[parent.player_id], "right_p%s" %[parent.player_id]) * speed * delta * 60
	
	if parent.velocity.x != movement:
		parent.velocity.x = move_toward(parent.velocity.x, movement, acceleration) * delta * 60
	else:
		parent.velocity.x = movement
	

func jump() -> void:
	parent.velocity.y = -jump_force
	
