extends Label


var startPosition
var ready_for_taking_the_start_position = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if startPosition:
		if sqrt(pow(global_position.x - startPosition.x, 2) + pow(global_position.y - startPosition.y, 2)) > get_viewport_rect().size.x / GlobalVariables.camera_zoom:
			show()
		else:
			hide()
	
	
	if ready_for_taking_the_start_position > 0:
		ready_for_taking_the_start_position -= 1
		if ready_for_taking_the_start_position <= 0:
			ready_for_taking_the_start_position = 0
			startPosition = global_position
	
