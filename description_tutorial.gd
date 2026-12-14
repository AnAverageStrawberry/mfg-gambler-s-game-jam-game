extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(20, 100 + get_viewport_rect().size.y / GlobalVariables.camera_zoom)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
