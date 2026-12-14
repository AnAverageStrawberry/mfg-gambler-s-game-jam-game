extends Node2D

const TARGET_DISTANCE = 50 # pixels between the energy bar and player cursor
const SPEED = 0.08 # should be between 0 and 1 - this is how far it goes towards the desired point per frame

signal end_of_frame

func length_between(pos1: Vector2, pos2 : Vector2):
	return sqrt(pow(pos1.x - pos2.x, 2.0) + pow(pos1.y - pos2.y, 2.0))


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = get_global_mouse_position()
	end_of_frame.connect(do_this_later)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	end_of_frame.emit()

func ggmpaftb():
	return get_global_mouse_position_accounting_for_the_bar()

func get_global_mouse_position_accounting_for_the_bar():
	var mouse_pos = get_global_mouse_position()
	if mouse_pos.x > position.x:
		if mouse_pos.x > position.x + $"Energy Bar".size.x / 2:
			mouse_pos.x -= $"Energy Bar".size.x / 2
		else:
			mouse_pos.x = position.x + 1
	elif mouse_pos.x < position.x:
		if mouse_pos.x < position.x - $"Energy Bar".size.x / 2:
			mouse_pos.x += $"Energy Bar".size.x / 2
		else:
			mouse_pos.x = position.x - 1
	
	
	if mouse_pos.y > position.y:
		if mouse_pos.y > position.y + $"Energy Bar".size.y / 2:
			mouse_pos.y -= $"Energy Bar".size.y / 2
		else:
			mouse_pos.y = position.y + 1
	elif mouse_pos.y < position.y:
		if mouse_pos.y < position.y - $"Energy Bar".size.y / 2:
			mouse_pos.y += $"Energy Bar".size.y / 2
		else:
			mouse_pos.y = position.y - 1
	
	
	return mouse_pos

func do_this_later():
	
	var distance = length_between(position, ggmpaftb())
	position += (Vector2(distance * SPEED, 0).rotated(position.angle_to_point(ggmpaftb())) - Vector2(TARGET_DISTANCE * SPEED, 0).rotated(position.angle_to_point(ggmpaftb())))
