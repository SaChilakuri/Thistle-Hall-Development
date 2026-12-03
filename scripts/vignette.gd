extends ColorRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = Dialogic.VAR.vig_enabled
	Dialogic.VAR.variable_changed.connect(_on_variable_changed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_variable_changed(_info: Dictionary):
	visible = Dialogic.VAR.vig_enabled
