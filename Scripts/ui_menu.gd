extends Control

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")


func _on_help_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI_Help.tscn")


func _on_quit_button_pressed() -> void:
	# Bring up "Are you sure dialog box"
	pass
