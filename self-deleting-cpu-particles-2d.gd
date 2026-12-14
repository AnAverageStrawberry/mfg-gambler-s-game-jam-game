extends CPUParticles2D
class_name SelfDeletingCPUParticles2D

func _ready():
	finished.connect(delete)

func delete():
	queue_free()
