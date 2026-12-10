extends Node2D

var button_type = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GameManager.end_game:
		DearFriendOfMine.play()
	else:
		TitleMusic.play()
	$ColorRect.show()
	$ColorRect/AnimationPlayer.play("fade_out")

func _on_credits_pressed() -> void:
	button_type = "credits"
	$ColorRect.show()
	$ColorRect/fade_timer.start()
	$ColorRect/AnimationPlayer.play("fade_in")


func _on_quit_pressed() -> void:
	button_type = "quit"
	$ColorRect.show()
	$ColorRect/fade_timer.start()
	$ColorRect/AnimationPlayer.play("fade_in")


func _on_start_pressed() -> void:
	button_type = "start"
	TitleMusic.stop()
	$AudioStreamPlayer2D.play()
	$ColorRect.show()
	$ColorRect/fade_timer.start()
	$ColorRect/AnimationPlayer.play("fade_in")




func _on_fade_timer_timeout() -> void:
	if button_type == "credits":
		get_tree().change_scene_to_file("res://scenes/Credits.tscn")
	elif button_type == "quit":
		get_tree().quit()
	elif button_type == "start":
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_file("res://scenes/main.tscn")
