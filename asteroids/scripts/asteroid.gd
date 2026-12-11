extends AnimatedSprite2D

@export var min_speed: float = 25
@export var max_speed: float = 100
@export var rotation_speed_range: float = 1.5

@onready var screen_size: Vector2 = get_viewport_rect().size

var velocity: Vector2 = Vector2.ZERO
var spin_speed: float = 0.0
# Tracks number of full asteroids populating the game
var asteroid_pop = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Pick a random direction (0 to 360 degrees in radians) and speed
	var random_angle: float = randf_range(0.0, TAU)
	var speed: float = randf_range(min_speed, max_speed)
	velocity = Vector2.RIGHT.rotated(random_angle) * speed
	
	# Give the asteroid a slow, random spin
	spin_speed = randf_range(-rotation_speed_range, rotation_speed_range)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity * delta
	rotation += spin_speed * delta
	
	# wrap to other side of screen if edge crossed
	position.x = wrapf(position.x, -(screen_size / 2).x, (screen_size / 2).x)
	position.y = wrapf(position.y, -(screen_size / 2).y, (screen_size / 2).y)
