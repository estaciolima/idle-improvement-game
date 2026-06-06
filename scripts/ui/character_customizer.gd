extends Control

const CharacterCustomizationClass = preload("res://scripts/models/character_customization.gd")

@onready var body_preview: TextureRect = $Root/PreviewPanel/PreviewStack/BodyPreview
@onready var hair_preview: TextureRect = $Root/PreviewPanel/PreviewStack/HairPreview
@onready var outfit_preview: TextureRect = $Root/PreviewPanel/PreviewStack/OutfitPreview
@onready var palette_preview: TextureRect = $Root/PreviewPanel/PreviewStack/PalettePreview
@onready var name_input: LineEdit = $Root/Form/NameInput
@onready var body_option: OptionButton = $Root/Form/BodyOption
@onready var hair_option: OptionButton = $Root/Form/HairOption
@onready var outfit_option: OptionButton = $Root/Form/OutfitOption
@onready var palette_option: OptionButton = $Root/Form/PaletteOption
@onready var status_label: Label = $Root/Form/StatusLabel
@onready var start_button: Button = $Root/Form/Buttons/StartButton

var body_textures := {
	"body_a": preload("res://assets/sprites/characters/body_a.svg"),
	"body_b": preload("res://assets/sprites/characters/body_b.svg"),
	"body_c": preload("res://assets/sprites/characters/body_c.svg"),
}

var hair_textures := {
	"hair_short": preload("res://assets/sprites/characters/hair_short.svg"),
	"hair_bob": preload("res://assets/sprites/characters/hair_bob.svg"),
	"hair_spiky": preload("res://assets/sprites/characters/hair_spiky.svg"),
}

var outfit_textures := {
	"outfit_rookie": preload("res://assets/sprites/characters/outfit_rookie.svg"),
	"outfit_mage": preload("res://assets/sprites/characters/outfit_mage.svg"),
	"outfit_knight": preload("res://assets/sprites/characters/outfit_knight.svg"),
}

var palette_textures := {
	"palette_sakura": preload("res://assets/sprites/characters/palette_sakura.svg"),
	"palette_mint": preload("res://assets/sprites/characters/palette_mint.svg"),
	"palette_sky": preload("res://assets/sprites/characters/palette_sky.svg"),
}


func _ready() -> void:
	_populate_options(body_option, CharacterCustomizationClass.BODY_STYLES)
	_populate_options(hair_option, CharacterCustomizationClass.HAIR_STYLES)
	_populate_options(outfit_option, CharacterCustomizationClass.OUTFITS)
	_populate_options(palette_option, CharacterCustomizationClass.PALETTES)
	name_input.text_changed.connect(_on_changed)
	body_option.item_selected.connect(_on_option_changed)
	hair_option.item_selected.connect(_on_option_changed)
	outfit_option.item_selected.connect(_on_option_changed)
	palette_option.item_selected.connect(_on_option_changed)
	$Root/Form/Buttons/BackButton.pressed.connect(_on_back_pressed)
	start_button.pressed.connect(_on_start_pressed)
	_validate()


func _populate_options(option: OptionButton, values: Array) -> void:
	option.clear()
	for value in values:
		option.add_item(str(value).capitalize())
		option.set_item_metadata(option.item_count - 1, value)


func _build_customization():
	var customization = CharacterCustomizationClass.new()
	customization.body_style = str(body_option.get_selected_metadata())
	customization.hair_style = str(hair_option.get_selected_metadata())
	customization.outfit = str(outfit_option.get_selected_metadata())
	customization.palette = str(palette_option.get_selected_metadata())
	customization.sanitize()
	return customization


func _validate() -> void:
	var valid_name := not name_input.text.strip_edges().is_empty()
	start_button.disabled = not valid_name
	status_label.text = "" if valid_name else "Enter a character name."
	var body_key := str(body_option.get_selected_metadata())
	if body_textures.has(body_key):
		body_preview.texture = body_textures[body_key]
	var hair_key := str(hair_option.get_selected_metadata())
	if hair_textures.has(hair_key):
		hair_preview.texture = hair_textures[hair_key]
	var outfit_key := str(outfit_option.get_selected_metadata())
	if outfit_textures.has(outfit_key):
		outfit_preview.texture = outfit_textures[outfit_key]
	var palette_key := str(palette_option.get_selected_metadata())
	if palette_textures.has(palette_key):
		palette_preview.texture = palette_textures[palette_key]


func _on_changed(_new_text: String) -> void:
	_validate()


func _on_option_changed(_index: int) -> void:
	_validate()


func _on_back_pressed() -> void:
	GameState.switch_to_menu()
	get_tree().change_scene_to_file("res://scenes/boot/initial_screen.tscn")


func _on_start_pressed() -> void:
	GameState.create_profile(name_input.text, _build_customization())
	get_tree().change_scene_to_file("res://scenes/game/main_game.tscn")
