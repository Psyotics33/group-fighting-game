extends CharacterBody2D
class_name CharacterBase

@export var animations: AnimationPlayer
@export var state_machine: StateMachine
@export var sprite: AnimatedSprite2D
@export var orientation: Node2D
@export var movement: movement_component

@onready var direction : int = 1

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	state_machine.init(self, animations)

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)

func _process(delta: float) -> void:
	state_machine.process_frame(delta)

func _on_health_component_no_health() -> void:
	pass
