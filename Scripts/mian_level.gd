extends Node3D

var pillarScene: PackedScene = load("res://Scenes/pillar.tscn")
@onready var pillar_spawner_timer: Timer = $"pillar spawner timer"
@onready var pillars: Node = $Pillars
@onready var score: Label3D = $MeshInstance3D3/Score
@onready var cpu_particles_3d: CPUParticles3D = $MeshInstance3D3/Score/CPUParticles3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score.text = str(SaveManager.get_high_score())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalValues.isPlaying:
		score.text = str(GlobalValues.score)


func _on_pillar_spawner_timer_timeout() -> void:
	var pillar: Pillar = pillarScene.instantiate()
	pillars.add_child(pillar)
	pillar.body_entered.connect(_on_pillar_body_entered)
	pillar.global_position.y = randf_range(-4.5, 4.5)
	pillar.global_position.z = -11
	pillar_spawner_timer.start()
	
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
	GlobalValues.isPlaying = false
	get_tree().reload_current_scene()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if !GlobalValues.isPlaying:
			GlobalValues.isPlaying = true
			pillar_spawner_timer.start()
