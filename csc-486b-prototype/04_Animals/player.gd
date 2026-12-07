extends CharacterBody2D
class_name Player

@export var SPEED: float
@export var JUMP_VELOCITY: float
@export var CLIMB_SPEED: float = 100.0

@onready var wall_blend_area = $WallBlendArea
@onready var sprite = $Sprite2D
@onready var jump_player = $JumpPlayer
@onready var die_player = $DiePlayer
@onready var blend_player = $BlendPlayer

var colour = Color.BLACK
var blending_in = false
var on_ladder = false
var climbing = false
@export var check = "black"

var freeze = false

var tutorial: Tutorial

@export var walk_tut: PackedScene
@export var jump_tut: PackedScene
@export var climb_tut: PackedScene

func _ready() -> void:
	add_to_group("player")
	apply_colour()
	if walk_tut:
		add_tutorial(walk_tut)
	elif climb_tut:
		add_tutorial(climb_tut)

func add_tutorial(tutorial_scene: PackedScene):
	tutorial = tutorial_scene.instantiate()
	add_child(tutorial)

func apply_colour() -> void:
	sprite.material.set_shader_parameter("add_colour", colour)

func update(delta: float):
	if freeze:
		return
	detect_overlaps()
	move(delta)
	if tutorial != null and tutorial is WalkTutorial and tutorial.modulate.a == 0 and jump_tut != null:
		add_tutorial(jump_tut)

func die():
	freeze = true
	sprite.play("die")
	die_player.play()
	await sprite.animation_finished
	var root = get_tree().root.get_node("Root") as Root
	root.change_level(root.level_index)
	

func detect_overlaps():
	blending_in = false
	on_ladder = false
	var overlapping_areas = wall_blend_area.get_overlapping_areas()
	for overlapping_area in overlapping_areas:
		var overlap_parent = overlapping_area.get_parent()
		if overlap_parent is Ladder and not is_on_floor():
			on_ladder = true
		if overlap_parent is Wall and overlap_parent.colcheck == check:
			blending_in = true
			blend_player.play()
		if (overlapping_area.name == "Body" and overlap_parent is Enemy and not blending_in) or overlap_parent is Killbox:
			die()
		if overlap_parent is ColourChanger:
			colour = overlap_parent.colour
			check = overlap_parent.colcheck
			apply_colour()
			
	#print(colour)
	#print(blending_in)

	# Lost the ladder, so stop climbing
	if not on_ladder:
		climbing = false

func move(delta: float) -> void:

	# Start climbing when pressing up/down while on a ladder
	if on_ladder:
		climbing = true

	if climbing:
		climb()
	else:
		walk(delta)

	move_and_slide()

func climb() -> void:
	var vertical = Input.get_axis("ui_up","ui_down")
	if Input.is_action_pressed("ui_accept"):
		vertical = -1
	velocity.y = vertical * CLIMB_SPEED
	if vertical != 0 and tutorial != null and tutorial is ClimbTutorial and tutorial.modulate.a == 1:
			tutorial.fade()
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction > 0:
			$Sprite2D.flip_h = false
	elif direction < 0:
			$Sprite2D.flip_h = true
	velocity.x = direction * SPEED * 0.5  # slower sideways movement on ladder
	# Jump off the ladder
	if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up"):
		climbing = false
		velocity.y = -JUMP_VELOCITY
	if velocity != Vector2.ZERO:
		sprite.play("walk")
	elif sprite.animation != "idle":
		sprite.play("idle")

func walk(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction = Input.get_axis("ui_left", "ui_right")
	if direction > 0:
			$Sprite2D.flip_h = false
			if tutorial != null and tutorial is WalkTutorial and tutorial.modulate.a == 1:
				tutorial.fade()
	elif direction < 0:
			$Sprite2D.flip_h = true
			if tutorial != null and tutorial is WalkTutorial and tutorial.modulate.a == 1:
				tutorial.fade()
	if direction:
		velocity.x = direction * SPEED
		if is_on_floor():
			sprite.play("walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor() and velocity == Vector2.ZERO and sprite.animation != "idle":
			sprite.play("idle")
	
	if (Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up")) and is_on_floor():
		velocity.y = -JUMP_VELOCITY
		sprite.play("jump")
		jump_player.play()
		if tutorial != null and tutorial is JumpTutorial and tutorial.modulate.a == 1:
			tutorial.fade()
	
