extends Sprite2D

@export var MistletoeAmount : int = 8


func change_mistletoe(amount): #edge cases to note: if it's below 0 or over 8 ts will be bu-bu-buggin
	MistletoeAmount+=amount
	if MistletoeAmount <= 0:
		MistletoeAmount=0
		self.region_rect = Rect2(1536.0,256.0,256.0,256.0)
	elif MistletoeAmount > 0:
		if MistletoeAmount > 8:
			MistletoeAmount = 8
		self.region_rect = Rect2(abs(MistletoeAmount-8)*256.0,0.0,256.0,256.0)
		
	


#war eif für debuggen
'''
#==================
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_K:
			change_mistletoe(-1)
		else:
			change_mistletoe(1)
'''
