extends Node

const PRELOADED_UPGRADE_BUTTON : PackedScene = preload("res://upgrade-button.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	make_an_upgrade_button(0, Vector2(100, 300 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["0", "Both the normal and Frenetic halves of the round last 5 seconds longer. During Frenetic mode, coins have a 20% chance to give 5 times the money."], [6], 0, [], ["coin_bonus", 5], ["coin_bonus_chance", 0.2], ["first_phase_time", 5], ["second_phase_time", 5])
	
	make_an_upgrade_button(1, Vector2(-25, 550 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["1", "During Frenetic mode, coins will have a 10% chance to stop time for 1 second. While time is stopped, you will still be able to collect coins."], [10], 1, [0], ["time_stop_chance", 0.1], ["time_stop_duration", 1])
	
	make_an_upgrade_button(2, Vector2(225, 550 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["2", "During the normal mode, if you click a button when you have no energy, it doubles the amount of money that button will give you if you manage to click it again but with the required energy (doubling only happens once per coin)."], [10], 1, [0], ["times_can_error_click", 1], ["error_click_boost", 1])
	
	make_an_upgrade_button(3, Vector2(-400, 800 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["3", "when a time stop starts, 1 new coin is created. Each upgrade level of this grants one more coin per time stop starting"], [20, 40, 80], 1, [4], ["time_stop_coins", 1])
	
	make_an_upgrade_button(4, Vector2(-150, 800 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["4", "Increase the chance to stop time when a coin is clicked in Frenetic mode by 5%"], [10, 20, 40, 80, 160, 320], 1, [1], ["time_stop_chance", 0.05],)
	
	make_an_upgrade_button(5, Vector2(350, 800 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["5", "Coins stay for 0.25 seconds more"], [20, 40, 60], 1, [2], ["coin_life_duration", 0.25])
	
	make_an_upgrade_button(6, Vector2(100, 800 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["6", "Plus another 5% chance for coins to give 5 times the money during frenetic mode"], [20, 40, 80, 100], 3, [1, 2], ["coin_bonus_chance", 0.05])
	
	make_an_upgrade_button(7, Vector2(100, 1050 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["7", "You get one more MONEY per coin click"], [400, 1600], 3, [2, 4, 6], ["money_gain_on_press", 1])
	
	make_an_upgrade_button(8, Vector2(600, 800 + get_viewport().size.y) / GlobalVariables.camera_zoom, ["8", "Coins can double their value when you click them with no energy one more time max (this is exponential)"], [150, 500], 1, [5], ["times_can_error_click", 1])

func make_an_upgrade_button(id, location : Vector2, description : Array[String], cost, contributions : int = 0, contributors = [], effect1 = [], effect2 = [], effect3 = [], effect4 = [], effect5 = []):
	var button = PRELOADED_UPGRADE_BUTTON.instantiate()
	button.name = str(id)
	button.thisButtonID = id
	button.position = location
	button.position.x += get_viewport().size.x / (GlobalVariables.camera_zoom * 2)
	button.thisButtonTooltip = description
	button.upgradeCost = cost
	button.contributions_left = contributions
	button.contributingOtherUpgrades = contributors
	if effect1:
		button.upgradeEffects[effect1[0]] += effect1[1]
	if effect2:
		button.upgradeEffects[effect2[0]] += effect2[1]
	if effect3:
		button.upgradeEffects[effect3[0]] += effect3[1]
	if effect4:
		button.upgradeEffects[effect4[0]] += effect4[1]
	if effect5:
		button.upgradeEffects[effect5[0]] += effect5[1]
	add_child(button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
