extends Node2D
var implements_visibility = [1,0,0,0]
enum states {DECIDING, ROCK, PAPER, SCISSORS}
var current_state = states.DECIDING
var selected_state = null
@onready var fist = $Fist
@onready var rock = $Rock
@onready var paper = $Paper
@onready var scissors = $Scissors
@onready var animator = $"../AnimationPlayer"
@onready var flash_fx = $"../flash_fx"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func change_state(new_state):
	current_state = new_state
	flash_fx.play("poof")
	

func pick_inputs():
	if Input.is_action_just_pressed("rock p_2"):
		selected_state = states.ROCK
	if Input.is_action_just_pressed("paper_p2"):
		selected_state = states.PAPER
	if Input.is_action_just_pressed("scissors_p2"):
		selected_state = states.SCISSORS


func set_implements_visibility():
	fist.visible = implements_visibility[0]
	rock.visible = implements_visibility[1]
	paper.visible = implements_visibility[2]
	scissors.visible = implements_visibility[3]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	set_implements_visibility()
	if current_state == states.DECIDING:
		implements_visibility = [1,0,0,0]
		pick_inputs()
		animator.play("shake")
	if current_state == states.ROCK:
		implements_visibility = [0,1,0,0]
		if Input.is_action_just_pressed("next_round"):
			change_state(states.DECIDING)
	if current_state == states.PAPER:
		implements_visibility = [0,0,1,0]
		if Input.is_action_just_pressed("next_round"):
			change_state(states.DECIDING)
	if current_state == states.SCISSORS:
		implements_visibility = [0,0,0,1]
		if Input.is_action_just_pressed("next_round"):
			change_state(states.DECIDING)
		
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "shake":
		if selected_state != null:
			change_state(selected_state)
			selected_state = null
		else:
			selected_state = null
			change_state(states.ROCK)
