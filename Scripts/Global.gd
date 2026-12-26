extends Node

# 25 для Point (пока прикидочно)

var global_scale: Vector2
var board_coord: Vector2 = Vector2(1050, 538)
var die1_coord: Vector2 = Vector2(2014, 105)
var die2_coord: Vector2 = Vector2(2198, 105)
var button_coord: Vector2 = Vector2(2107, 300)

var dice_val: Array[int] = [0, 0]

@onready var sfx_player: AudioStreamPlayer
var sound_cache: Dictionary = {}


var holes_coord: Array[Vector2] = [
	Vector2(286, 946), Vector2(411, 946), Vector2(546, 946), Vector2(671, 946), Vector2(802, 946), Vector2(934, 946),
	Vector2(1169, 946), Vector2(1294, 946), Vector2(1427, 946), Vector2(1555, 946), Vector2(1687, 946), Vector2(1817, 946),
	Vector2(1817, 126), Vector2(1687, 126), Vector2(1555, 126), Vector2(1427, 126), Vector2(1294, 126), Vector2(1169, 126), 
	Vector2(934, 126), Vector2(802, 126), Vector2(671, 126), Vector2(546, 126), Vector2(411, 126), Vector2(286, 126)
]

var indexes: Array[Array] = [[
		0, 1, 2, 3, 4, 5,
		6, 7, 8, 9, 10, 11,
		12, 13, 14, 15, 16, 17,
		18, 19, 20, 21, 22, 23
	],
	[
		12, 13, 14, 15, 16, 17,
		18, 19, 20, 21, 22, 23,
		0, 1, 2, 3, 4, 5,
		6, 7, 8, 9, 10, 11
	]
]

var pieces: Array[Array] = []
var pieces_in_holes: Array[Array] = []
var selected_piece: Sprite2D

var points: Array[Sprite2D] = []

var side_curent_move: int = 0
var side_1_moved_head: bool = false
var side_2_moved_head: bool = false
var chosen_side: int = 0


func _ready() -> void:
	sound_cache["Dice"] = preload("res://Sounds/Dice.mp3")
	sound_cache["Piece1"] = preload("res://Sounds/Piece1.mp3")
	sound_cache["Piece2"] = preload("res://Sounds/Piece2.mp3")
	sound_cache["Piece3"] = preload("res://Sounds/Piece3.mp3")
	sound_cache["Piece4"] = preload("res://Sounds/Piece4.mp3")
	pieces_in_holes.resize(24)
	pieces.resize(2)
	for i in range(2): pieces[i] = []
	for i in range(24): pieces_in_holes[i] = []
	
	var screen_size = get_viewport().get_visible_rect().size
	global_scale = Vector2(screen_size[0]/2400, screen_size[1]/1080)
	
	board_coord *= global_scale
	for i in holes_coord.size():
		holes_coord[i] *= global_scale
	die1_coord *= global_scale
	die2_coord *= global_scale
	button_coord *= global_scale

func play_sound(sound: String):
	if sound_cache.has(sound):
		sfx_player.stream = sound_cache[sound]
		sfx_player.play()
		
func roll_dice():
	dice_val[0] = randi_range(1, 6)
	dice_val[1] = randi_range(1, 6)

func clear_dice():
	dice_val = [0, 0]
