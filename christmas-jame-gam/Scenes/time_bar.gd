extends Sprite2D

@export var BottomMargin : float = 20.0

func _ready() -> void:
	self.region_rect = Rect2(256.0,256.0,256.0,1280.0)

	get_viewport().size_changed.connect(update_position)
	update_position()


func update_position() -> void:
	var screen_size = get_viewport_rect().size
	position = Vector2(screen_size.x / 2, screen_size.y - BottomMargin - (region_rect.size.y * scale.y / 2))
