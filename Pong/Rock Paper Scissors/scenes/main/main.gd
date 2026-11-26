extends Node2D
enum states {DECIDING, ROCK, PAPER, SCISSORS}
var current_state = states.DECIDING
@onready var animator = $AnimationPlayer
@onready var player_1 = $"player 1"
@onready var player_2 = $"player 2"

func change_state(new_state):
	current_state = new_state

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(current_state)
	if current_state == states.DECIDING:
		animator.play("shake")
	if current_state == states.ROCK:
		player_1.implements_visibility[0] = 0
		player_1.implements_visibility[1] = 1



func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "shake":
		change_state(states.ROCK)
