extends ProgressBar

@onready var timer: Timer = $Timer
@onready var damage_bar: ProgressBar = $DamageBar

@export var character: Player
@export var label: Label

@onready var max_health: int = character.health.max_health


func _ready() -> void:
	max_value = max_health
	value = max_health
	damage_bar.max_value = max_health
	damage_bar.value = max_health
	label.text = "Player %s" %[character.player_id]
	if character.player_id == 2:
		position.x = 390


func _process(_delta: float) -> void:
	if value != character.health.current_health:
		change_health(character.health.current_health)


func change_health(new_health: int) -> void:
	var prev_health: float = value
	var health: int = min(max_value, new_health)
	value = health
	
	if health < prev_health:
		timer.start()
	else:
		damage_bar.value = health
	


func _on_timer_timeout() -> void:
	damage_bar.value = value
