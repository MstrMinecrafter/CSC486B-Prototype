extends Node2D

@onready var animated_sprite:AnimatedSprite2D = $AnimatedSprite2D
@onready var static_body: StaticBody2D = $StaticBody2D
@export var top_height: float
@export var bottom_height: float
@export var animation_speed: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite.play("default",animation_speed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	static_body.position.y = lerp(bottom_height,top_height,(animated_sprite.frame + animated_sprite.frame_progress) / 3.0)
	if name == "Croc3":
		print((animated_sprite.frame + animated_sprite.frame_progress) / 3.0)
