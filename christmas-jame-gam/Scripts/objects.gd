extends Node2D

@onready var gifts = $"../Gifts"
@onready var player = $"../../CanvasLayer2/Player"

const levels = {
	1: preload("res://levels/level1.tscn"),
	2: preload("res://levels/level2.tscn"),
}

var objects := {} 
var levelID = 1
var accesibleTiles: TileMapLayer
var SpawnPoints: TileMapLayer 
var GiftAreas: TileMapLayer

func _ready() -> void:
	gifts.change_level.connect(set_level)
	load_level()

func get_level():
	return levelID

func set_level(new_levelID):
	levelID = new_levelID
	load_level()
	player.set_level()
	player.load_level()
	gifts.load_level()

func get_acces_tiles():
	return accesibleTiles
	
func get_gift_areas():
	return GiftAreas

func get_levels_amount():
	return levels.size()

func load_level():
	for child in get_children():
		child.queue_free()
	objects = {}
	
	var level = levels[levelID].instantiate()
	add_child(level)
	SpawnPoints = level.get_node("ObjectSpawnPoint")
	accesibleTiles = level.get_node("PlayerAccesSquare")
	GiftAreas = level.get_node("GiftAreas")
	spawn_objects()


func spawn_objects(): #might be here to check for picking it up
	await get_tree().process_frame
	var children = SpawnPoints.get_children()
	for child in children:
		objects[(child.position - Vector2(128,128)) / 256] = child
	print(objects)

func has_cell(cell):
	print("f")
	print(cell)
	print(objects)
	return objects.has(cell)

func is_pushable(target_cell):
	if	accesibleTiles.get_cell_source_id(target_cell - Vector2(1.0,1.0)) != -1 and not objects.has(target_cell- Vector2.ONE):
		return true

func push(dir, target_pos):
	var crate = objects[target_pos - Vector2(1,1)]
	var new_pos = target_pos + dir

	objects.erase(target_pos - Vector2.ONE)
	objects[new_pos - Vector2.ONE] = crate

	var tween := create_tween()
	tween.tween_property(crate, "global_position", Vector2(new_pos) * 256, 0.12)
	
func shift(dir):
	print(objects)
	for key in objects:
		objects[key] = objects[key].shift(dir)



func pickup(cell):
	if not objects.has(cell):
		return null
	var object = objects[cell]
	objects.erase(cell)
	return object


func can_place(cell):
	if accesibleTiles.get_cell_source_id(cell) == -1:
		return false
	if objects.has(cell):
		return false
	return true


func place(object, cell):
	objects[cell] = object
	object.reparent(self)
	object.scale = object.get_meta("original_scale")
	object.global_position = (cell + Vector2.ONE) * 256




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
