extends MarginContainer

@onready var lives_label = $lives
@onready var points_label = $points

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lives_label.set_text(str(Globals.lives))
	points_label.set_text(str(Globals.points))
