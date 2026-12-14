extends TextureButton
class_name CustomButton

const SIZE_INCREASE_WHEN_PRESSED = 3 # If you change this, change the other version of it in Main too


var label_text = "No value was inputted"
var custom_scale = Vector2(0.5, 0.53)
var times_error_clicked = 0
var button_lifetime = 3
var frames_until_deletion : int = -1
var button_pressed_last_frame : bool = false


# Create a label saying this button's designated text and a timer which will delete this button when it finishes
func _ready() -> void:
	
	if name != "StartButton":
		action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS
	
	if label_text != "":
		var a_label = Label.new()
		a_label.text = label_text
		a_label.name = "this button's label"
		a_label.autowrap_mode = 2
		add_child(a_label)
	
	if button_lifetime != INF:
		var button_timer = Timer.new()
		button_timer.name = "ButtonTimer"
		button_timer.autostart = true
		button_timer.one_shot = true
		button_timer.wait_time = button_lifetime
		button_timer.timeout.connect(end_of_lifetime)
		add_child(button_timer)

func start_collection():
	self.queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if (not GlobalVariables.paused) or GlobalVariables.tutorial_phase == 2:
		if has_node("ButtonTimer"):
			$ButtonTimer.paused = false
		
		if frames_until_deletion > 0:
			frames_until_deletion -= 1
			scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.5)
			if frames_until_deletion <= 0:
				if GlobalVariables.tutorial_phase == 1:
					GlobalVariables.paused = true
				self.queue_free()
		
		
		if is_hovered():
			if custom_scale.y >= scale.y and GlobalVariables.energy > 0:
				scale = Vector2(custom_scale.y, custom_scale.y)
			else:
				scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4)
			if button_pressed and GlobalVariables.tutorial_phase != 0:
				if GlobalVariables.energy > 0 or name == "StartButton":
					frames_until_deletion = 2
					scale = Vector2(custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED, custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED)
					if name == "MoneyButton":
						if times_error_clicked > 0:
							if GlobalVariables.times_can_error_click > 0:
								@warning_ignore("narrowing_conversion")
								GlobalVariables.money += GlobalVariables.money_gain_on_press * pow(GlobalVariables.error_click_boost, min(times_error_clicked, GlobalVariables.times_can_error_click))
						else:
							GlobalVariables.money += GlobalVariables.money_gain_on_press
				elif button_pressed_last_frame == false:
					var error_sound = AudioStreamPlayer.new()
					error_sound.stream = load("res://soundshelf-error-sound.mp3")
					error_sound.autoplay = true
					error_sound.finished.connect(delete_soundplayer)
					add_child(error_sound)
					scale = Vector2(custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED/2, custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED/2)
					times_error_clicked += 1
		else:
			scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4)
		
		if button_lifetime == INF:
			if GlobalVariables.game_phase != 0:
				self.queue_free()
		elif name == "MoneyButton" and GlobalVariables.game_phase == 0:
			self.queue_free()
		
		if has_node("this button's label"):
			$"this button's label".size.x = size.x
		
			if has_node("ButtonTimer"):
				if GlobalVariables.paused:
					$ButtonTimer.paused = true
				else:
					$ButtonTimer.paused = false
		
	
	else:
		if GlobalVariables.tutorial_phase == 0:
			if button_pressed and not button_pressed_last_frame:
				GlobalVariables.tutorial_phase = 1
				GlobalVariables.paused = false
		
		if has_node("ButtonTimer"):
			$ButtonTimer.paused = true
	
	
	pivot_offset = size / 2
	button_pressed_last_frame = button_pressed


func delete_soundplayer():
	if has_node("AudioStreamPlayer"):
		$AudioStreamPlayer.queue_free()


func end_of_lifetime():
	self.queue_free()
