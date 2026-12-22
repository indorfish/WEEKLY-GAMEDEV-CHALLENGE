extends Node2D
@onready var pies_made = $Control/HBoxContainer/VBoxContainer2/HBoxContainer/VBoxContainer2/PiesMade/PiesMadeLabel
@onready var time_left = $Control/HBoxContainer/VBoxContainer2/HBoxContainer/VBoxContainer/TimeLeft/TimeLeftLabel
@onready var timer_node = $MiscNodes/Timer
@export var pies = 0
@export var selected_booster = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func count_time():
	var seconds = 0
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pie_pressed() -> void:
	pies += 1


func _on_timer_timeout() -> void:
	pies_made.set_text(str(pies," /100000"))#update pie count
