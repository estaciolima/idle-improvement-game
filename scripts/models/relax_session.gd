class_name RelaxSession
extends RefCounted

const STATE_NOT_STARTED := "not_started"
const STATE_ACTIVE := "active"
const STATE_ENDED := "ended"

var state := STATE_NOT_STARTED
var elapsed_seconds := 0.0
var hp_recovered := 0


static func create():
	var session = load("res://scripts/models/relax_session.gd").new()
	session.state = STATE_ACTIVE
	return session


func is_active() -> bool:
	return state == STATE_ACTIVE


func end() -> void:
	state = STATE_ENDED


func to_summary() -> Dictionary:
	return {
		"type": "relax",
		"state": state,
		"elapsed_seconds": elapsed_seconds,
		"hp_recovered": hp_recovered,
	}
