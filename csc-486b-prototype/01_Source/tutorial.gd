extends Node2D
class_name Tutorial

var speed = 0.7
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func fade():
	modulate.a -= 0.01

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if modulate.a < 1:
		var step = delta * speed
		if modulate.a - step > 0:
			modulate.a -= step
		else:
			modulate.a = 0
