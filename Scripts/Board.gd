extends Sprite2D

@export var sfx_player: AudioStreamPlayer

func _ready() -> void:
	scale = Global.global_scale
	global_position = Global.board_coord
	Global.sfx_player = sfx_player
