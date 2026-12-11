extends Node2D

@export var asteroid_scene: PackedScene
@export var max_asteroids: int = 8
# Tracks number of full asteroids populating the game
var active_asteroids: int = 0
# modifies the size of a wave of asteroids
var spawn_number = 4
# Min distance from player when spawning
@export var safe_radius: float = 150.0

@onready var player: CharacterBody2D = $Player
@onready var half_screen: Vector2 = get_viewport_rect().size / 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print("Spawning")
	spawn_wave(spawn_number)
		
func spawn_wave(count: int) -> void:
	for i in count: 
		spawn_asteroid()
	
func spawn_asteroid() -> void:
	#print ("in spawn_asteroid()")
	if asteroid_scene != null:
		#print("asteroid_scene is NOT null...")
		var asteroid = asteroid_scene.instantiate()
		var spawn_pos := get_edge_spawn_position()
		asteroid.position = spawn_pos
	
		# Aim roughly toward the center (0, 0) with a +/- 35 degree spread
		var dir_to_center := (-spawn_pos).normalized()
		var angle_offset := randf_range(-0.6, 0.6)
		var speed := randf_range(asteroid.min_speed, asteroid.max_speed)
		asteroid.velocity = dir_to_center.rotated(angle_offset) * speed
	
		# Automatically decrememnt the count when this asteroid is destroyed
		active_asteroids += 1
		# Of note... do not include () on on_asteroid_removed here, or it attempts to call it immediately, which it does not like...
		asteroid.tree_exited.connect(on_asteroid_removed)
	
		add_child(asteroid)
	else:
		#print("asteroid_scene is evidently null...")
		return
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func get_edge_spawn_position() -> Vector2:
	var pos := Vector2.ZERO
	
	#Pick a random point on one of the 4 centered screen edges
	match randi() % 4:
		# Top
		0: pos = Vector2(randf_range(-half_screen.x, half_screen.x), -half_screen.y)
		# Bottom
		1: pos = Vector2(randf_range(-half_screen.x, half_screen.x), half_screen.y)
		# Left
		2: pos = Vector2(-half_screen.x, randf_range(-half_screen.y, half_screen.y))
		# Right
		3: pos = Vector2(half_screen.x, randf_range(-half_screen.y, half_screen.y))
	
	# Attempt spawn again if too close to the player
	if is_instance_valid(player) and pos.distance_to(player.position) < safe_radius:
		return get_edge_spawn_position()
	
	return pos

func on_asteroid_removed():
	active_asteroids -= 1
