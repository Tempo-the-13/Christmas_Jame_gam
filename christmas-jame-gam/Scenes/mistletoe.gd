extends Sprite2D

@export var MistletoeAmount : int = 8


func change_mistletoe(amount):
	MistletoeAmount+=amount
	if MistletoeAmount <= 0:
		MistletoeAmount=0
		self.region_rect = Rect2(1536.0,256.0,256.0,256.0)
	elif MistletoeAmount > 0:
		if MistletoeAmount > 8:
			MistletoeAmount = 8
		self.region_rect = Rect2(abs(MistletoeAmount-7)*256.0,0.0,256.0,256.0)
