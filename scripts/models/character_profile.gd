class_name CharacterProfile
extends RefCounted

const CharacterCustomizationClass = preload("res://scripts/models/character_customization.gd")
const SAVE_SCHEMA_VERSION := 1
const MAX_NAME_LENGTH := 18

var schema_version := SAVE_SCHEMA_VERSION
var character_id := ""
var character_name := "Hero"
var customization = CharacterCustomizationClass.new()
var level := 1
var experience := 0
var experience_to_next_level := 100
var hp := 100
var max_hp := 100
var created_at := ""
var updated_at := ""


static func create_new(new_name: String, new_customization):
	var profile = load("res://scripts/models/character_profile.gd").new()
	profile.character_id = str(Time.get_unix_time_from_system())
	profile.character_name = new_name.strip_edges().substr(0, MAX_NAME_LENGTH)
	profile.customization = new_customization
	profile.created_at = Time.get_datetime_string_from_system()
	profile.updated_at = profile.created_at
	profile.sanitize()
	return profile


static func from_dict(data: Dictionary):
	var profile = load("res://scripts/models/character_profile.gd").new()
	profile.schema_version = int(data.get("schema_version", SAVE_SCHEMA_VERSION))
	profile.character_id = str(data.get("character_id", ""))
	profile.character_name = str(data.get("name", data.get("character_name", "")))
	profile.customization = CharacterCustomizationClass.from_dict(data.get("customization", {}))
	profile.level = int(data.get("level", 1))
	profile.experience = int(data.get("experience", 0))
	profile.experience_to_next_level = int(data.get("experience_to_next_level", 100))
	profile.hp = int(data.get("hp", 100))
	profile.max_hp = int(data.get("max_hp", 100))
	profile.created_at = str(data.get("created_at", ""))
	profile.updated_at = str(data.get("updated_at", ""))
	profile.sanitize()
	return profile


func to_dict() -> Dictionary:
	return {
		"schema_version": schema_version,
		"character_id": character_id,
		"name": character_name,
		"customization": customization.to_dict(),
		"level": level,
		"experience": experience,
		"experience_to_next_level": experience_to_next_level,
		"hp": hp,
		"max_hp": max_hp,
		"created_at": created_at,
		"updated_at": updated_at,
	}


func is_valid() -> bool:
	return schema_version == SAVE_SCHEMA_VERSION \
		and not character_id.is_empty() \
		and not character_name.strip_edges().is_empty() \
		and level >= 1 \
		and experience >= 0 \
		and experience_to_next_level > 0 \
		and max_hp > 0 \
		and hp >= 0 \
		and customization != null \
		and customization.is_valid()


func sanitize() -> void:
	character_name = character_name.strip_edges().substr(0, MAX_NAME_LENGTH)
	level = max(1, level)
	experience = max(0, experience)
	experience_to_next_level = max(1, experience_to_next_level)
	max_hp = max(1, max_hp)
	hp = clampi(hp, 0, max_hp)
	if customization == null:
		customization = CharacterCustomizationClass.new()
	customization.sanitize()


func touch() -> void:
	updated_at = Time.get_datetime_string_from_system()
