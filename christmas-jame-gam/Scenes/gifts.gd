extends Node2D
signal change_level


@onready var objects = $"../Objects"
var SpawnPoints: Node2D

var pos ={
	
}
var area_filled = {
	
}
var id: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_level()
	pass # Replace with function body.
	
func load_level():
	for entry in pos.values():
		entry.queue_free()
	pos = {}
	area_filled = {}
	id = objects.get_level()
	SpawnPoints = objects.get_gift_areas()
	spawn_objects()

func spawn_objects(): #might be here to check for picking it up
	await get_tree().process_frame
	var children = SpawnPoints.get_children()
	for child in children:
		pos[(child.position - Vector2(128,128)) / 256] = child
	print("pos: ", pos)
	for value in pos.values():
		print("value: ", value)
		value.gift_entered.connect(gift_entered)
		value.gift_exited.connect(gift_exited)

func gift_entered(gift, area):
	print(gift,area)
	if area.get_color() == gift.get_parent().get_color():
		area_filled[area] = true
		print("same color")
	if pos.size() == area_filled.size() and id < objects.get_levels_amount():
		print("level over")
		id  += 1
		change_level.emit(id)

func gift_exited(gift, area):
	if area.get_color() == gift.get_parent().get_color():
		area_filled.erase(area)
		print("areas:",area_filled)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
