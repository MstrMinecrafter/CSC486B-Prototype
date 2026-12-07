extends Node

@export var snow_overlay_scene: PackedScene
var snowshift: float = 0.0
@export var speed: float
@export var direction: Vector2

@export var player: Player
var time_since_start = 0.0
var white_time = 8.0

var tint_time = 1.0
@onready var tint = get_node("../CanvasLayer/Tint")
@onready var video = get_node("../CanvasLayer/VideoStreamPlayer")
var tint_fade_in = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for x in range(0,100): #yes i know this is super hard coded and lame but im running late on time
		for y in range(0,100):
			var temp = snow_overlay_scene.instantiate()
			add_child(temp)

func begin_fade():
	tint.color.a += 0.01

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_since_start += delta
	player.sprite.material.set_shader_parameter("add_colour", Color.from_rgba8(219,246,250,255) * min(1,time_since_start/white_time))
	
	snowshift += delta * speed
	for i in range(0,10000):
		var x = floor(i/100.0)
		var y = i % 100
		var temp = get_child(i)
		temp.position = Vector2(x * 40, y * 40 - 1000) + direction * (fmod(snowshift,40))
	
	if tint.color.a > 0:
		if tint_fade_in:
			var step = delta * tint_time
			if tint.color.a + step >= 1:
				tint_fade_in = false
				video.visible = true
			else:
				tint.color.a += step
		else:
			tint.color.a -= delta * tint_time
