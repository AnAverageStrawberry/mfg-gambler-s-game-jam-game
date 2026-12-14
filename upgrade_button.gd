extends Button
class_name UpgradeButton




const SIZE_INCREASE_WHEN_PRESSED = 3 # If you change this, change the other version of it in Main too


var thisButtonTooltip
var thisButtonID
var contributingOtherUpgrades = [0]
var label_text = ""
var upgradeCost : Array = [] # it's an array bc each time you buy it the cost can increase
var upgradeEffects : Dictionary = {
"money_gain_on_press" : 0,
"energy_gain_on_press" : 0,
"max_energy" : 0,
"camera_zoom" : 0,
"coin_spawn_frequency" : 0,
"coin_spawn_frequency_multiplier" : 0,
"coin_life_duration" : 0,
"coin_bonus_chance" : 0,
"coin_bonus" : 0,
"first_phase_time" : 0,
"second_phase_time" : 0,
"time_stop_chance" : 0,
"time_stop_duration" : 0,
"times_can_error_click" : 0,
"error_click_boost" : 0,
"time_stop_coins" : 0,
}
 

var does_this_exist : bool = false
var contributions_left = 0
var times_bought : int = 0
var custom_scale = Vector2(3, 3.3)
var button_pressed_last_frame : bool = false



# Create a label saying this button's designated text and a timer which will delete this button when it finishes
func _ready() -> void:
	hide()
	if contributions_left == 0:
		does_this_exist = true
	
	position -= size / 2
	
	
	
	var tooltip_stylebox = StyleBoxFlat.new()
	tooltip_stylebox.bg_color = Color(0, 0, 0)
	
	theme.set_stylebox("tooltip_theme", "TooltipPanel", tooltip_stylebox)
	
	
	
	
	
	if label_text != "":
		var a_label = Label.new()
		a_label.text = label_text
		a_label.z_index = 3
		a_label.name = "this button's label"
		a_label.autowrap_mode = 2
		a_label.offset_transform_enabled = true
		add_child(a_label)
	
	if upgradeCost.size() == 0:
		button_was_exhausted()
	
	
	
	
	
	button_up.connect(just_pressed)






func _make_custom_tooltip(for_text: String) -> Object:
	var tooltip_label = Label.new()
	tooltip_label.text = for_text
	tooltip_label.autowrap_mode = 2
	tooltip_label.size.x = 100
	tooltip_label.custom_maximum_size = Vector2i(-1, -1)
	tooltip_label.custom_minimum_size = Vector2i(200, -1)
	return tooltip_label



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GlobalVariables.game_phase == 0:
		show()
		if is_hovered():
			
			if custom_scale.y >= scale.y:
				scale = Vector2(custom_scale.y, custom_scale.y) #the only way this would not be triggered while is_hovered is if the player just clicked it
			else:
				scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4) #this will only be triggered if the player just clicked this button
					
				
			
		else:   # this is if it isn't hovered
			scale = lerp(scale, Vector2(custom_scale.x, custom_scale.x), 0.4)
		
		dynamically_set_tooltip_text()
		
		pivot_offset = size / 2
		if has_node("this button's label"):
			$"this button's label".size.x = size.x
		
		button_pressed_last_frame = button_pressed
	else: # this is if game phase is not equal to 0
		hide()
	
	if contributingOtherUpgrades.has(GlobalVariables.button_bought_last_frame):
		contributions_left -= 1
	if contributions_left <= 0:
		does_this_exist = true
		show()
	
	if not does_this_exist:
		hide()

func delete_soundplayer():
	if has_node("AudioStreamPlayer"):
		$AudioStreamPlayer.queue_free()

func play_error_sound_and_shake():
	var error_sound = AudioStreamPlayer.new()
	error_sound.stream = load("res://soundshelf-error-sound.mp3")
	error_sound.autoplay = true
	error_sound.finished.connect(delete_soundplayer)
	add_child(error_sound)
	scale = Vector2(custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED/2, custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED/2)

func dynamically_set_tooltip_text():
	
	
	if times_bought >= upgradeCost.size():
		tooltip_text = thisButtonTooltip[0] + " 
		MAX - " + str(times_bought) + " / " + str(times_bought) + "
		" + thisButtonTooltip[1]
	else:
		tooltip_text = thisButtonTooltip[0] + "
		Cost: " + str(upgradeCost[times_bought]) + "
		Times bought: " + str(times_bought) + " / " + str(upgradeCost.size()) + "
		" + thisButtonTooltip[1]
	



func just_pressed():
	if get_global_rect().has_point(get_global_mouse_position()):
		if times_bought < upgradeCost.size():
			if GlobalVariables.money < upgradeCost[times_bought]:
				play_error_sound_and_shake()
			else:
				scale = Vector2(custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED, custom_scale.y + (custom_scale.y - custom_scale.x) * SIZE_INCREASE_WHEN_PRESSED)
				GlobalVariables.money -= upgradeCost[times_bought]
				times_bought += 1
				give_effects_based_on_what_this_button_does()
				play_ding_sound()
				GlobalVariables.button_bought_last_frame = thisButtonID
				if times_bought >= upgradeCost.size():
					button_was_exhausted()
		else:
			play_error_sound_and_shake()


func give_effects_based_on_what_this_button_does():
	for effect in upgradeEffects: # goes through each key in upgradeEffects
		GlobalVariables.set(effect, GlobalVariables.get(effect) + upgradeEffects[effect]) # add the value associated with the current key to the variable that key represents


func button_was_exhausted():
	var no_more_upgrades_color = self.get_theme_stylebox("normal").duplicate()
	no_more_upgrades_color.bg_color = Color(0, 0, 0.2)
	add_theme_stylebox_override("normal", no_more_upgrades_color)

	var no_more_upgrades_hover_color = self.get_theme_stylebox("hover").duplicate()
	no_more_upgrades_hover_color.bg_color = Color(0.0, 0.0, 0.36)
	add_theme_stylebox_override("hover", no_more_upgrades_hover_color)
	
	var no_more_upgrades_click_color = self.get_theme_stylebox("pressed").duplicate()
	no_more_upgrades_click_color.bg_color = Color(0.0, 0.0, 0.58, 1.0)
	add_theme_stylebox_override("pressed", no_more_upgrades_click_color)


func play_ding_sound():
	var ding_sound = AudioStreamPlayer.new()
	ding_sound.stream = load("res://oxidvideos-ding-small-bell-sfx-411945.mp3")
	ding_sound.autoplay = true
	ding_sound.name = "DingSound"
	ding_sound.finished.connect(delete_ding_sound)
	add_child(ding_sound)

func delete_ding_sound():
	if has_node("DingSound"):
		$DingSound.queue_free()
