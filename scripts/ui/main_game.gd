extends Control

const CombatSystemClass = preload("res://scripts/systems/combat_system.gd")
const TimerSystemClass = preload("res://scripts/systems/timer_system.gd")
const ProgressionSystemClass = preload("res://scripts/systems/progression_system.gd")
const EnemyClass = preload("res://scripts/models/enemy.gd")

@onready var character_preview: TextureRect = $Root/Header/CharacterPreview
@onready var name_label: Label = $Root/Header/Stats/NameLabel
@onready var mode_label: Label = $Root/Header/Stats/ModeLabel
@onready var level_label: Label = $Root/Header/Stats/LevelLabel
@onready var experience_label: Label = $Root/Header/Stats/ExperienceLabel
@onready var hp_label: Label = $Root/Header/Stats/HPLabel
@onready var save_label: Label = $Root/Header/Stats/SaveLabel
@onready var encounter_view: Control = $Root/EncounterView
@onready var session_label: Label = $Root/SessionLabel
@onready var log_label: Label = $Root/LogLabel
@onready var focus_panel: Control = $Root/FocusPanel
@onready var relax_panel: Control = $Root/RelaxPanel

var combat_system = CombatSystemClass.new()

var body_textures := {
	"fighter2": load("res://assets/sprites/characters/fighter2_idle_preview.png"),
}


func _ready() -> void:
	GameState.profile_changed.connect(_on_profile_changed)
	GameState.mode_changed.connect(_on_mode_changed)
	GameState.save_feedback.connect(_on_save_feedback)
	focus_panel.focus_requested.connect(_on_focus_requested)
	focus_panel.end_requested.connect(_on_end_focus_requested)
	relax_panel.relax_requested.connect(_on_relax_requested)
	relax_panel.return_requested.connect(_on_return_requested)
	if GameState.current_profile == null:
		GameState.load_existing_profile()
	_refresh_profile()
	_on_mode_changed(GameState.current_mode)


func _process(delta: float) -> void:
	if GameState.current_mode == GameState.MODE_FOCUS and GameState.current_focus_session:
		_update_focus(delta)
	elif GameState.current_mode == GameState.MODE_RELAX and GameState.current_relax_session:
		_update_relax(delta)


func _refresh_profile() -> void:
	var profile := GameState.current_profile
	if profile == null:
		return
	name_label.text = profile.character_name
	mode_label.text = "Mode: %s" % GameState.current_mode
	level_label.text = "Level %d" % profile.level
	experience_label.text = "XP: %d / %d" % [profile.experience, profile.experience_to_next_level]
	hp_label.text = "HP: %d / %d" % [profile.hp, profile.max_hp]
	var character_key := _character_key(profile)
	character_preview.texture = body_textures.get(character_key, body_textures["fighter2"])
	encounter_view.bind_state(profile, GameState.current_enemy, GameState.current_mode, _action_text())


func _on_profile_changed(_profile) -> void:
	_refresh_profile()


func _on_mode_changed(mode: String) -> void:
	mode_label.text = "Mode: %s" % mode
	focus_panel.set_focus_active(GameState.current_focus_session)
	relax_panel.set_relax_state(GameState.current_relax_session)
	encounter_view.bind_state(GameState.current_profile, GameState.current_enemy, mode, _action_text())


func _on_save_feedback(message: String) -> void:
	save_label.text = message


func _update_focus(_delta: float) -> void:
	var session := GameState.current_focus_session
	var profile := GameState.current_profile
	var enemy := GameState.current_enemy
	var completed := TimerSystemClass.advance_focus(session, _delta)
	var combat_result := combat_system.advance(_delta, profile, enemy)
	if combat_result.has("message"):
		log_label.text = str(combat_result["message"])
	if combat_result.get("defeated", false) and enemy.can_grant_reward():
		enemy.mark_reward_granted()
		session.enemies_defeated += 1
		session.experience_earned += enemy.experience_reward
		var levels := ProgressionSystemClass.grant_experience(profile, enemy.experience_reward)
		log_label.text = "Defeated %s. +%d XP." % [enemy.enemy_name, enemy.experience_reward]
		if levels > 0:
			log_label.text += " Level up!"
		GameState.current_enemy = EnemyClass.create_for_level(profile.level)
	if completed:
		GameState.complete_focus("Focus complete. Progress saved.")
		session_label.text = "Focus complete. Relax is available."
	focus_panel.set_focus_active(session)
	_refresh_profile()
	_update_session_label()
	encounter_view.bind_state(profile, GameState.current_enemy, GameState.current_mode, _action_text())


func _update_relax(_delta: float) -> void:
	var recovered := TimerSystemClass.advance_relax(GameState.current_relax_session, GameState.current_profile, _delta)
	if recovered > 0:
		log_label.text = "Recovered %d HP." % recovered
		GameState.save_current_profile("Recovery saved.")
	_refresh_profile()
	relax_panel.set_relax_state(GameState.current_relax_session)
	session_label.text = "Relaxing | +%d HP" % GameState.current_relax_session.hp_recovered
	encounter_view.bind_state(GameState.current_profile, null, GameState.current_mode, _action_text())


func _on_focus_requested(mode: String) -> void:
	GameState.start_focus(mode)
	combat_system.reset()
	session_label.text = "Focus started."
	log_label.text = "Your hero starts fighting."
	_refresh_profile()


func _on_end_focus_requested() -> void:
	var session := GameState.current_focus_session
	if TimerSystemClass.end_unlimited_focus(session):
		GameState.complete_focus("Unlimited focus ended. Progress saved.")
		session_label.text = "Unlimited focus ended. Relax is available."
		_refresh_profile()


func _on_relax_requested() -> void:
	GameState.start_relax()
	session_label.text = "Relax started."
	log_label.text = "Your hero takes a restorative break."
	_refresh_profile()


func _on_return_requested() -> void:
	GameState.end_relax("Returned to camp. Progress saved.")
	session_label.text = "Ready."
	_refresh_profile()


func _update_session_label() -> void:
	var session := GameState.current_focus_session
	if GameState.current_mode == GameState.MODE_FOCUS and session != null:
		if session.is_unlimited():
			session_label.text = "Unlimited focus | defeated %d | +%d XP" % [session.enemies_defeated, session.experience_earned]
		else:
			session_label.text = "Focus remaining %s | defeated %d | +%d XP" % [
				_format_seconds(session.remaining_seconds()),
				session.enemies_defeated,
				session.experience_earned,
			]


func _format_seconds(total_seconds: float) -> String:
	var rounded := int(maxf(0.0, total_seconds))
	return "%02d:%02d" % [rounded / 60, rounded % 60]


func _action_text() -> String:
	match GameState.current_mode:
		GameState.MODE_FOCUS:
			return "Fighting while you focus."
		GameState.MODE_RELAX:
			return "Recovering for the next focus round."
		GameState.MODE_IDLE:
			return "Ready at camp."
		_:
			return "Preparing."


func _character_key(profile) -> String:
	if profile == null or profile.customization == null:
		return "fighter2"
	if "selected_character" in profile.customization and body_textures.has(profile.customization.selected_character):
		return profile.customization.selected_character
	return "fighter2"
