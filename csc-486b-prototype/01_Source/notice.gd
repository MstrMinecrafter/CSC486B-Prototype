extends Node2D
class_name Notice

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $Sprite2D.scale.x < 20:
		$Sprite2D.scale *= (1 + (8 * delta))
