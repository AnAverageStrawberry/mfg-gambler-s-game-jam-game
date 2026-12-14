extends Camera2D



const CAMERA_SPEED = 10

var middle 



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	zoom = Vector2(GlobalVariables.camera_zoom, GlobalVariables.camera_zoom)
	position = get_viewport().get_visible_rect().size / (2 * zoom.x)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	zoom = Vector2(GlobalVariables.camera_zoom, GlobalVariables.camera_zoom)
	middle = get_viewport().get_visible_rect().size / (2 * zoom.x)
	if GlobalVariables.game_phase == 0:
		check_for_player_inputs()
	else:
		position = middle

func check_for_player_inputs():
	if Input.is_action_pressed("left"):
		position.x -= CAMERA_SPEED
	if Input.is_action_pressed("right"):
		position.x += CAMERA_SPEED
	if Input.is_action_pressed("up"):
		position.y -= CAMERA_SPEED
	if Input.is_action_pressed("down"):
		position.y += CAMERA_SPEED
	if Input.is_action_just_pressed("R key"):
		position = get_viewport().get_visible_rect().size / (2 * GlobalVariables.camera_zoom)
	
