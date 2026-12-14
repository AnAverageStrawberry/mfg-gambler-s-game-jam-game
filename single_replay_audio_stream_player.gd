extends AudioStreamPlayer
class_name RepeatCoinAudio


var time_until_play = 0.183

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stream = load("res://coin-sound-effect.mp3")
	finished.connect(on_finished)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_until_play -= delta
	if time_until_play <= 0.0:
		time_until_play = 10000.0
		play()

func on_finished():
	queue_free()
