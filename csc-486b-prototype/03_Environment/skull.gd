extends Node2D
@onready var detection_area: Area2D = $Area2D
@onready var path: Path2D = $Path2D
@onready var pathfollow: PathFollow2D = $Path2D/PathFollow2D
var pushed = false
@export var speed: float
@export var target: RitualWolf

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func detect_player_overlap():
	var overlapping_areas = detection_area.get_overlapping_areas()
	for overlapping_area in overlapping_areas:
		var overlap_parent = overlapping_area.get_parent()
		if overlap_parent is Player:
			pushed = true
			return
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	detect_player_overlap()
	if pushed:
		var step = delta * speed
		if pathfollow.progress + step >= path.curve.get_baked_length():
			queue_free()
			get_parent().remove_child(self)
			target.die()
		else:
			pathfollow.progress += step
