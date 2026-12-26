extends Sprite2D

var hole_index: int

func _ready() -> void:
	scale = Global.global_scale
	hide()

func _input(event) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var local = to_local(event.position)
		var rect = get_rect().grow_individual(
			20.0 / scale.x, 20.0 / scale.y,
			20.0 / scale.x, 20.0 / scale.y
			)
		if rect.has_point(local):
			if visible:
				Global.selected_piece.get_parent().set_piece_to_hole(Global.selected_piece, Global.selected_piece.indexes[hole_index])
				Global.selected_piece.unselect()
				Global.play_sound("Piece" + str(randi_range(1, 4)))
				for point in Global.points:
					point.hide()
				get_viewport().set_input_as_handled()
