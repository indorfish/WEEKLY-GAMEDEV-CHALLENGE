extends Node2D
class_name  booster
@export var cost = 2
@export var speed = 2#That is, X pies per second./8

var time = 0
var main_node: Node#This is assigned upon instancing
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func one_sec(delta):
	time += delta
	if int(time) == 1:
		time = 0
		return true
	else:
		return false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if one_sec(delta):#add pies every seconds
		main_node.pies += speed
