extends Node3D

var pillarScene: PackedScene = load("res://Scenes/pillar.tscn")
@onready var pillar_spawner_timer: Timer = $"pillar spawner timer"
@onready var pillars: Node = $Pillars
@onready var score: Label3D = $MeshInstance3D3/Score
@onready var pillar_animation: AnimationPlayer = $"MeshInstance3D3/Animation to fill space/pillar animation"
@onready var start: TextureButton = $"Start menu/Start"
@onready var touch_screen_button: GradientTexture2D = $CanvasLayer/TouchScreenButton.texture_normal
@onready var control: Control = $CanvasLayer/Control

func _ready() -> void:
	GlobalValues.freed_pillars.clear()
	score.text = str(SaveManager.get_high_score())
	touch_screen_button.width = control.size.x
	touch_screen_button.height = control.size.y
	if !GlobalValues.gameState == GlobalValues.GameState.startMenu:
		start.visible = false
		start.disabled = true

func _process(delta: float) -> void:
	if GlobalValues.gameState == GlobalValues.GameState.playing:
		score.text = str(GlobalValues.score)

func _on_pillar_spawner_timer_timeout() -> void:
	var pillar: Pillar
	if GlobalValues.freed_pillars.is_empty():
		pillar = pillarScene.instantiate()
	else:
		pillar = GlobalValues.freed_pillars[0]
		GlobalValues.freed_pillars.remove_at(0)
	pillar.set_process(true)
	pillars.add_child(pillar)
	pillar.body_entered.connect(_on_pillar_body_entered)
	pillar.global_position.y = randf_range(-4.5, 4.5)
	pillar.global_position.z = -11
	pillar_spawner_timer.start()
	await get_tree().create_timer(.5).timeout
	pillar_animation.play("main")

func _on_pillar_body_entered(body: Node3D):
	if body is Player:
		lost()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player: lost()

func lost():
	var is_new_score = SaveManager.save_score(GlobalValues.score)
	if is_new_score:
		SfxManager.new_score.play()
	else:
		SfxManager.lost.play(.33)
	GlobalValues.score = 0
	GlobalValues.gameState = GlobalValues.GameState.notPlaying
	get_tree().reload_current_scene()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if GlobalValues.gameState == GlobalValues.GameState.notPlaying:
			GlobalValues.gameState = GlobalValues.GameState.playing
			pillar_animation.play()
			pillar_spawner_timer.start()
			await get_tree().create_timer(.5).timeout
			pillar_animation.play("main")

func _on_start_pressed() -> void:
	GlobalValues.gameState = GlobalValues.GameState.notPlaying
	start.visible = false
	start.disabled = true

func _on_control_resized() -> void:
	if control: #just because i encountered an error
		touch_screen_button.width = control.size.x
		touch_screen_button.height = control.size.y
