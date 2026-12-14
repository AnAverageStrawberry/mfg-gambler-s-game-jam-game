extends Label



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	offset_transform_enabled = true
	offset_transform_position = (get_viewport_rect().size / (-2 * GlobalVariables.camera_zoom))
	offset_transform_position.x += 4



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GlobalVariables.game_phase > 0:
		text = ("MONEY: " + str(GlobalVariables.money) + "
		ENERGY: " + str(GlobalVariables.energy))
	else:
		text = ("MONEY: " + str(GlobalVariables.money))
	
