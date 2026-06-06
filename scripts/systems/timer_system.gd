class_name TimerSystem
extends RefCounted


static func advance_focus(session, delta: float) -> bool:
	if session == null or not session.is_active():
		return false
	session.elapsed_seconds += maxf(0.0, delta)
	if not session.is_unlimited() and session.remaining_seconds() <= 0.0:
		session.state = "completed"
		return true
	return false


static func end_unlimited_focus(session) -> bool:
	if session == null or not session.is_active() or not session.is_unlimited():
		return false
	session.state = "ended"
	return true


static func advance_relax(session, profile, delta: float) -> int:
	if session == null or profile == null or not session.is_active():
		return 0
	session.elapsed_seconds += maxf(0.0, delta)
	var amount := int(delta * 4.0)
	if amount <= 0:
		return 0
	var previous_hp := profile.hp
	profile.hp = clampi(profile.hp + amount, 0, profile.max_hp)
	var recovered := profile.hp - previous_hp
	session.hp_recovered += recovered
	return recovered
