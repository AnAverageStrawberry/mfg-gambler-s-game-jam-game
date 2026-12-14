extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	volume_linear = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GlobalVariables.game_phase == 2:
		if not playing:
			play()
		
		volume_linear = min(2, GlobalVariables.time_until_transition / 10) # starts linearly decreasing in volume at 5 seconds till end of game loop
		
		if GlobalVariables.paused:
			volume_linear /= 2
