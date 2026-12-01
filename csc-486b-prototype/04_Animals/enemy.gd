extends Node2D
class_name Enemy

@export var speed: float
@export var flying: bool
@onready var patrol: Path2D = $Patrol
@onready var patrol_follow: PathFollow2D = $Patrol/PatrolFollow
@onready var detection_area: Area2D = $DetectionArea
@onready var body: Area2D = $Body
@onready var sprite: AnimatedSprite2D = $Body/Sprite2D

@export var enemyType: String

var target: Player = null
var on_path: bool = true
var PLAYERISGREEN = false
@onready var prev_pos: Vector2 = patrol_follow.position
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.play("walk")

func detect_player():
	var player = get_tree().get_first_node_in_group("player") as Player
	if player and player.check == "green":
		PLAYERISGREEN = true
		
	var overlapping_areas = detection_area.get_overlapping_areas()
	for overlapping_area in overlapping_areas:
		var overlap_parent = overlapping_area.get_parent()
		if overlap_parent is Player and not overlap_parent.blending_in:
			target = overlap_parent
			on_path = false
			return
	target = null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PLAYERISGREEN and enemyType == "fly":
		body.position.x += -1
		body.position.y += -1
		
	else:
		detect_player()
		if target == null and on_path:
			patrol_follow.progress_ratio = patrol_follow.progress_ratio + speed * delta / patrol.curve.get_baked_length()
			body.position = patrol_follow.position
		elif target != null:
			var step = (target.global_position - body.global_position).normalized() * speed * delta
				
			if flying:
				body.position += step
			else:
				body.position.x += step.x
		else:
			var diff = patrol_follow.global_position - body.global_position
			body.position += diff.normalized() * speed * delta
			if diff.length() < 0.1:
				on_path = true
	
	var direction = patrol_follow.position - prev_pos
	if direction.x > 0:
			sprite.flip_h = true
	elif direction.x < 0:
			sprite.flip_h = false
	
	prev_pos = patrol_follow.position
