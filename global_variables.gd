extends Node


var tutorial_phase : int = 0
var paused : bool = false
var game_phase : int = 0
var time_until_transition : float = 0
var first_phase_time : float = 15
var second_phase_time : float = 15
var energy : int = 1
var energy_gain_on_press : int = 1
var max_energy : int = 1
var money : int = 0
var money_gain_on_press : int = 1
var gatling_gun : bool = false
var gatling_gun_effect_multiplier : float = 0.25
var camera_zoom : float = 1.6
var coin_spawn_frequency : float = 3.0
var coin_spawn_frequency_multiplier : float = 1.0
var coin_frequency_mult_during_frenetic : float = 0.3
var coin_life_duration : float = 2.0
var coin_bonus_chance : float = 0.0
var coin_bonus : int = 0
var button_bought_last_frame : int = -1
var time_stop_chance : float = 0
var time_stop_duration : float = 0
var paused_for : float = 0
var times_can_error_click : int = 0
var error_click_boost : int = 1
var time_stop_coins : int = 0
