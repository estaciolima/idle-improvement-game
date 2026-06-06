class_name FocusSession
extends RefCounted

const MODE_25 := "focus_25"
const MODE_40 := "focus_40"
const MODE_60 := "focus_60"
const MODE_UNLIMITED := "focus_unlimited"

const STATE_NOT_STARTED := "not_started"
const STATE_ACTIVE := "active"
const STATE_COMPLETED := "completed"
const STATE_ENDED := "ended"

var mode := MODE_25
var state := STATE_NOT_STARTED
var duration_seconds := 1500.0
var elapsed_seconds := 0.0
var experience_earned := 0
var enemies_defeated := 0


static func create(new_mode: String):
	var session = load("res://scripts/models/focus_session.gd").new()
	session.mode = new_mode
	session.duration_seconds = duration_for_mode(new_mode)
	session.state = STATE_ACTIVE
	return session


static func duration_for_mode(new_mode: String):
	match new_mode:
		MODE_25:
			return 1500.0
		MODE_40:
			return 2400.0
		MODE_60:
			return 3600.0
		MODE_UNLIMITED:
			return null
		_:
			return 1500.0


func is_unlimited() -> bool:
	return mode == MODE_UNLIMITED


func remaining_seconds() -> float:
	if is_unlimited():
		return 0.0
	return maxf(0.0, duration_seconds - elapsed_seconds)


func is_active() -> bool:
	return state == STATE_ACTIVE


func to_summary() -> Dictionary:
	return {
		"type": "focus",
		"mode": mode,
		"state": state,
		"elapsed_seconds": elapsed_seconds,
		"experience_earned": experience_earned,
		"enemies_defeated": enemies_defeated,
	}
