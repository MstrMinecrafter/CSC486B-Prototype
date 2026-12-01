extends Path2D

@export var speed: float
@onready var pathfollow2d: PathFollow2D = $PathFollow2d
@onready var sprite: AnimatedSprite2D = $PathFollow2d/Sprite2D
@onready var prev_pos: Vector2 = pathfollow2d.position
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.play("walk")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var new_prog_ratio = pathfollow2d.progress_ratio + speed * delta / curve.get_baked_length()
	if new_prog_ratio >= 1:
		get_parent().remove_child(self)
		queue_free()
	else:
		pathfollow2d.progress_ratio = new_prog_ratio
	
	var direction = pathfollow2d.position - prev_pos
	if direction.x > 0:
			sprite.flip_h = true
	elif direction.x < 0:
			sprite.flip_h = false
	prev_pos = pathfollow2d.position
