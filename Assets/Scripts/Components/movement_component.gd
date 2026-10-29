class_name movement_component
extends Node

@export var parent: CharacterBase

@export var speed : float = 100.0
@export var jump_force : float = 100.0
@export var acceleration: float = 4.0
@export var deceleration: float = 4.0
@export var gravity_acceleration: float = 4.0
@export var in_air_acceleration: float = 2.0
@export var in_air_deceleration: float = 4.0

func _physics_process(_delta: float) -> void:
	
	parent.move_and_slide()

func apply_gravity(delta: float, gravity_acceleration_multiplier: float, gravity_multiplier: float) -> void:
	if parent.velocity.y < parent.gravity * gravity_multiplier:
		parent.velocity.y = move_toward(parent.velocity.y, parent.gravity * gravity_multiplier, gravity_acceleration * gravity_acceleration_multiplier) * delta * 60
	else:
		parent.velocity.y = parent.gravity * gravity_multiplier
	

func move(delta: float, move_direction: float) -> void:
	var movement : float = move_direction * speed * delta * 60
	
	if movement < 0:
		parent.direction = -1
	if movement > 0:
		parent.direction = 1
	parent.orientation.scale.x = parent.direction
	
	if parent.velocity.x != movement and parent.is_on_floor():
		if parent.velocity.x < 0 and 0 < movement or parent.velocity.x > 0 and 0 > movement:
			parent.velocity.x = move_toward(parent.velocity.x, movement, acceleration + deceleration) * delta * 60
		if  movement == 0:
			parent.velocity.x = move_toward(parent.velocity.x, movement, deceleration) * delta * 60
		else:
			parent.velocity.x = move_toward(parent.velocity.x, movement, acceleration) * delta * 60
	
	elif parent.velocity.x != movement and !parent.is_on_floor():
		if parent.velocity.x < 0 and 0 < movement or parent.velocity.x > 0 and 0 > movement:
			parent.velocity.x = move_toward(parent.velocity.x, movement, in_air_acceleration + in_air_deceleration) * delta * 60
		if  movement == 0:
			parent.velocity.x = move_toward(parent.velocity.x, movement, in_air_deceleration) * delta * 60
		else:
			parent.velocity.x = move_toward(parent.velocity.x, movement, in_air_acceleration) * delta * 60
	
	else:
		parent.velocity.x = movement
	

func dash(x_force: float, y_force: float, direction: int) -> void:
	parent.velocity.x = x_force * direction
	parent.velocity.y = -y_force

func jump() -> void:
	parent.velocity.y = -jump_force
	
func knockback(direction: int, x_force: float, y_force: float) -> void:
	parent.velocity.x = x_force * direction
	parent.velocity.y = -y_force

func stop() -> void:
	parent.velocity.x = 0
	parent.velocity.y = 0
