extends Node
@onready var player: Sprite2D = $Player
@onready var minerva: Sprite2D = $Minerva
@onready var nathan: Sprite2D = $Nathan
@onready var silas: Sprite2D = $Silas
@onready var foshi: Sprite2D = $FoShi
var outline_shader = preload("uid://cul3v12j41cah")
var name_list = ['minerva', 'nathan', 'silas', 'foshi', 'player']

func _ready() -> void:
	Dialogic.VAR.variable_changed.connect(_on_variable_changed)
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
		if char_name in items['variable']:
			_show_outline(char_name)
		else:
			_hide_outline(char_name)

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
