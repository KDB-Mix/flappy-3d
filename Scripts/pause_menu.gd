extends CanvasLayer
@onready var pillar_animation: AnimationPlayer = $"../MeshInstance3D3/Animation to fill space/pillar animation"

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if GlobalValues.gameState == GlobalValues.GameState.playing:
			visible = true
			GlobalValues.gameState = GlobalValues.GameState.pauseScreen
			get_tree().paused = true
			pillar_animation.pause()
		elif GlobalValues.gameState == GlobalValues.GameState.pauseScreen:
			visible = false
			GlobalValues.gameState = GlobalValues.GameState.notPlaying
			get_tree().paused = false

func _on_resume_button_down() -> void:
	visible = false
	GlobalValues.gameState = GlobalValues.GameState.notPlaying
	get_tree().paused = false

func _on_restart_button_down() -> void:
	visible = false
	GlobalValues.gameState = GlobalValues.GameState.notPlaying
	GlobalValues.score = 0
	get_tree().paused = false
	get_tree().reload_current_scene()
