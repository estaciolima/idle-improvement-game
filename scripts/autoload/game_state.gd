extends Node

const CharacterProfileClass = preload("res://scripts/models/character_profile.gd")
const FocusSessionClass = preload("res://scripts/models/focus_session.gd")
const RelaxSessionClass = preload("res://scripts/models/relax_session.gd")
const EnemyClass = preload("res://scripts/models/enemy.gd")

signal profile_changed(profile)
signal mode_changed(mode)
signal save_feedback(message)

const MODE_MENU := "menu"
const MODE_CUSTOMIZATION := "customization"
const MODE_IDLE := "idle"
const MODE_FOCUS := "focus"
const MODE_RELAX := "relax"

var current_profile
var current_mode := MODE_MENU
var current_focus_session
var current_relax_session
var current_enemy
var focus_completed := false


func _ready() -> void:
	current_mode = MODE_MENU


func has_valid_save() -> bool:
	return SaveService.has_valid_save()


func load_existing_profile() -> bool:
	var save_profile = SaveService.load_profile()
	if save_profile == null or not save_profile.is_valid():
		current_profile = null
		emit_signal("save_feedback", "No valid save found.")
		return false
	current_profile = save_profile.character
	current_mode = MODE_IDLE
	emit_signal("profile_changed", current_profile)
	emit_signal("mode_changed", current_mode)
	return true


func create_profile(character_name: String, customization) -> void:
	current_profile = CharacterProfileClass.create_new(character_name, customization)
	current_mode = MODE_IDLE
	save_current_profile("Character created.")
	emit_signal("profile_changed", current_profile)
	emit_signal("mode_changed", current_mode)


func save_current_profile(message := "Progress saved.") -> void:
	if current_profile == null:
		return
	current_profile.touch()
	var summary := {}
	if current_focus_session != null:
		summary = current_focus_session.to_summary()
	elif current_relax_session != null:
		summary = current_relax_session.to_summary()
	SaveService.save_profile(current_profile, summary)
	emit_signal("save_feedback", message)


func switch_to_menu() -> void:
	current_mode = MODE_MENU
	emit_signal("mode_changed", current_mode)


func switch_to_customization() -> void:
	current_mode = MODE_CUSTOMIZATION
	emit_signal("mode_changed", current_mode)


func switch_to_idle() -> void:
	current_mode = MODE_IDLE
	emit_signal("mode_changed", current_mode)


func start_focus(mode: String) -> void:
	if current_profile == null:
		return
	if current_relax_session != null and current_relax_session.is_active():
		current_relax_session.end()
	current_relax_session = null
	current_focus_session = FocusSessionClass.create(mode)
	current_enemy = EnemyClass.create_for_level(current_profile.level)
	focus_completed = false
	current_mode = MODE_FOCUS
	ConfigService.current_config.last_focus_mode = mode
	ConfigService.save_config()
	emit_signal("mode_changed", current_mode)


func complete_focus(message := "Focus complete. Relax is available.") -> void:
	focus_completed = true
	current_mode = MODE_IDLE
	save_current_profile(message)
	emit_signal("mode_changed", current_mode)


func start_relax() -> void:
	if current_profile == null:
		return
	current_relax_session = RelaxSessionClass.create()
	current_mode = MODE_RELAX
	emit_signal("mode_changed", current_mode)


func end_relax(message := "Recovery saved.") -> void:
	if current_relax_session != null:
		current_relax_session.end()
	current_mode = MODE_IDLE
	save_current_profile(message)
	emit_signal("mode_changed", current_mode)
