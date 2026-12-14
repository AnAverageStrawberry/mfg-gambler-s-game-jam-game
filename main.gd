extends Node


const BUTTON_SIZE_INCREASE_WHEN_PRESSED : int = 3
const BUTTON_SIZE_IN_PIXELS = Vector2(149, 202) # the godot icon is 128 by 128 pixels, the CoinV5 is 149 * 202

var queued_energy_loss : int = 0  # only take away the energy a frame after the coin is pressed to not trigger the error sound
var energy_loss_in : int = 0      # due to the coin thinking that the player has insufficient energy to collect it

func get_viewport_size(): # So I don't have to type this out myself
	if get_viewport() != null:
		return get_viewport().get_visible_rect().size / GlobalVariables.camera_zoom
	else:
		return Vector2(1920, 1080)  # used to be 1158 by 648



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# this is the startbutton
	create_custom_button("StartButton", "Start", "res://icon.svg", Callable(start_collection), Vector2((get_viewport_size().x - BUTTON_SIZE_IN_PIXELS.x) / 2, (get_viewport_size().y - BUTTON_SIZE_IN_PIXELS.y) / 2), Vector2(1.0, 1.06))
	#print(str(Vector2((get_viewport_size().x - BUTTON_SIZE_IN_PIXELS.x) / 2, (get_viewport_size().y - BUTTON_SIZE_IN_PIXELS.y) / 2)))
	
	#this is the energybutton - btw it defines its own texture in the class script
	var energy_button = EnergyButton.new()
	energy_button.name = "EnergyButton"
	energy_button.visible = false
	energy_button.position = Vector2(0, get_viewport_size().y - BUTTON_SIZE_IN_PIXELS.y)
	energy_button.pressed_with_right_conditions.connect(energy_button_pressed)
	add_child(energy_button)



func create_custom_button(custom_name: String, button_label: String, button_texture: String, button_pressed_function: Callable, button_position: Vector2, button_scale: Vector2):
	var button = CustomButton.new()
	if custom_name == "StartButton":
		button.button_lifetime = INF
	else:
		button.button_lifetime = GlobalVariables.coin_life_duration
	button.name = custom_name
	button.label_text = button_label
	button.texture_normal = load(button_texture)
	button.pressed.connect(button_pressed_function)
	button.position = button_position
	button.position.x = clamp(button.position.x, 10, get_viewport_size().x - BUTTON_SIZE_IN_PIXELS.x * (button_scale.y + (button_scale.y - button_scale.x) * BUTTON_SIZE_INCREASE_WHEN_PRESSED / 1.5) * 1.5)
	button.position.y = clamp(button.position.y, 0, get_viewport_size().y - BUTTON_SIZE_IN_PIXELS.y * (button_scale.y + (button_scale.y - button_scale.x) * BUTTON_SIZE_INCREASE_WHEN_PRESSED / 1.5) * 1.5)
	button.custom_scale = button_scale
	add_child(button)

func start_collection():
	GlobalVariables.game_phase = 1
	GlobalVariables.time_until_transition = GlobalVariables.first_phase_time
	GlobalVariables.energy = GlobalVariables.max_energy
	make_button_timer() # starts the button timer, so it will start counting down
#	button_timer_timeout() # simulate the button timer timing out to generate the first button
	$StartButton.queue_free()


func make_button_timer():
	var button_timer = Timer.new()
	button_timer.name = "ButtonTimer"
	button_timer.wait_time = GlobalVariables.coin_spawn_frequency * GlobalVariables.coin_spawn_frequency_multiplier
	button_timer.autostart = true
	button_timer.timeout.connect(button_timer_timeout)
	add_child(button_timer)

func button_timer_timeout(): # when the button timer times out, make a new button (the button timer will also reset itself)
	create_custom_button("MoneyButton", "", "res://Coin V5.png", Callable(money_button_pressed), Vector2(randf() * get_viewport_size().x, randf() * get_viewport_size().y), Vector2(0.5, 0.53))



func money_button_pressed():
	if (not GlobalVariables.paused) or GlobalVariables.tutorial_phase == 0:
		if GlobalVariables.energy > 0:
			queued_energy_loss += 1
			energy_loss_in = 2
			if randf() < GlobalVariables.coin_bonus_chance and GlobalVariables.game_phase == 2:
				GlobalVariables.money += GlobalVariables.money_gain_on_press * (GlobalVariables.coin_bonus - 1)
				var repeat_coin_sound = RepeatCoinAudio.new()
				add_child(repeat_coin_sound)
			var coin_sound_effect = AudioStreamPlayer.new()
			coin_sound_effect.stream = load("res://coin-sound-effect.mp3")
			coin_sound_effect.name = "CoinSound"
			coin_sound_effect.autoplay = true
			coin_sound_effect.finished.connect(delete_soundplayer)
			add_child(coin_sound_effect)
			if randf() < GlobalVariables.time_stop_chance and GlobalVariables.game_phase == 2 and GlobalVariables.paused_for <= 0:
				GlobalVariables.paused = true
				GlobalVariables.paused_for = GlobalVariables.time_stop_duration
				if GlobalVariables.time_stop_coins > 0:
					for coin in range(GlobalVariables.time_stop_coins):
						create_custom_button("MoneyButton", "", "res://Coin V5.png", Callable(money_button_pressed), Vector2(randf() * get_viewport_size().x, randf() * get_viewport_size().y), Vector2(0.5, 0.53))



func delete_soundplayer():
	if has_node("CoinSound"):
		$CoinSound.queue_free()

func energy_button_pressed():
	GlobalVariables.energy += GlobalVariables.energy_gain_on_press



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not GlobalVariables.paused:
		if has_node("ButtonTimer"):
			$ButtonTimer.paused = false
			$ButtonTimer.wait_time = GlobalVariables.coin_spawn_frequency * GlobalVariables.coin_spawn_frequency_multiplier
			if GlobalVariables.game_phase == 2:
				$ButtonTimer.wait_time *= GlobalVariables.coin_frequency_mult_during_frenetic
			if GlobalVariables.game_phase == 0:
				$ButtonTimer.queue_free()
		if GlobalVariables.game_phase >= 1:
			$EnergyButton.show()
		else:
			$EnergyButton.hide()
		
		if GlobalVariables.game_phase >= 1:
			GlobalVariables.time_until_transition -= delta
			if GlobalVariables.time_until_transition <= 0:
				if GlobalVariables.game_phase == 2:
					GlobalVariables.time_until_transition = 0
					GlobalVariables.game_phase = 0
					create_custom_button("StartButton", "Start", "res://icon.svg", Callable(start_collection), Vector2((get_viewport_size().x - BUTTON_SIZE_IN_PIXELS.x) / 2, (get_viewport_size().y - BUTTON_SIZE_IN_PIXELS.y) / 2), Vector2(1.0, 1.06))
				else:
					GlobalVariables.time_until_transition = 10 # GlobalVariables.second_phase_time
					GlobalVariables.game_phase = 2
					$ButtonTimer.wait_time *= GlobalVariables.coin_frequency_mult_during_frenetic
			elif GlobalVariables.tutorial_phase == 0 and GlobalVariables.time_until_transition < GlobalVariables.first_phase_time - 3.5:
				GlobalVariables.paused = true
		
		
		
		if Input.is_action_just_pressed("mouse_right_click") and GlobalVariables.tutorial_phase == 0:
			GlobalVariables.money += 100
		
	else:
		if has_node("ButtonTimer"):
			$ButtonTimer.paused = true
		if GlobalVariables.tutorial_phase == 2:
			GlobalVariables.paused_for -= delta
			if GlobalVariables.paused_for <= 0:
				GlobalVariables.paused_for = 0
				GlobalVariables.paused = false
	
	
	if energy_loss_in:
		energy_loss_in -= 1
		if energy_loss_in <= 0:
			GlobalVariables.energy -= queued_energy_loss
			queued_energy_loss = 0
			energy_loss_in = 0




# NOTES ON WHAT I'M CURRENTLY DOING:
# 
# need the money button to be the one that gives the money rather than on main so that I can
# make it so you get more money per time you clicked it with no energy
# 
