extends Label


const MAX_TIME_UNTIL_HIDDEN : float = 4.0

var time_until_hidden = MAX_TIME_UNTIL_HIDDEN

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalVariables.game_phase == 2 and time_until_hidden > 0:
		if time_until_hidden == MAX_TIME_UNTIL_HIDDEN:
			scale = Vector2(14, 14)
		else:
			scale = lerp(scale, Vector2(7, 7), 0.1)
		
		label_settings.font_color = Color(0.424, 0.0, 0.0, 1.0)
		
		show()
		text = "FRENETIC MODE"
		position = Vector2((get_viewport().get_visible_rect().size.x - size.x) / (2 * GlobalVariables.camera_zoom), (get_viewport().get_visible_rect().size.y - size.y) / (2 * GlobalVariables.camera_zoom))
		
		pivot_offset = size / 2
		time_until_hidden -= delta
		if time_until_hidden < 0:
			time_until_hidden = 0
	else:
		hide()
		if GlobalVariables.game_phase != 2:
			time_until_hidden = MAX_TIME_UNTIL_HIDDEN
			text = "FRENETIC MODE"
			if GlobalVariables.tutorial_phase < 2 and GlobalVariables.paused:
				label_settings.font_color = Color(0, 0, 0)
				show()
				scale = Vector2(2, 2)
				position = Vector2((get_viewport().get_visible_rect().size.x - size.x) / (2 * GlobalVariables.camera_zoom), (get_viewport().get_visible_rect().size.y - size.y) / (2 * GlobalVariables.camera_zoom))
				if GlobalVariables.tutorial_phase == 0:
					text = "CLICK COIN TO GAIN MONEY"
				else:
					text = "CLICK STRAWBERRY TO GET YOUR ENERGY BACK
					ENERGY IS USED WHEN YOU COLLECT COINS"
				position.x -= 50
				pivot_offset = size / 2
