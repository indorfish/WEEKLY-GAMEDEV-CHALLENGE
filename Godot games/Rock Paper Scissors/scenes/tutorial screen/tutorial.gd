extends Control

@onready var player_1_indicator = $HBoxContainer/VBoxContainer2/MarginContainer/player_1_ready_indicator
@onready var player_2_indicator = $HBoxContainer/VBoxContainer2/player_2_ready_indicator
var player_1_ready = false
var player_2_ready = false
@onready var delay_timer = $Timer
@onready var animator = $AnimationPlayer
func _ready() -> void:
	pass # Replace with function body.

func next_scene():
	get_tree().change_scene_to_file("res://Rock Paper Scissors/scenes/main/main.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("rock p_1"):
		player_1_indicator.texture.pause = false
		player_1_ready = true
	elif Input.is_action_just_pressed("paper_p1"):
		player_1_indicator.texture.pause = false
		player_1_ready = true
	elif Input.is_action_just_pressed("scissors_p1"):
		player_1_indicator.texture.pause = false
		player_1_ready = true
	
	if Input.is_action_just_pressed("rock_p2"):
		player_2_indicator.texture.pause = false
		player_2_ready = true
	elif Input.is_action_just_pressed("paper_p2"):
		player_2_indicator.texture.pause = false
		player_2_ready = true
	elif Input.is_action_just_pressed("scissors_p2"):
		player_2_indicator.texture.pause = false
		player_2_ready = true

	if player_1_ready and player_2_ready:
		animator.play("next_scene")
