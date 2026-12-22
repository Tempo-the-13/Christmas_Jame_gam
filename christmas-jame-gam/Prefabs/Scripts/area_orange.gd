extends Node2D

signal gift_entered
signal gift_exited

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Area2D.area_entered.connect(_on_area_entered)
	$Area2D.area_exited.connect(_on_area_exited)	
	pass # Replace with function body.

func _on_area_entered(body):
	print(body)
	gift_entered.emit(body, self)

func _on_area_exited(body):
	gift_exited.emit(body, self)
	
func get_color():
	return "orange"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
