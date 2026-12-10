extends Node2D
var journal_button_path: Resource = preload("res://scenes/journal_button.tscn") 
@onready var LeftPage = $LeftPage
@onready var RightPage = $RightPage
@onready var learnt_label: Label = $CanvasLayer/LearntLabel
@onready var learnt_label_timer: Timer = $CanvasLayer/LearntLabel/Timer
@onready var num_learnable_label: Label = $CanvasLayer/NumLearnableLabel
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
var num_learnable = 0
signal all_memories_learnt

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#GameManager.test_journal()
	$CanvasLayer/ColorRect/AnimationPlayer.play("fade_out")
	if GameManager.learnt_mem_codes_today.size() <= 5:
		for key in GameManager.learnt_mem_codes_today:
			create_journal_button(key)
	else:
		for i in range(5):
			create_journal_button(GameManager.learnt_mem_codes_today[i])
		for i in range(5, GameManager.learnt_mem_codes_today.size()):
			create_journal_button(GameManager.learnt_mem_codes_today[i], "right")
	# THIS IS THE MEMORIES LEARNT, NEED TO DESIGN & FIX SOMETIME
	num_learnable = int(GameManager.learnt_mem_codes_today.size() / 2 + 1) 
	if GameManager.learnt_mem_codes_today == []:
		num_learnable = 0
		learnt_label.visible = true
		learnt_label.text = "You have no memories to learn right now..."
		learnt_label_timer.start()
	_update_memories_to_learn_label()

func create_journal_button(memory_code: int, side: String = "left"):
	# Purpose:
	# Creates a journal button for the memory code passed in
	# Params:
	# memory_code - A valid memory code (int)
	# Returns:
	# None
	var journal_button:Control = journal_button_path.instantiate()
	print(journal_button.theme)
	journal_button.memory_code = memory_code
	journal_button.pressed.connect(on_journal_button_pressed)
	if side == "left":
		LeftPage.add_child(journal_button)
	else:
		RightPage.add_child(journal_button)

func on_journal_button_pressed(memory_code: int):
	# Purpose:
	# Logs the memory when a journal is pressed, and updates the dialogic variable associated with that memory
	# Params:
	# memory_code - A valid memory code (int)
	# Returns:
	# None
	var _learnt_memory = GameManager.memory_log[memory_code]
	if num_learnable != 0:
		num_learnable -= 1
		_update_memories_to_learn_label()
		display_learnt_info(memory_code)
		GameManager.update_dialogic(memory_code)
		GameManager._set_memory_learnt(memory_code, true)

func display_learnt_info(memory_code: int):
	# Purpose:
	# Change the label to display the memory learnt, and start the timer to hide it after a few seconds
	# Params:
	# memory_code - A valid memory code (int)
	# Returns:
	# None
	var learnt_mem_instance = GameManager.memory_log[memory_code]
	GameManager.update_dialogic(memory_code)
	learnt_label.visible = true
	learnt_label.text = "You have learnt " + learnt_mem_instance.get_description().to_lower() + ": " + learnt_mem_instance.get_value()
	audio.play()
	learnt_label_timer.start()

func _on_label_timer_timeout() -> void:
	# Purpose:
	# Hide the label after a few seconds, and check if all memories have been learnt
	# Params:
	# None
	# Returns:
	# None
	learnt_label.visible = false
	if num_learnable == 0:
		GameManager.learnt_mem_codes_today.clear()
		$CanvasLayer/ColorRect/AnimationPlayer.play("fade_in")
		await get_tree().create_timer(1).timeout
		emit_signal("all_memories_learnt")

func _update_memories_to_learn_label():
	# Purpose:
	# Update the label to display the number of memories left to learn
	# Params:
	# None
	# Returns:
	# None
	num_learnable_label.text = "Memories left to learn: " + str(num_learnable)
