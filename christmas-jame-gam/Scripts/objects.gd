extends Node2D
@onready var accesibleTiles = $"../PlayerAccesSquare"
@onready var CreatesSpawnPoints = $"../CreatesSpawnPoint"
var create_template = preload("res://Prefabs/Create.tscn")

var creates_pos = {
	
} #vector2 in tiles -> which create
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_creates()
	pass # Replace with function body.

func load_creates():
	for create in CreatesSpawnPoints.get_used_cells():
		var new_create = create_template.instantiate()
		new_create.global_position = CreatesSpawnPoints.to_global(CreatesSpawnPoints.map_to_local(create))
		add_child(new_create)
		creates_pos[create] = new_create
		
func has_cell(cell):
	print("f")
	print(cell)
	print(creates_pos)
	return creates_pos.has(Vector2i(cell))

func is_pushable(target_cell):
	if	accesibleTiles.get_cell_source_id(target_cell - Vector2i(1,1)) != -1 and not creates_pos.has(target_cell- Vector2i.ONE):
		return true

func push(dir: Vector2i, target_pos: Vector2i):
	var crate = creates_pos[target_pos - Vector2i(1,1)]
	var new_pos := target_pos + dir

	creates_pos.erase(target_pos - Vector2i.ONE)
	creates_pos[new_pos - Vector2i.ONE] = crate

	var tween := create_tween()
	tween.tween_property(crate, "global_position", Vector2(new_pos) * 256, 0.12)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
