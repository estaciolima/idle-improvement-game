class_name GameConfig
extends RefCounted

var audio_enabled := true
var music_volume := 0.7
var sfx_volume := 0.8
var last_focus_mode := ""


static func default_config():
	return load("res://scripts/models/game_config.gd").new()


static func from_dict(data: Dictionary):
	var config = load("res://scripts/models/game_config.gd").new()
	config.audio_enabled = bool(data.get("audio_enabled", true))
	config.music_volume = float(data.get("music_volume", 0.7))
	config.sfx_volume = float(data.get("sfx_volume", 0.8))
	config.last_focus_mode = str(data.get("last_focus_mode", ""))
	config.sanitize()
	return config


func to_dict() -> Dictionary:
	return {
		"audio_enabled": audio_enabled,
		"music_volume": music_volume,
		"sfx_volume": sfx_volume,
		"last_focus_mode": last_focus_mode,
	}


func sanitize() -> void:
	music_volume = clampf(music_volume, 0.0, 1.0)
	sfx_volume = clampf(sfx_volume, 0.0, 1.0)
