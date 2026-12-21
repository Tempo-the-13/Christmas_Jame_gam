extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func shift(dir):
	if dir == -1:
		var ice = load("res://Prefabs/objects/Ice.tscn")
		var new_ice = ice.instantiate()
		get_parent().add_child(new_ice)
		new_ice.global_position = global_position
		queue_free()
		return new_ice
	return self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
