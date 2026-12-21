extends Sprite2D
@onready var accesibleSquares = $"../../CanvasLayer/PlayerAccesSquare"
@onready var camera = $"../Camera2D"
@onready var creates = $"../../CanvasLayer/Objects"
@onready var shader = $"../../CanvasLayer/ColorRect"

@export var input_left : String = "left"
@export var input_right : String = "right"
@export var input_up : String = "up"
@export var input_down : String = "down"
@export var pick_up : String = "pickup"

@export var Mistletoe : Sprite2D
var has_pickedup : bool
var held_object: Node2D

var playerPosition := Vector2i(0,0)
var level := 0
var moving := false

var direction #1=left, 2= up, 3= right, 4 = down

var cameraSettings = {
	# "level": [center of room, width of rooms (in tiles), zoom ] 
	"0" : [Vector2i(384,128), 6, Vector2(0.33, 0.33) ]
}

var regions = {
	Vector2i(1,0): Rect2(0,0,256,256), #Right
	Vector2i(-1,0): Rect2(256,0,256,256), #Left
	Vector2i(0,-1): Rect2(512,0,256,256), #Up
	Vector2i(0,1): Rect2(768,0,256,256), #Down
	}
var push = {
	Vector2i(1,0): Rect2(1024,0,256,256), #Right
	Vector2i(-1,0): Rect2(1280,0,256,256), #Left
	Vector2i(0,1): Rect2(1536,0,256,256), #Up
	Vector2i(0,-1): Rect2(1792,0,256,256), #Down
	}
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	has_pickedup = false
	camera.offset = cameraSettings["0"][0]
	camera.zoom = cameraSettings["0"][2]
	print(shader, " ", shader.get_script())
	direction = 3 #da er am Anfang rechts schaut
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("warp_future"):
		if shader.change_time(1):
			Mistletoe.change_mistletoe(-1)

	elif event.is_action_pressed("warp_past"):
		if shader.change_time(-1):
			Mistletoe.change_mistletoe(-1)
		
		
	if moving:
		return
	var dir := Vector2.ZERO
	if event.is_action_pressed("pick_up"):
		pickupobject()
		
	if event.is_action_pressed("left"):
		dir = Vector2(-1,0)
		direction = 1
	elif event.is_action_pressed("right"):
		dir = Vector2(1,0)
		direction = 3
	elif event.is_action_pressed("up"):
		dir = Vector2(0,-1)
		direction = 2
	elif event.is_action_pressed("down"):
		dir = Vector2(0,1)
		direction = 4
		
	if dir != Vector2.ZERO:
		region_rect = regions[Vector2i(dir)]
		var target_pos := Vector2(playerPosition) + dir
		if accesibleSquares.get_cell_source_id(target_pos - Vector2(1,1)) == -1:
			return
		if creates.has_cell(target_pos - Vector2(1,1)):
			print("create there")
			region_rect = push[Vector2i(dir)]
			await get_tree().create_timer(0.1).timeout
			if not creates.is_pushable(target_pos + dir):
				return
			creates.push(dir, target_pos) 
		 
		playerPosition = target_pos
		moving = true
		var tween := create_tween()
		tween.tween_property(self, "global_position", Vector2(playerPosition) * 256, 0.12)
		tween.finished.connect(stopped_moving)
		region_rect = regions[Vector2i(dir)]

func stopped_moving():
	moving = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
	
func pickupobject():
	# 1L,2U,3R,4D
	var target_cell := Vector2i(playerPosition)
	match direction:
		1:
			target_cell += Vector2i(-1,0)
		2:
			target_cell += Vector2i(0,-1)
		3:
			target_cell += Vector2i(1,0)
		4:
			target_cell += Vector2i(0,1)
	print("Direction: ", direction)
	print("Player position: ", playerPosition)
	print("Target cell: ", target_cell)
	print("Object exists: ", creates.has_cell(target_cell))
	print("Currently carrying: ", has_pickedup)

	# PICK UP
	if not has_pickedup:
		var object_cell = Vector2(target_cell) - Vector2.ONE
		if not creates.has_cell(object_cell):
			return

		held_object = creates.pickup(object_cell)
		if held_object == null:
			return
			
		held_object.set_meta("original_scale", held_object.scale)
		held_object.reparent(self, true)
		held_object.scale *= 0.5
		held_object.position = Vector2(0, -180)
		has_pickedup = true

	# PLACE DOWN
	else:
		var object_cell = Vector2(target_cell) - Vector2.ONE
		if not creates.can_place(object_cell):
			return
			
		creates.place(held_object, object_cell)
		held_object = null
		has_pickedup = false
