extends Panel
@export var main_node: Node
@onready var selected_booster_name = $SelectedBoosterName

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if main_node.selected_booster != "":
		show()
		selected_booster_name.set_text(str(main_node.selected_booster))
	else:
		hide()
