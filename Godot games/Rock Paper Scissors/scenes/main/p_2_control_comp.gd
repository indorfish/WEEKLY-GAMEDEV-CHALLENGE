extends Node

@export var parent = Node
@export var main_node = Node
@export var disabled = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func pick_inputs():
	if disabled:
		return
	if Input.is_action_just_pressed("rock p_2"):
		parent.selected_state = parent.states.ROCK
		main_node.choice_bank[1] = 0
	if Input.is_action_just_pressed("paper_p2"):
		parent.selected_state = parent.states.PAPER
		main_node.choice_bank[1] = 1
	if Input.is_action_just_pressed("scissors_p2"):
		parent.selected_state = parent.states.SCISSORS
		main_node.choice_bank[1] = 2
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
