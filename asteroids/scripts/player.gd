extends CharacterBody2D


@export var speed = 200
@export var rotation_speed = 1.5

var rotation_direction = 0

func get_input():
	rotation_direction = Input.get_axis("rotate_ccw", "rotate_cw")
	velocity = transform.x * Input.get_axis("move_backward","move_forward") * speed
	
func _physics_process(delta: float) -> void:
	get_input()
	rotation += rotation_direction * rotation_speed * delta
	move_and_slide()
