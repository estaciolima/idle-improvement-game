class_name CharacterCustomization
extends RefCounted

const CHARACTERS := ["fighter2"]
const CHARACTER_LABELS := {
	"fighter2": "Fighter",
}

var selected_character := CHARACTERS[0]


static func from_dict(data: Dictionary):
	var customization = load("res://scripts/models/character_customization.gd").new()
	customization.selected_character = str(data.get("selected_character", data.get("body_style", customization.selected_character)))
	return customization


func to_dict() -> Dictionary:
	return {
		"selected_character": selected_character,
	}


func is_valid() -> bool:
	return selected_character in CHARACTERS


func sanitize() -> void:
	if selected_character not in CHARACTERS:
		selected_character = CHARACTERS[0]
