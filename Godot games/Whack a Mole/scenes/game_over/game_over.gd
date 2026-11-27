extends Control
@onready var score_text = $score/VBoxContainer/score_text
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var score = Globals.points
	score_text.set_text(str(score))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_retry_pressed() -> void:
	Globals.reset_lives()
	get_tree().change_scene_to_file("res://Whack a Mole/scenes/main/main.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
