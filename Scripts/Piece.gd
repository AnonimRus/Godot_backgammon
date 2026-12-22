extends Sprite2D

var side: int
var texture1: Texture2D
var texture2: Texture2D
var hole_index: int = 0
var indexes: Array[int]

func _ready() -> void:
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
		if get_rect().has_point(to_local(event.position)):
			var piece = Global.pieces_in_holes[indexes[hole_index]].back()
			piece.select()
			get_viewport().set_input_as_handled()
