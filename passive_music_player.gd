extends AudioStreamPlayer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	volume_linear = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not playing and GlobalVariables.game_phase == 0:
		play()
	if GlobalVariables.game_phase != 0:
		volume_linear = 0
	elif volume_linear < 1:
		volume_linear += 0.125
