extends Button
@onready var main_node = $"../../../../../../../.."
@export var its_name = "test_booster"
@export var cost = 2
@export var speed = 2#That is, X pies per second.
@onready var booster_name_label = $BoosterContainer/BoosterStats/BoosterName
@onready var speed_label = $BoosterContainer/BoosterStats/Speed
@onready var cost_label = $BoosterContainer/BoosterStats/cost
var time = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	booster_name_label.set_text(str(its_name))
	speed_label.set_text(str("SPEED ",speed))
	cost_label.set_text(str("COST: ",cost))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if main_node.pies <= cost:#disable button if pies are not enough
		disabled = true
	else:
		disabled = false
 

func _on_pressed() -> void:
	main_node.selected_booster = its_name#assign name to the selected_booster
