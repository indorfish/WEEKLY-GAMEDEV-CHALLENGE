extends Control
@export var main_scene = Node
@onready var player_1_score_text = $MarginContainer2/player_1_score_text
@onready var player_2_score_text = $MarginContainer3/player_2_score_text
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_main_update_score() -> void:
	player_1_score_text.set_text(str(main_scene.player_1.score))
	player_2_score_text.set_text(str(main_scene.player_2.score))
