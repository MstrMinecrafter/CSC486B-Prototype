extends Node

@export var snow_overlay_scene: PackedScene
var snowshift: float = 0.0
@export var speed: float
@export var direction: Vector2

@export var player: Player
var time_since_start = 0.0
var white_time = 8.0

var tint_time = 0.25
@onready var tint = get_node("../CanvasLayer/Tint")
@onready var video = get_node("../CanvasLayer/VideoStreamPlayer")
var tint_fade_in = true

var hospital_cutscene_time = 0.0
var hospital_cutscene_start_time = 10.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hospital_cutscene_time = hospital_cutscene_start_time
	for x in range(0,20): #yes i know this is super hard coded and lame but im running late on time
		for y in range(0,20):
			var temp = snow_overlay_scene.instantiate()
			add_child(temp)

func begin_fade():
	tint.color.a += 0.01

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_since_start += delta
	player.sprite.material.set_shader_parameter("add_colour", Color.from_rgba8(219,246,250,255) * min(1,time_since_start/white_time))
	
	snowshift += delta * speed
	for i in range(0,400):
		var x = floor(i/20.0)
		var y = i % 20
		var temp = get_child(i)
		temp.position = Vector2(x * 120, y * 120 - 400) + direction * (fmod(snowshift,120))
	
	if tint.color.a > 0:
		if tint_fade_in:
			var step = delta * tint_time
			if tint.color.a + step >= 1:
				tint_fade_in = false
				video.visible = true
				hospital_cutscene_time -= delta
			else:
				tint.color.a += step
		else:
			tint.color.a -= delta * tint_time
	if hospital_cutscene_time != hospital_cutscene_start_time:
		hospital_cutscene_time -= delta
	if hospital_cutscene_time <= 0:
		get_node("../..").inc_level()
		get_node("..").queue_free()
