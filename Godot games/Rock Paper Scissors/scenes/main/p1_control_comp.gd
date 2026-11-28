extends Node
@export var parent = Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.\
	
func pick_inputs():
	if Input.is_action_just_pressed("rock p_1"):
		parent.selected_state = parent.states.ROCK
	if Input.is_action_just_pressed("paper_p1"):
		parent.selected_state = parent.states.PAPER
	if Input.is_action_just_pressed("scissors_p1"):
		parent.selected_state = parent.states.SCISSORS

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
