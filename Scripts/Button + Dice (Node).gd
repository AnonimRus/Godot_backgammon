extends Node

var dice_coord = [Global.die1_coord, Global.die2_coord]
var button_coord: Vector2 = Global.button_coord
var dice: Array[Sprite2D] = []
var button: Sprite2D

@export var dice_textures: Array[Texture2D] = []
@export var button_texture: Texture2D

func _ready() -> void:
	for i in range(2):
		var die = Sprite2D.new()
		die.name = "Die" + str(i)
		die.set_script(load("res://Scripts/Die.gd"))
		die.global_position = dice_coord[i]
		die.dice_textures = dice_textures
		die.die_num = i
		dice.append(die)
		add_child(die)
		
	button = Sprite2D.new()
	button.name = "Button"
	button.set_script(load("res://Scripts/Button.gd"))
	button.global_position = button_coord
	button.button_texture = button_texture
	add_child(button)
