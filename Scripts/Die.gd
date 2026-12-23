extends Sprite2D

var dice_textures: Array[Texture2D] = []

func _ready() -> void:
	scale = Global.global_scale
	texture = dice_textures[0]

func roll(value: int) -> void:
	texture = dice_textures[value]
