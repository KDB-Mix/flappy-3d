extends Node

var defaults := {"HIGH_SCORE": 0}
var data := {}
var fileName := "save.dat"
var filePath: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	filePath = "user://" + fileName
	if !FileAccess.file_exists(filePath):
		initialize_defaults()
		return
	var file = FileAccess.open(filePath, FileAccess.READ)
	if file == null:
		push_error(FileAccess.get_open_error())
		return
	var file_data = JSON.parse_string(file.get_as_text())
	if file_data == null or !file_data is Dictionary:
		initialize_defaults()
		file.close()
		return
	data = file_data
	file.close()

func initialize_defaults():
	for key in defaults.keys():
		if !key in data.keys():
			data[key] = defaults[key]
	save_data()

func save_data():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	if file == null:
		push_error(FileAccess.get_open_error())
		return
	file.store_string(JSON.stringify(data))
	file.close()

func save_score(score: int) -> bool:
	var scoreInFile: int = data["HIGH_SCORE"]
	if score > scoreInFile:
		data["HIGH_SCORE"] = score
		save_data()
		return true
	return false
	
func get_high_score() -> int:
	return data["HIGH_SCORE"]
