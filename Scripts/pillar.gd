class_name Pillar
extends Area3D

const SPEED = 4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if GlobalValues.gameState == GlobalValues.GameState.playing:
		global_position.z += SPEED*delta

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player: GlobalValues.score += 1

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	GlobalValues.freed_pillars.append(self)
	set_process(true)
