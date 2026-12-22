extends Node
@export var parent_node: Node
@export var main_node: Node
var boost_1 = load("res://Idle Clicker/scenes/boosters/test booster/test_booster.tscn")
var micro_oven = load("res://Idle Clicker/scenes/boosters/micro_oven.tscn")
@export var message_node: Node
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawn_booster(booster):
	var booster_scene
	match booster:#Match the booster names of the main node to the to be spawned the nodes
		"test_booster" : booster_scene = boost_1
		"Micro Oven" : booster_scene = micro_oven

	var booster_inst = booster_scene.instantiate()
	booster_inst.main_node = main_node#give the instanced node access to the main node
	if main_node.pies < booster_inst.cost:
		message_node.insufficient_funds_mess()#Cue insufficient funds message
		main_node.selected_booster = ""#Remove the selected booster if pies are inadequate
		return
	else:
		main_node.pies -= booster_inst.cost#Subtract the cost from the pies
		booster_inst.global_position.x = parent_node.global_position.x + parent_node.size.x/2 #position the nodes on the buttons
		booster_inst.global_position.y = parent_node.global_position.y + parent_node.size.y/2
		add_child(booster_inst)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_slot_pressed() -> void:
	var booster_children_no = get_child_count()
	if booster_children_no < 1:#Cap boosters to 1 per slot
		if main_node.selected_booster != "":#Add nodes that are not null to avoid errors
			spawn_booster(main_node.selected_booster)
