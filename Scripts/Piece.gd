extends Sprite2D

var side: int
var texture1: Texture2D
var texture2: Texture2D
var hole_index: int = 0
var indexes: Array[int]

func _ready() -> void:
	scale = Global.global_scale
	z_index = 1
	texture = texture1

func select() -> void:
	if Global.selected_piece == null:
		pass
	else:
		Global.selected_piece.unselect()
	Global.selected_piece = self
	texture = texture2
	
func unselect() -> void:
	texture = texture1
	

func _input(event) -> void:
	for point in Global.points:
		point.get_parent().set_point_to_hole(point, point.hole_index)
	if Global.side_curent_move != side:
		pass
	else:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			var piece = Global.pieces_in_holes[indexes[hole_index]].back()
			if get_rect().has_point(to_local(event.position)):
				var val1: int = indexes[hole_index + Global.dice_val[0]] \
								if hole_index + Global.dice_val[0] <= 23 \
								else 0
				var val2: int = indexes[hole_index + Global.dice_val[1]] \
								if hole_index + Global.dice_val[1] <= 23 \
								else 0
				var val3: int = indexes[hole_index + Global.dice_val[0] + Global.dice_val[1]] \
								if hole_index + Global.dice_val[0] + Global.dice_val[1] <= 23 \
								else 0
				var can_val3: bool = false
				for i in indexes:
					Global.points[i].hide()
				for i in [val1, val2]:
					if indexes.find(i) <= hole_index:
						Global.points[i].hide()
					elif Global.pieces_in_holes[i].size() == 0:
						Global.points[i].show()
						can_val3 = true
					elif Global.pieces_in_holes[i].back().side == side:
						Global.points[i].show()
						can_val3 = true
				if can_val3 and (val1 != 0 or val2 != 0):
					if indexes.find(val3) <= hole_index:
						Global.points[val3].hide()
					elif Global.pieces_in_holes[val3].size() == 0:
						Global.points[val3].show()
					elif Global.pieces_in_holes[val3].back().side == side:
						Global.points[val3].show()
				piece.select()
				get_viewport().set_input_as_handled()
			else:
				piece.unselect()
				Global.selected_piece = null
				for point in Global.points:
						point.hide()
