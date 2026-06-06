class_name Enemy
extends RefCounted

const STATUS_ACTIVE := "active"
const STATUS_DEFEATED := "defeated"

var enemy_id := ""
var enemy_name := "Slime"
var hp := 30
var max_hp := 30
var experience_reward := 15
var status := STATUS_ACTIVE
var reward_granted := false


static func create_for_level(level: int):
	var enemy = load("res://scripts/models/enemy.gd").new()
	var safe_level: int = max(1, level)
	enemy.enemy_id = "enemy_%d_%d" % [safe_level, Time.get_ticks_msec()]
	enemy.enemy_name = ["Slime", "Clock Imp", "Drowsy Bat"][(safe_level - 1) % 3]
	enemy.max_hp = 24 + safe_level * 8
	enemy.hp = enemy.max_hp
	enemy.experience_reward = 12 + safe_level * 4
	return enemy


func apply_damage(amount: int) -> bool:
	if status == STATUS_DEFEATED:
		return false
	hp = clampi(hp - max(0, amount), 0, max_hp)
	if hp == 0:
		status = STATUS_DEFEATED
		return true
	return false


func can_grant_reward() -> bool:
	return status == STATUS_DEFEATED and not reward_granted


func mark_reward_granted() -> void:
	reward_granted = true
