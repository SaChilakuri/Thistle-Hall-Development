extends Control
var memory_code = -1
@onready var button_ref: Button = $button
signal pressed(memory_code)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if memory_code != -1:
		var new_memory = GameManager.memory_log[memory_code]
		button_ref.text = new_memory.description

func _on_button_pressed():
	pressed.emit(memory_code)
	button_ref.disabled = true
