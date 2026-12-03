extends Node

@export var snow_overlay_scene: PackedScene
var snowshift: float = 0.0
@export var speed: float
@export var direction: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for x in range(0,100): #yes i know this is super hard coded and lame but im running late on time
		for y in range(0,100):
			var temp = snow_overlay_scene.instantiate()
			add_child(temp)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	snowshift += delta * speed
	for i in range(0,10000):
		var x = floor(i/100.0)
		var y = i % 100
		var temp = get_child(i)
		temp.position = Vector2(x * 40, y * 40 - 1000) + direction * (fmod(snowshift,40))
