extends Node2D
@onready var accesibleTiles = $"../PlayerAccesSquare"
@onready var SpawnPoints = $"../ObjectSpawnPoint"

var Spawns := {
	"Creates": preload("res://Prefabs/Create.tscn"),
	"Water": preload("res://Prefabs/Water.tscn"),
	"Ice": preload("res://Prefabs/Ice.tscn"),
	"Snow": preload("res://Prefabs/Snow.tscn"),
}

var objects := {} 

func _ready() -> void:
	spawn_objects()


func spawn_objects():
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
	for key in objects:
		objects[key] = objects[key].shift(dir)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
