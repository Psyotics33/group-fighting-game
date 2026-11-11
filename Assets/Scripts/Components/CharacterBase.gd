extends CharacterBody2D
class_name CharacterBase

@export var animations: AnimationPlayer
@export var state_machine: StateMachine
@export var sprite: AnimatedSprite2D
@export var orientation: Node2D
@export var movement: movement_component
@export var health: health_component
@export var gravity_multiplier: float = 1

@onready var direction : int = 1

@onready var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity") * gravity_multiplier


func _ready() -> void:
	state_machine.init(self, animations)


func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_pressed("ui_cancel"):
		get_tree().quit()
	state_machine.process_input(event)


func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)


func _process(delta: float) -> void:
	state_machine.process_frame(delta)


func _on_health_component_no_health() -> void:
	pass
