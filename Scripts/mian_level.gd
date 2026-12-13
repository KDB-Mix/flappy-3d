extends Node3D

var pillarScene: PackedScene = load("res://Scenes/pillar.tscn")
@onready var pillar_spawner_timer: Timer = $"pillar spawner timer"
@onready var pillars: Node = $Pillars
@onready var score: Label3D = $MeshInstance3D3/Score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
	GlobalValues.score = 0
	score.text = "0"
	get_tree().reload_current_scene()
