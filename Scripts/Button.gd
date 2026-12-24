extends Sprite2D

var button_texture: Texture2D

func _ready() -> void:
	scale = Global.global_scale
	texture = button_texture


func _input(event) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if get_rect().has_point(to_local(event.position)):
			Global.roll_dice()
			Global.play_sound("Dice")
			get_parent().dice[0].roll(Global.dice_val[0])
			get_parent().dice[1].roll(Global.dice_val[1])
			get_viewport().set_input_as_handled()
			#Global.dice_val = [0, 0]
