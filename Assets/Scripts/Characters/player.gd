extends CharacterBase
class_name Player

@export var death_state: State
@export var hit_state: State
@export var fall_state: State
@export var jump_state: State
@export var attack_1_state: State
@export var attack_2_state: State
@export var air_attack_basic_state: State
@export var special_attack_charge: State
@export var special_attack: State

@export var player_id: int = 1
@export var coyote_time: int = 10
@export var air_jump_num: int = 2
@export var combo_len: int = 2
@export var combo_time: int = 10
@export var attack_buffer: int = 20
@export var air_attacks_num: int = 2

var can_act: bool = true

var coyote_timer: float = coyote_time
var available_coyote_time: bool = true
var can_air_jump: bool = false

var current_air_jump_num: int = air_jump_num
var wants_to_jump_time: float = coyote_time
var wants_to_jump: bool = false


var current_combo_time: float = combo_time
var current_combo: int = 0

var wants_to_attack: bool = false
var current_attack_buffer: float = attack_buffer

var wants_to_special: bool = false

var current_air_attacks_num: int = air_attacks_num


func _process(delta: float) -> void:
	super(delta)
	
	# deals whith action restrictions due to current state
	if state_machine.current_state == death_state or state_machine.current_state == hit_state or state_machine.current_state == air_attack_basic_state or state_machine.current_state == attack_1_state or state_machine.current_state == attack_2_state or state_machine.current_state == special_attack:
		can_act = false
	else:
		can_act = true
	
	
	# deals with air jumps
	if state_machine.current_state == fall_state and can_act and coyote_timer > 0 and available_coyote_time and can_air_jump and Input.is_action_pressed("jump_p%s" %[player_id]):
		state_machine.change_state(jump_state)
		available_coyote_time = false
		can_air_jump = false
	
	elif state_machine.current_state == fall_state and can_act and can_air_jump and current_air_jump_num > 0 and Input.is_action_pressed("jump_p%s" %[player_id]):
		can_air_jump = false
		current_air_jump_num -= 1
		state_machine.change_state(jump_state)
	
	elif state_machine.current_state == fall_state and can_act and wants_to_jump and current_air_jump_num > 0 and wants_to_jump_time > 0:
		can_air_jump = false
		current_air_jump_num -= 1
		wants_to_jump = false
		state_machine.change_state(jump_state)
	
	if Input.is_action_just_released("jump_p%s" %[player_id]):
		can_air_jump = true
	if Input.is_action_pressed("jump_p%s" %[player_id]):
		if can_air_jump:
			wants_to_jump = true
			wants_to_jump_time = coyote_time
		can_air_jump = false
	
	# deals whith coyote time + resets when on floor
	if state_machine.current_state == jump_state:
		available_coyote_time = false
	
	if is_on_floor():
		coyote_timer = coyote_time
		available_coyote_time = true
		current_air_jump_num = air_jump_num
		current_air_attacks_num = air_attacks_num
	else:
		coyote_timer -= 1 * delta * 60
		wants_to_jump_time -= 1 * delta * 60
	
	
	# deals with base attack 
	if Input.is_action_pressed("base_attack_p%s" %[player_id]):
		wants_to_attack = true
		wants_to_special = false
		current_attack_buffer = attack_buffer
	# deals whith special attack on ground
	elif  Input.is_action_pressed("special_p%s" %[player_id]):
		wants_to_attack = false
		wants_to_special = true
		current_attack_buffer = attack_buffer
	else:
		current_attack_buffer -= 1 * delta * 60
	
	if current_attack_buffer <= 0:
		wants_to_attack = false
		wants_to_special = false
	
	# deals with base attack combo
	if wants_to_attack and can_act and is_on_floor() and current_combo < combo_len :
		current_combo += 1
		current_combo_time = combo_time
		if current_combo == 1:
			state_machine.change_state(attack_1_state)
		elif current_combo == 2:
			state_machine.change_state(attack_2_state)
	
	elif current_combo_time >= 0 and can_act:
		current_combo_time -= 1 * delta * 60
	
	if current_combo_time <= 0:
		current_combo = 0
	
	# deals with base air attack
	if wants_to_attack and current_air_attacks_num > 0:
		if state_machine.current_state == fall_state or state_machine.current_state == jump_state:
			current_air_attacks_num -= 1
			state_machine.change_state(air_attack_basic_state)
	
	# deals whith special attack on ground
	if wants_to_special and can_act and is_on_floor() and state_machine.current_state != special_attack_charge:
		state_machine.change_state(special_attack_charge)



func _on_health_component_no_health() -> void:
	state_machine.change_state(death_state)



func _on_health_component_taking_damage(_damage: int) -> void:
	pass
