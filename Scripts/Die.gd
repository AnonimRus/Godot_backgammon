extends Sprite2D

var die_num: int
var dice_textures: Array[Texture2D] = []

func _ready() -> void:
	scale = Global.global_scale
	texture = dice_textures[0]

func roll(value: int) -> void:
	texture = dice_textures[value]

func _process(delta: float) -> void:
	roll(Global.dice_val[die_num])
