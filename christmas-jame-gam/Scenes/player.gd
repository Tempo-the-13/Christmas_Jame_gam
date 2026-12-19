extends Sprite2D
@onready var accesibleSquares = $"../PlayerAccesSquare"

@export var input_left : String = "left"
@export var input_right : String = "right"
@export var input_up : String = "up"
@export var input_down : String = "down"

var dir := Vector2()
var playerPosition := Vector2(0,0)

var regions = {
	"right" = Rect2(0,0,256,256),
	"left" = Rect2(256,0,256,256),
	"up" = Rect2(512,0,256,256),
	"down" = Rect2(768,0,256,256)
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func move():
	if Input.is_action_just_pressed("left"):
		dir = Vector2(-1,0)
		region_rect = regions["left"]
	if Input.is_action_just_pressed("right"):
		dir = Vector2(1,0)
		region_rect = regions["right"]
	if Input.is_action_just_pressed("up"):
		dir = Vector2(0,-1)
		region_rect = regions["up"]
	if Input.is_action_just_pressed("down"):
		dir = Vector2(0,1)
		region_rect = regions["down"]
	playerPosition += dir
	if accesibleSquares.get_cell_source_id(playerPosition - Vector2(1,1)) != -1:
		global_position = playerPosition * 256
	else: 
		playerPosition -= dir
	dir = Vector2(0,0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	move()
	pass
