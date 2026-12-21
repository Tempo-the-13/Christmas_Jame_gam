extends VideoStreamPlayer

#https://docs.godotengine.org/en/stable/classes/class_videostreamplayer.html

func _ready() -> void:
	stream = load("res://Sprites/void_background.ogv")
	expand = true
	autoplay = true
	loop = true
	speed_scale = 0.75 #gif is lowk too fast
	size = get_viewport_rect().size * 4
	#0.75 kam aus meiner Arsch. hab eif herumgetrödelt und 2 ist ein bisschen zu viel 1 nicht genug
	position = Vector2(0-(get_viewport_rect().size.x*1.75), 0-(get_viewport_rect().size.y)*1.75)
	z_index = -1
	play()
