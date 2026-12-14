extends CPUParticles2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale = Vector2(1, 1)
	hide()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position = get_global_mouse_position()
	move_to_front()
	
	if GlobalVariables.gatling_gun:
		show()
	else:
		hide()
	
	show()
