extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_vs_player_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Rock Paper Scissors/scenes/tutorial screen/tutorial.tscn")
