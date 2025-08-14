extends Area2D




func _on_body_entered(body: Node2D) -> void:
	print("bitch")
	get_tree().change_scene_to_file("res://main_menu.tscn")
