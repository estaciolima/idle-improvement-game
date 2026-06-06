class_name SaveProfile
extends RefCounted

const CharacterProfileClass = preload("res://scripts/models/character_profile.gd")
const SAVE_SCHEMA_VERSION := 1

var schema_version := SAVE_SCHEMA_VERSION
var character
var last_session_summary := {}
var config := {}


static func from_dict(data: Dictionary):
	var save = load("res://scripts/models/save_profile.gd").new()
	save.schema_version = int(data.get("schema_version", SAVE_SCHEMA_VERSION))
	save.character = CharacterProfileClass.from_dict(data.get("character", {}))
	save.last_session_summary = data.get("last_session_summary", {})
	save.config = data.get("config", {})
	return save


func to_dict() -> Dictionary:
	return {
		"schema_version": schema_version,
		"character": character.to_dict() if character else {},
		"last_session_summary": last_session_summary,
		"config": config,
	}


func is_valid() -> bool:
	return schema_version == SAVE_SCHEMA_VERSION and character != null and character.is_valid()
