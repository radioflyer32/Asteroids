extends CharacterBody2D

@export var thrust_acceleration: float = 15
@export var max_speed: float = 1000
@export var friction: float = 0.0 # Adjust up if you want the ship to slow down over time
@export var speed = 200
@export var rotation_speed = 3.5

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var screen_size: Vector2 = get_viewport_rect().size

var rotation_direction = 0

func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	
	# This line can be removed... Was used for viewing 
	print(get_viewport_rect())
	
#func get_input():
	
	
func _physics_process(delta: float) -> void:
	#get_input()
	rotation_direction = Input.get_axis("rotate_ccw", "rotate_cw")
	if Input.is_action_pressed("move_forward"):
		animated_sprite.play("thrusters")
		velocity += transform.x * thrust_acceleration
		velocity = velocity.limit_length(max_speed)
	else:
		animated_sprite.play("idle")
	rotation += rotation_direction * rotation_speed * delta
	move_and_slide()
	
	# wrap to other side of screen if edge crossed
	position.x = wrapf(position.x, -(screen_size / 2).x, (screen_size / 2).x)
	position.y = wrapf(position.y, -(screen_size / 2).y, (screen_size / 2).y)
	
