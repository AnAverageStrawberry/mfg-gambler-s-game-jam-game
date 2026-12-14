extends Label


var are_we_reverting_button_bought_last_frame_immediately : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	position = Vector2((get_viewport().get_visible_rect().size.x - size.x) / (2 * GlobalVariables.camera_zoom), -200 + (get_viewport().get_visible_rect().size.y - size.y) / (2 * GlobalVariables.camera_zoom))
	pivot_offset = size / 2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GlobalVariables.game_phase == 0 and GlobalVariables.tutorial_phase == 2:
		show()
	else:
		hide()
	
	if GlobalVariables.button_bought_last_frame != -1:
		if are_we_reverting_button_bought_last_frame_immediately:
			GlobalVariables.button_bought_last_frame = -1
			are_we_reverting_button_bought_last_frame_immediately = false
		else:
			are_we_reverting_button_bought_last_frame_immediately = true
