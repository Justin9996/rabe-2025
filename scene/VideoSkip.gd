extends MyButton

signal skip

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and visible==true:
		_on_pressed()
		emit_signal("skip")
