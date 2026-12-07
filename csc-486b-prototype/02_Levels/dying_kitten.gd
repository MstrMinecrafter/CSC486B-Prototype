extends AnimatedSprite2D
@export var player: Player
var started = false
var frozen = false
@export var die_speed: float
var blink_count = 0

signal kitten_dead

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func restart_dying_anim():
	play("dying")
	await animation_finished
	if speed_scale < 0.15:
		started = false
		speed_scale = 0.3
	blink_count += 1
	if blink_count < 3:
		restart_dying_anim()
	else:
		stop()
		get_node("..").get_node("..").get_node("SnowEffects").begin_fade() #i know i know this is stupid
		queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (player.position - position).length() < 700 and not started:
		started = true
		restart_dying_anim()
	if (player.position - position).length() < 100 and not frozen:
		frozen = true
		player.sprite.play("idle")
		player.freeze = true
	if started and speed_scale > 0.15:
		speed_scale -= delta * die_speed
		
	
