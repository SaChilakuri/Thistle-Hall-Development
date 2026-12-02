extends Node
@onready var player: Sprite2D = $Player
@onready var minerva: Sprite2D = $Minerva
@onready var nathan: Sprite2D = $Nathan
@onready var silas: Sprite2D = $Silas
@onready var fo_shi: Sprite2D = $FoShi
var outline_shader = preload("uid://cul3v12j41cah")

func _ready() -> void:
	_no_outline()

func _all_outline() -> void:
	player.material.set_shader_parameter("on_off", 1.0)
	minerva.material.set_shader_parameter("on_off", 1.0)
	nathan.material.set_shader_parameter("on_off", 1.0)
	silas.material.set_shader_parameter("on_off", 1.0)
	fo_shi.material.set_shader_parameter("on_off", 1.0)

func _no_outline() -> void:
	player.material.set_shader_parameter("on_off", 0.0)
	minerva.material.set_shader_parameter("on_off", 0.0)
	nathan.material.set_shader_parameter("on_off", 0.0)
	silas.material.set_shader_parameter("on_off", 0.0)
	fo_shi.material.set_shader_parameter("on_off", 0.0)
