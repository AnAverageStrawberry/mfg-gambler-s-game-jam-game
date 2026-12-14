extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("mouse_click"):
		create_mouse_particles()

func create_mouse_particles():
	var particles = SelfDeletingCPUParticles2D.new()
	particles.texture = load("res://white-circle.svg")
	particles.position = get_global_mouse_position()
	particles.lifetime = 0.5
	particles.explosiveness = 1
	particles.gravity = Vector2.ZERO
	particles.emission_shape = CPUParticles2D.EMISSION_SHAPE_RING
	particles.emission_ring_inner_radius = 10
	particles.emission_ring_radius = 30
	particles.amount = 10
	particles.one_shot = true
	particles.scale_amount_min = 0.2
	particles.scale_amount_max = 0.2
	particles.scale_amount_curve = load("res://scale-curve.tres")
	particles.z_index = 10
	add_child(particles)
	
	
