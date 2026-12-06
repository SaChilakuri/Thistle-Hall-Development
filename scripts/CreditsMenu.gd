extends Node2D

func _ready() -> void:
	print('fade out')
	$ColorRect.show()
	$ColorRect/AnimationPlayer.play("fade_out")

func _on_back_pressed() -> void:
	print('fade in')
	$ColorRect.show()
	$ColorRect/fade_timer.start()
	$ColorRect/AnimationPlayer.play("fade_in")




func _on_fade_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/StartMenu.tscn")
