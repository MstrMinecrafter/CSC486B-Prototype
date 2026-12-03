extends "res://04_Animals/enemy.gd"
class_name RitualWolf

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.play("ritual")
	
func _process(delta) -> void:
	sprite.flip_h = true

func die():
	body.get_node("CollisionShape2D").position.y = 99999 #super duper clean fix to remove death collisions
	sprite.play("dead")
	body.position.y += 50
