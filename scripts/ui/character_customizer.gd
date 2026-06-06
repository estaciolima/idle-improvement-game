extends Control

const CharacterCustomizationClass = preload("res://scripts/models/character_customization.gd")

@onready var preview: TextureRect = $Root/PreviewPanel/Preview
@onready var name_input: LineEdit = $Root/Form/NameInput
@onready var selected_character_label: Label = $Root/Form/SelectedCharacter
@onready var status_label: Label = $Root/Form/StatusLabel
@onready var start_button: Button = $Root/Form/Buttons/StartButton

const SELECTED_CHARACTER := "fighter2"
const SELECTED_CHARACTER_LABEL := "Fighter"
const SELECTED_CHARACTER_TEXTURE := "res://assets/sprites/characters/fighter2_idle_preview.png"


func _ready() -> void:
	selected_character_label.text = SELECTED_CHARACTER_LABEL
	preview.texture = load(SELECTED_CHARACTER_TEXTURE)
	name_input.text_changed.connect(_on_changed)
	$Root/Form/Buttons/BackButton.pressed.connect(_on_back_pressed)
	start_button.pressed.connect(_on_start_pressed)
	_validate()


func _build_customization():
	var customization = CharacterCustomizationClass.new()
	customization.selected_character = SELECTED_CHARACTER
	customization.sanitize()
	return customization


func _validate() -> void:
	var valid_name := not name_input.text.strip_edges().is_empty()
	start_button.disabled = not valid_name
	if not valid_name:
		status_label.text = "Enter a character name."
	elif preview.texture == null:
		status_label.text = "Fighter sprite did not load."
	else:
		status_label.text = "Fighter selected."


func _on_changed(_new_text: String) -> void:
	_validate()


func _on_back_pressed() -> void:
	GameState.switch_to_menu()
	get_tree().change_scene_to_file("res://scenes/boot/initial_screen.tscn")


func _on_start_pressed() -> void:
	GameState.create_profile(name_input.text, _build_customization())
	get_tree().change_scene_to_file("res://scenes/game/main_game.tscn")
