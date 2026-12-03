extends Control

@onready var win_text_node = $Node2D/win_text
@onready var delay_timer = $delay_timer
var can_move_on = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	delay_timer.start()
	if RpcGlobals.winner == 0:
		win_text_node.set_text("DRAW")
	elif RpcGlobals.winner == 1:
		win_text_node.set_text("PLAYER 1 WINS!")
	elif RpcGlobals.winner == 2:
		win_text_node.set_text("PLAYER 2 WINS!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can_move_on == true:
		if Input.is_anything_pressed():
			get_tree().change_scene_to_file("res://Rock Paper Scissors/scenes/mode_select_screen/mode_select_screen.tscn")


func _on_delay_timer_timeout() -> void:
	can_move_on = true
