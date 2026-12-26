extends Node

@export var texture1_1: Texture2D
@export var texture1_2: Texture2D
@export var texture2_1: Texture2D
@export var texture2_2: Texture2D

@export var chosen_side: int

func _ready() -> void:
	Global.chosen_side = chosen_side
	for i in range(2):
		for j in range(15):
			var piece: Sprite2D = Sprite2D.new()
			Global.pieces[i].append(piece)
			piece.set_script(load("res://Scripts/Piece.gd"))
			piece.name = "Piece " + str(i) + "_" + str(j)
			if i == 0:
				piece.texture1 = texture1_1
				piece.texture2 = texture1_2
			else:
				piece.texture1 = texture2_1
				piece.texture2 = texture2_2
			if chosen_side == i:
				piece.side = 1
				piece.indexes.assign(Global.indexes[1])
			else:
				piece.side = 0
				piece.indexes.assign(Global.indexes[0])
			piece.hole_index = 0
			add_child(piece)
			set_piece_to_hole(piece, 0)	


func set_piece_to_hole(piece: Sprite2D, local_hole_index: int):
	if local_hole_index - piece.hole_index in Global.dice_val:
		Global.dice_val[Global.dice_val.find(local_hole_index - piece.hole_index)] = 0
		if Global.dice_val == [0, 0]:
			Global.side_curent_move = 1 - Global.side_curent_move
	else:
		Global.dice_val = [0, 0]
		Global.side_curent_move = 1 - Global.side_curent_move
	var old_index: int = piece.indexes[piece.hole_index]
	var new_index: int = piece.indexes[local_hole_index]
	var vector: Vector2 = Global.holes_coord[new_index]
	var add_y = -25 * Global.global_scale[1] if new_index < 12 else 25 * Global.global_scale[1]
	var add_vector:Vector2 = Vector2(0, add_y)
	Global.pieces_in_holes[old_index].erase(piece)
	if Global.pieces_in_holes[new_index] == []:
		piece.z_index = 1
	else:
		piece.z_index = Global.pieces_in_holes[new_index].back().z_index + 1
	piece.hole_index = piece.indexes.find(new_index)
	piece.global_position = vector + add_vector * Global.pieces_in_holes[new_index].size()
	Global.pieces_in_holes[new_index].append(piece)
