extends TextureRect

@export var MistletoeAmount : int = 8

var atlas: AtlasTexture

func _ready() -> void:
	atlas = texture.duplicate()
	texture = atlas

func change_mistletoe(amount):
	MistletoeAmount+=amount
	if MistletoeAmount <= 0:
		MistletoeAmount=0
		atlas.region = Rect2(1536.0,256.0,256.0,256.0)
	elif MistletoeAmount > 0:
		if MistletoeAmount > 8:
			MistletoeAmount = 8
		atlas.region = Rect2(abs(MistletoeAmount-7)*256.0,0.0,256.0,256.0)
