extends CharacterBody2D



@export var speed = 200
@export var rotation_speed = 3.5
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var rotation_direction = 0

func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	
func get_input():
	rotation_direction = Input.get_axis("rotate_ccw", "rotate_cw")
	if Input.is_action_pressed("move_forward"):
		animated_sprite.play("thrusters")
		velocity = transform.x * speed
	else:
		animated_sprite.play("idle")
	
func _physics_process(delta: float) -> void:
	get_input()
	rotation += rotation_direction * rotation_speed * delta
	move_and_slide()
