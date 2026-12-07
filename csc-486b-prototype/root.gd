extends Node2D
class_name Root
@onready var cam = $Camera2D
@onready var tint = $Camera2D/Tint
@export var bg_parallax: float
@export var levels: Array[PackedScene]
var level_index = 0
var cur_level: Level = null
var player: Player
@export var tint_speed: float
signal tint_complete


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_level()

func update_tint(delta: float):
	if tint.color.a > 0 and tint.color.a < 1:
		tint.color.a += tint_speed * delta
	if tint.color.a >= 1:
		tint_complete.emit()
		tint.color.a = 0

func _physics_process(delta: float) -> void:
	cur_level.update(delta)
	if level_index == 1: #ik this is stupid but once again its last minute
		cam.position = Vector2(0,0)
		cam.zoom =  Vector2(1,1)
	elif level_index == 0:
		cam.position = player.position
		cam.zoom = Vector2(2.5,2.5)
	else:
		cam.position = player.position
		cam.zoom = Vector2(1.5,1.5)
	update_tint(delta)

func add_level():
	cur_level = levels[level_index].instantiate()
	cur_level.init(self)
	add_child(cur_level)
	player = cur_level.player

func inc_level():
	change_level(level_index + 1)

func change_level(level_index: int):
	if tint.color.a == 0:
		tint.color.a = 0.01
	await tint_complete
	self.level_index = level_index
	remove_child(cur_level)
	cur_level.queue_free()
	add_level()
