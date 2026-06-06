extends Control

@onready var load_button: Button = $Center/LoadCharacterButton
@onready var status_label: Label = $Center/StatusLabel


func _ready() -> void:
	$Center/NewCharacterButton.pressed.connect(_on_new_character_pressed)
	load_button.pressed.connect(_on_load_character_pressed)
	_refresh_load_state()


func _refresh_load_state() -> void:
	var can_load := GameState.has_valid_save()
	load_button.disabled = not can_load
	status_label.text = "" if can_load else "No saved character yet."


func _on_new_character_pressed() -> void:
	GameState.switch_to_customization()
	get_tree().change_scene_to_file("res://scenes/character/character_customizer.tscn")


func _on_load_character_pressed() -> void:
	if GameState.load_existing_profile():
		get_tree().change_scene_to_file("res://scenes/game/main_game.tscn")
	else:
		status_label.text = "Save could not be loaded. Start a new character."
		_refresh_load_state()

