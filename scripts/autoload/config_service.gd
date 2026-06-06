extends Node

const GameConfigClass = preload("res://scripts/models/game_config.gd")
const CONFIG_PATH := "user://config.json"

var current_config = GameConfigClass.new()


func _ready() -> void:
	current_config = load_config()


func load_config():
	if not FileAccess.file_exists(CONFIG_PATH):
		return GameConfigClass.new()
	var file := FileAccess.open(CONFIG_PATH, FileAccess.READ)
	if file == null:
		return GameConfigClass.new()
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		return GameConfigClass.new()
	return GameConfigClass.from_dict(parsed)


func save_config() -> bool:
	if current_config == null:
		current_config = GameConfigClass.new()
	current_config.sanitize()
	var file := FileAccess.open(CONFIG_PATH, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(current_config.to_dict(), "\t"))
	return true
