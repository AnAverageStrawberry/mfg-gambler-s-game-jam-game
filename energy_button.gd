extends TextureButton
class_name EnergyButton

signal pressed_with_right_conditions

const SIZE_INCREASE_WHEN_PRESSED = 3

var pressed_last_frame : bool = false
var custom_scale = Vector2(0.4, 0.43)

# Create a label saying this button's designated text and a timer which will delete this button when it finishes
func _ready() -> void:
	texture_normal = load("res://strawberry-with-border-2.png")
	
	position = Vector2(-60, 335)          #used to be -80, 245
	
	action_mode = ACTION_MODE_BUTTON_PRESS
	
	pressed.connect(create_soundplayer)
	
	hide()




func _process(_delta: float) -> void:
	if (not GlobalVariables.paused) or GlobalVariables.tutorial_phase == 2:
		if GlobalVariables.energy < GlobalVariables.max_energy:
			texture_normal = load("res://strawberry-with-border-2.png")
			if is_hovered():
				if scale <= Vector2(custom_scale.y, custom_scale.y):
					scale = Vector2(custom_scale.y, custom_scale.y)
				else:
						scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.1)
			elif scale <= Vector2(custom_scale.y, custom_scale.y):
				scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.1)
			else:
				scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4)
		else:
			scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4)
			texture_normal = load("res://strawberry-border-full.png")
		
		
		if GlobalVariables.energy > GlobalVariables.max_energy:
			GlobalVariables.energy = GlobalVariables.max_energy
	elif GlobalVariables.tutorial_phase == 1:
		show()
		
	
	
	pivot_offset = size / 2
	pressed_last_frame = button_pressed


func create_soundplayer():
	
	if GlobalVariables.energy < GlobalVariables.max_energy and (not GlobalVariables.paused or GlobalVariables.tutorial_phase >= 1):
		scale = Vector2(custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED, custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED)
		var eating_effect = AudioStreamPlayer.new()
		eating_effect.autoplay = true
		eating_effect.stream = load("res://eating-sound-effect.mp3")
		eating_effect.finished.connect(delete_soundplayer)
		add_child(eating_effect)
		pressed_with_right_conditions.emit()
		if GlobalVariables.tutorial_phase == 1:
			GlobalVariables.tutorial_phase = 2
			GlobalVariables.paused = false


func delete_soundplayer():
	if has_node("AudioStreamPlayer"):
		$AudioStreamPlayer.queue_free()
