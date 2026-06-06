class_name CombatSystem
extends RefCounted

const TICK_SECONDS := 1.0

var tick_accumulator := 0.0


func advance(delta: float, profile, enemy) -> Dictionary:
	if profile == null or enemy == null:
		return {}
	tick_accumulator += delta
	if tick_accumulator < TICK_SECONDS:
		return {}
	tick_accumulator = 0.0
	if profile.hp <= 0:
		return {"paused": true, "message": "Too tired to fight. Relax to recover."}
	var damage := 8 + profile.level * 2
	var defeated := enemy.apply_damage(damage)
	profile.hp = clampi(profile.hp - 1, 0, profile.max_hp)
	return {
		"damage": damage,
		"defeated": defeated,
		"message": "%s took %d damage." % [enemy.enemy_name, damage],
	}


func reset() -> void:
	tick_accumulator = 0.0
