extends Control

@export_multiline var title: String
@export_multiline var body: String
@onready var title_label_node = $Message/TitleLabel
@onready var body_label_node = $Message/BodyLabel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func insufficient_funds_mess():
	show()
	title = "Alert!"
	body = "Insufficient pies"
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	title_label_node.set_text(str(title))
	body_label_node.set_text(str(body))


func _on_close_button_pressed() -> void:
	hide()
