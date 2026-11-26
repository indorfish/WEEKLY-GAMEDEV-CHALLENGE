extends Node2D
var implements_visibility = [1,0,0,0]
@onready var fist = $Fist
@onready var rock = $Rock
@onready var paper = $Paper
@onready var scissors = $Scissors
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	fist.visible = implements_visibility[0]
	rock.visible = implements_visibility[1]
	paper.visible = implements_visibility[2]
	scissors.visible = implements_visibility[2]
