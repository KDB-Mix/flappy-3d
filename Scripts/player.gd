class_name Player
extends CharacterBody3D
@onready var bird: Node3D = $bird

const SPEED = 5.0
const JUMP_VELOCITY = 8.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if GlobalValues.gameState == GlobalValues.GameState.playing:
		velocity += get_gravity() * delta

func _process(delta: float) -> void:
	if GlobalValues.gameState == GlobalValues.GameState.playing:
		bird.rotation.x = deg_to_rad(velocity.y)*6
		bird.rotation.x = clamp(bird.rotation.x, -PI/6, PI/3)

		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY
			SfxManager.jump.play(.06)
	elif GlobalValues.gameState == GlobalValues.GameState.notPlaying:
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY
			
	if GlobalValues.gameState == GlobalValues.GameState.playing:
		move_and_slide()
