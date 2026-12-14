extends ProgressBar

signal end_of_frame

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	min_value = 0
	size = Vector2(100, 20)
	end_of_frame.connect(delay_this_please)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	max_value = GlobalVariables.max_energy
	value = GlobalVariables.energy
	if GlobalVariables.game_phase >= 1:
		show()
	else:
		hide()
	end_of_frame.emit()


func delay_this_please():
	move_to_front()
