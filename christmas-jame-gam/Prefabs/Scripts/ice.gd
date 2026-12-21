extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func shift(dir):
	var water = load("res://Prefabs/objects/Water.tscn")
	if dir == 1:
		var new_water = water.instantiate()
		get_parent().add_child(new_water)
		new_water.global_position = global_position
		queue_free()
		return new_water
	return self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
