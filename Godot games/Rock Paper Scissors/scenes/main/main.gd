extends Node

@onready var animator = $AnimationPlayer
@onready var player_1 = $"player 1"
@onready var player_2 = $"player 2"
@onready var PR = $"sound controller/PaperRock"
@onready var RS = $"sound controller/RockScissors"
@onready var SP = $"sound controller/ScissorsPaper"
@onready var SS = $"sound controller/ScissorsScissors"
@onready var RR = $"sound controller/RockRock"
@onready var PP = $"sound controller/PaperPaperwav"
var choice_bank = [0,0]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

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
	pass


func _on_player_1_made_choice() -> void:
	decide_wins()
	print("player 1: ",player_1.score," Player 2: ", player_2.score)
