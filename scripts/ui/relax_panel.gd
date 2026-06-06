extends PanelContainer

signal relax_requested
signal return_requested

@onready var recovery_label: Label = $Row/RecoveryLabel


func _ready() -> void:
	$Row/RelaxButton.pressed.connect(func(): relax_requested.emit())
	$Row/ReturnButton.pressed.connect(func(): return_requested.emit())


func set_relax_state(session) -> void:
	if session == null or not session.is_active():
		recovery_label.text = "Recovery: idle"
	else:
		recovery_label.text = "Recovery: +%d HP" % session.hp_recovered
