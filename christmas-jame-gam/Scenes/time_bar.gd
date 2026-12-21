extends TextureRect

@export var BottomMargin : float = 5.0

func _ready() -> void:
	'''
	var screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2, screen_size.y - BottomMargin - (region_rect.size.y * scale.y / 2))
	'''
	#self.region_enabled = true
	#self.region_rect = Rect2(256.0, 256.0, 256.0, 1280.0)
	#update_position()

'''
func update_position() -> void:
	var screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2, screen_size.y - BottomMargin - (region_rect.size.y * scale.y / 2))
'''
