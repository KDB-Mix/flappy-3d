class_name Player
extends CharacterBody3D
@onready var bird: Node3D = $bird

const SPEED = 5.0
const JUMP_VELOCITY = 8.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

func _process(delta: float) -> void:
	bird.rotation.x = deg_to_rad(velocity.y)*4
	bird.rotation.x = clamp(bird.rotation.x, -PI/3, PI/3)

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()
