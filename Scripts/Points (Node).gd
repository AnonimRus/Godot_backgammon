extends Node

@export var texture: Texture2D

func _ready() -> void:
	for i in range(24):
		var point: Sprite2D = Sprite2D.new()
		Global.points.append(point)
		point.set_script(load("res://Scripts/Point.gd"))
		point.name = "Point " + str(i)
		point.texture = texture
		if i > 11:
			point.rotation = deg_to_rad(180)
		point.hole_index = 0
		add_child(point)
		set_point_to_hole(point, i)	


func set_point_to_hole(point: Sprite2D, hole_index: int):
	var vector: Vector2 = Global.holes_coord[hole_index]
	var add_y: int = -25 * Global.global_scale[1] if hole_index < 12 else 25 * Global.global_scale[1]
	var x: int = 90 * Global.global_scale[1] if Global.pieces_in_holes[hole_index].size() != 0 else 30 * Global.global_scale[1]
	var add_y_point: int = -x if hole_index < 12 else x
	var add_vector: Vector2 = Vector2(0, add_y)
	var add_vector_point: Vector2 = Vector2(0, add_y_point)
	point.global_position = vector + add_vector * Global.pieces_in_holes[hole_index].size() + add_vector_point
