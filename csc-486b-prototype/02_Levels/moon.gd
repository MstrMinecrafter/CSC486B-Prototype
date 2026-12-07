extends Node
@onready var player = get_node("../../Foreground/Player")
@onready var eyes = $AnimatedSprite2D
@onready var eyeballs = $Eyeballs
var eyeball_start: Vector2
var eyeball_speed = 0.8
var eyeball_range = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	eyeball_start = eyeballs.position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.blending_in:
		eyes.play("close")
		eyeballs.position = eyeball_start
		eyeballs.visible = false
	else:
		eyeballs.visible = true
		eyes.play("open")
		eyeballs.position = lerp(eyeballs.position,eyeball_start + ((player.position - eyeballs.position).normalized()*eyeball_range*delta),eyeball_speed)
