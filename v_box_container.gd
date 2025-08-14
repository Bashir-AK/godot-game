extends VBoxContainer

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		visible = not visible
		print(visible)
		
	if visible:
		get_tree().paused = true
	else:
		get_tree().paused = false

		
func _on_continue_pressed() -> void:
	get_tree().paused = false
	visible = false

	
func _on_exit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()
