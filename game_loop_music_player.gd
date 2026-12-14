extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GlobalVariables.game_phase == 1:
		volume_linear = min(1, GlobalVariables.time_until_transition / 2) # starts linearly decreasing in volume at 5 seconds till end of game loop
		if not playing:
			play()
		if GlobalVariables.paused:
			volume_linear /= 2
