extends PanelContainer

@onready var character_sprite: TextureRect = $Row/CharacterSprite
@onready var enemy_sprite: TextureRect = $Row/EnemySprite
@onready var mode_label: Label = $Row/StateText/ModeLabel
@onready var enemy_label: Label = $Row/StateText/EnemyLabel
@onready var action_label: Label = $Row/StateText/ActionLabel

var character_textures := {
	"body_a": preload("res://assets/sprites/characters/body_a.svg"),
	"body_b": preload("res://assets/sprites/characters/body_b.svg"),
	"body_c": preload("res://assets/sprites/characters/body_c.svg"),
}

var enemy_textures := {
	"Slime": preload("res://assets/sprites/enemies/slime.svg"),
	"Clock Imp": preload("res://assets/sprites/enemies/clock_imp.svg"),
	"Drowsy Bat": preload("res://assets/sprites/enemies/drowsy_bat.svg"),
}


func bind_state(profile, enemy, mode: String, action_text: String) -> void:
	if profile != null and character_textures.has(profile.customization.body_style):
		character_sprite.texture = character_textures[profile.customization.body_style]
	mode_label.text = "Mode: %s" % mode.capitalize()
	if enemy != null:
		enemy_label.text = "Enemy: %s HP %d/%d" % [enemy.enemy_name, enemy.hp, enemy.max_hp]
		if enemy_textures.has(enemy.enemy_name):
			enemy_sprite.texture = enemy_textures[enemy.enemy_name]
		enemy_sprite.visible = mode == GameState.MODE_FOCUS
	else:
		enemy_label.text = "Enemy: none"
		enemy_sprite.visible = false
	action_label.text = action_text
