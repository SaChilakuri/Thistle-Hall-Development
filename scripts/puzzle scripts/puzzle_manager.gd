extends Node2D

const PUZZLE_SCENE = preload("uid://bpychkfoh1utj")
@onready var timer: Timer = $Timer
@onready var timer_label: Label = $timer_label
@onready var count_label: Label = $count_label
@onready var tutorial: CanvasLayer = $Tutorial
signal puzzles_solved
signal puzzles_failed
var total_puzzles = 5
var num_puzzles = 1
var time = 120
var new_puzzle
var tutorial_puzzle = GameManager.tutorial_puzzle
var puzzle_switch = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Fade/ColorRect/AnimationPlayer.play("fade_out")
	# Start the timer and create the first puzzle
	timer_label.visible = false
	count_label.visible = false
	if tutorial_puzzle:
		tutorial.visible = true
	else:
		puzzle_switch = false
		_next_puzzle()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("click") and puzzle_switch:
			tutorial.visible = false
			puzzle_switch = false
			_next_puzzle()
	elif not puzzle_switch:
		timer_label.text = "Time Remaining: " + str(time)
		count_label.text = "Puzzles: " + str(num_puzzles) + "/" + str(total_puzzles)

		# If player jumps, remove 5 seconds from the timer
		if Input.is_action_just_pressed("click") and time >= 6:
			time -= 6

func _next_puzzle():
	# Purpose:
	# Create a new puzzle and add it to the scene tree, and connect the puzzle_complete signal to the _on_puzzle_complete function
	# Params:
	# None
	# Returns:
	# None
	timer_label.visible = true
	count_label.visible = true
	if num_puzzles < total_puzzles + 1:
		new_puzzle = PUZZLE_SCENE.instantiate()
		new_puzzle.connect("puzzle_complete", _on_puzzle_complete)
		new_puzzle.position = Vector2(576, 392)
		add_child(new_puzzle)

func _on_puzzle_complete():
	# Purpose:
	# Remove the puzzle from the scene tree, and check if there are any puzzles left to
	# complete. If there are no puzzles left, emit the puzzles_solved signal, otherwise, create a new puzzle.
	# Params:
	# None
	# Returns:
	# None
	print(num_puzzles)
	print(total_puzzles)
	if num_puzzles > total_puzzles - 1:
		timer.stop()
		$Curious.play()
		if tutorial_puzzle:
			tutorial_puzzle = false
		print(tutorial_puzzle)
		display_message("Puzzles solved!")
		await get_tree().create_timer(3).timeout
		$Fade/ColorRect/AnimationPlayer.play("fade_in")
		await get_tree().create_timer(1.5).timeout
		emit_signal("puzzles_solved")
		Dialogic.VAR.set_variable("Timeline_Managment.journal_reminder_success",true)
		timer_label.visible = false
		count_label.visible = false
		queue_free()
	else:
		num_puzzles += 1
		_next_puzzle.call_deferred()
	
func _on_timer_timeout() -> void:
	# Purpose:
	# This is just a pseudo timer, since the timer node itself doesn't let you subtract time.
	# Params:
	# None
	# Returns:
	# None
	if time > 0:
		time -= 1
	else:
		display_message("Puzzles failed...")
		await get_tree().create_timer(3).timeout
		$Fade/ColorRect/AnimationPlayer.play("fade_in")
		await get_tree().create_timer(1.5).timeout
		emit_signal("puzzles_failed")
		Dialogic.VAR.set_variable("Timeline_Managment.journal_reminder_success",false)
		queue_free()

func display_message(message: String) -> void:
	# Purpose:
	# Display a message on the screen for a few seconds, then hide it again.
	# Params:
	# message - The message to display (String)
	# Returns:
	# None
	var message_label: Label = $message_label
	message_label.text = message
	message_label.visible = true
	await get_tree().create_timer(3).timeout
	message_label.visible = false
