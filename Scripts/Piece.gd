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
			for i in [val1, val2, val3]:
				if i == val3 and !can_val3:
					pass
				else:
					if indexes.find(i) <= hole_index:
						Global.points[i].hide()
					elif Global.pieces_in_holes[i].size() == 0:
						Global.points[i].show()
						can_val3 = true
					elif Global.pieces_in_holes[i].back().side == side:
						Global.points[i].show()
						can_val3 = true
			piece.select()
			get_viewport().set_input_as_handled()
		else:
			piece.unselect()
			Global.selected_piece = null
			for point in Global.points:
					point.hide()
