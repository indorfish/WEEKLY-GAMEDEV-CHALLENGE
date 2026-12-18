extends Node
@export var parent_node: Node
@export var main_node: Node
var boost_1 = load("res://Idle Clicker/scenes/boosters/test booster/test_booster.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawn_booster(booster):
	var booster_scene
	match booster:#Match the booster strings of the main node to the spawned the nodes
		"test_booster" : booster_scene = boost_1
	var booster_inst = booster_scene.instantiate()
	booster_inst.global_position.x = parent_node.global_position.x + parent_node.size.x/2
	booster_inst.global_position.y = parent_node.global_position.y + parent_node.size.y/2
	add_child(booster_inst)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_slot_pressed() -> void:
	var booster_children_no = get_child_count()
	if booster_children_no < 1:
		spawn_booster(main_node.selected_booster)
