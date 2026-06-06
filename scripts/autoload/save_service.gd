extends Node

const SaveProfileClass = preload("res://scripts/models/save_profile.gd")
const SAVE_PATH := "user://save_profile.json"


func has_valid_save() -> bool:
	var profile = load_profile()
	return profile != null and profile.is_valid()


func load_profile():
	if not FileAccess.file_exists(SAVE_PATH):
		return null
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return null
	var content := file.get_as_text()
	var parsed = JSON.parse_string(content)
	if typeof(parsed) != TYPE_DICTIONARY:
		return null
	var save_profile = SaveProfileClass.from_dict(parsed)
	if not save_profile.is_valid():
		return null
	return save_profile


func save_profile(profile, summary := {}) -> bool:
	if profile == null:
		return false
	profile.sanitize()
	var save_profile = SaveProfileClass.new()
	save_profile.character = profile
	save_profile.last_session_summary = summary
	save_profile.config = ConfigService.current_config.to_dict() if ConfigService.current_config else {}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(save_profile.to_dict(), "\t"))
	return true
