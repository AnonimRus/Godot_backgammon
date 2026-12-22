extends Node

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

var curent_move: int = 0
var chosen_side: int = 0

func _ready() -> void:
	pieces_in_holes.resize(24)
	pieces.resize(2)
	for i in range(2): pieces[i] = []
	for i in range(24): pieces_in_holes[i] = []
