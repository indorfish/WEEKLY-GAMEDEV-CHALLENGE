extends Node2D
@onready var clicks = $UI/MarginContainer/Panel/Clicks
var counts = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_click_me_pressed() -> void:
	counts += 1
	clicks.set_text(str(counts))
