extends Node
@onready var player: Sprite2D = $Player
@onready var minerva: Sprite2D = $Minerva
@onready var nathan: Sprite2D = $Nathan
@onready var silas: Sprite2D = $Silas
@onready var foshi: Sprite2D = $FoShi
@onready var notif_label: Label = $NotifLabel
var outline_shader = preload("uid://cul3v12j41cah")
var name_list = ['minerva', 'nathan', 'silas', 'foshi', 'player']

func _ready() -> void:
	Dialogic.VAR.variable_changed.connect(_on_variable_changed)
	Dialogic.signal_event.connect(_on_dialogic_signal)
	_no_outline()

func _all_outline() -> void:
	player.material.set_shader_parameter("on_off", 1.0)
	minerva.material.set_shader_parameter("on_off", 1.0)
	nathan.material.set_shader_parameter("on_off", 1.0)
	silas.material.set_shader_parameter("on_off", 1.0)
	foshi.material.set_shader_parameter("on_off", 1.0)

func _no_outline() -> void:
	player.material.set_shader_parameter("on_off", 0.0)
	minerva.material.set_shader_parameter("on_off", 0.0)
	nathan.material.set_shader_parameter("on_off", 0.0)
	silas.material.set_shader_parameter("on_off", 0.0)
	foshi.material.set_shader_parameter("on_off", 0.0)

func _on_variable_changed(items: Dictionary):
	for char_name in name_list:
		if char_name in items['variable'] and 'outline' in items['variable']:
			_show_outline(char_name)
		else:
			_hide_outline(char_name)
		
		if char_name in items['variable'] and 'show' in items['variable']:
			_show_or_hide(char_name)

func _show_outline(char_name):
	if char_name == 'minerva':
		minerva.material.set_shader_parameter("on_off", 1.0)
	elif char_name == 'player':
		player.material.set_shader_parameter("on_off", 1.0)
	elif char_name == 'silas':
		silas.material.set_shader_parameter("on_off", 1.0)
	elif char_name == 'nathan':
		nathan.material.set_shader_parameter("on_off", 1.0)
	elif char_name == 'foshi':
		foshi.material.set_shader_parameter("on_off", 1.0)

func _hide_outline(char_name):
	if char_name == 'minerva':
		minerva.material.set_shader_parameter("on_off", 0.0)
	elif char_name == 'player':
		player.material.set_shader_parameter("on_off", 0.0)
	elif char_name == 'silas':
		silas.material.set_shader_parameter("on_off", 0.0)
	elif char_name == 'nathan':
		nathan.material.set_shader_parameter("on_off", 0.0)
	elif char_name == 'foshi':
		foshi.material.set_shader_parameter("on_off", 0.0)

func _show_or_hide(char_name):
	if char_name == 'minerva':
		minerva.visible = Dialogic.VAR.Minerva.show_minerva
	elif char_name == 'player':
		player.visible = Dialogic.VAR.show_player
	elif char_name == 'silas':
		silas.visible = Dialogic.VAR.Silas.show_silas
	elif char_name == 'nathan':
		nathan.visible = Dialogic.VAR.Nathan.show_nathan
	elif char_name == 'foshi':
		foshi.visible = Dialogic.VAR.FoShi.show_foshi

func _on_dialogic_signal(signal_arg: String):
	if signal_arg.length() == 4:
		var mem_code_int = int(signal_arg)
		var memory = GameManager.memory_log[mem_code_int]
		var description = memory.get_description()
		notif_label.text = "You can now learn " + description.to_lower()
		notif_label.visible = true
		$NotifLabel/LearnSFX.play()
		$NotifLabel/HideTimer.start()

func _on_hide_timer_timeout() -> void:
	notif_label.visible = false
