extends PanelContainer

const FocusSessionClass = preload("res://scripts/models/focus_session.gd")

signal focus_requested(mode)
signal end_requested

@onready var end_button: Button = $Row/EndButton
@onready var timer_label: Label = $Row/TimerLabel


func _ready() -> void:
	$Row/Focus25Button.pressed.connect(func(): focus_requested.emit(FocusSessionClass.MODE_25))
	$Row/Focus40Button.pressed.connect(func(): focus_requested.emit(FocusSessionClass.MODE_40))
	$Row/Focus60Button.pressed.connect(func(): focus_requested.emit(FocusSessionClass.MODE_60))
	$Row/UnlimitedButton.pressed.connect(func(): focus_requested.emit(FocusSessionClass.MODE_UNLIMITED))
	end_button.pressed.connect(func(): end_requested.emit())


func set_focus_active(session) -> void:
	var active := session != null and session.is_active()
	end_button.disabled = not active or not session.is_unlimited()
	if session == null:
		timer_label.text = "Timer: --:--"
	elif session.is_unlimited():
		timer_label.text = "Timer: %s" % _format_seconds(session.elapsed_seconds)
	else:
		timer_label.text = "Timer: %s" % _format_seconds(session.remaining_seconds())


func _format_seconds(total_seconds: float) -> String:
	var rounded := int(maxf(0.0, total_seconds))
	var minutes := rounded / 60
	var seconds := rounded % 60
	return "%02d:%02d" % [minutes, seconds]
