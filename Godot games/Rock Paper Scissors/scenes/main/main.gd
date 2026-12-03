extends Node
signal update_score
@onready var animator = $AnimationPlayer
@onready var delay_timer = $delay_timer
@onready var player_1 = $"player 1"
@onready var player_2 = $"player 2"
@onready var p1_control_comp = $"player 1/p1_control_comp"
@onready var p2_control_comp = $"player 2/p2_control_comp"
@onready var PR = $"sound controller/PaperRock"
@onready var RS = $"sound controller/RockScissors"
@onready var SP = $"sound controller/ScissorsPaper"
@onready var SS = $"sound controller/ScissorsScissors"
@onready var RR = $"sound controller/RockRock"
@onready var PP = $"sound controller/PaperPaperwav"
var choice_bank = [0,0]
var game_limit = 3
var players_can_play_new_rounds = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func update_the_score():
	emit_signal("update_score")
func decide_wins():
	match choice_bank:
		[0,2] : 
			player_1.score += 1
			RS.play()
		[1,0] : 
			player_1.score += 1
			PR.play()
		[2,1] : 
			player_1.score += 1
			SP.play()


		[2,0] : 
			player_2.score += 1
			RS.play()
		[0,1] : 
			player_2.score += 1
			PR.play()
		[1,2] : 
			player_2.score += 1
			SP.play()
		
		[0,0] : RR.play()
		[1,1] : PP.play()
		[2,2] : SS.play()
		
		
		
	choice_bank = [0,0]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_1.score == game_limit:
		p1_control_comp.disabled = true
		p2_control_comp.disabled = true
		players_can_play_new_rounds = false
		if delay_timer.is_stopped():
			delay_timer.start()
			RpcGlobals.winner = 1

	if player_2.score == game_limit:
		p1_control_comp.disabled = true
		p2_control_comp.disabled = true
		players_can_play_new_rounds = false
		if delay_timer.is_stopped():
			delay_timer.start()
			RpcGlobals.winner = 2


func _on_player_1_made_choice() -> void:
	decide_wins()
	update_the_score()
	print("player 1: ",player_1.score," Player 2: ", player_2.score)


func _on_delay_timer_timeout() -> void:#end game to victoy scene
	get_tree().change_scene_to_file("res://Rock Paper Scissors/scenes/x_wins/x_wins.tscn")
