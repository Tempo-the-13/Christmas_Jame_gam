extends ColorRect

@onready var camera = $"../../CanvasLayer2/Camera2D"
@onready var objects = $"../Objects"

@export var TimeArrows : TextureRect

signal warped_to_past
signal warped_to_present
signal warped_to_future

enum Age {Past, Present, Future}
var Params = {
	Age.Past: {
		"tint" :Vector3(0.5, 0.1, -0.1),
		"grain" : 0.05,
		"saturation": 0.6,
		"darken": 0.4,
		},
	Age.Present: {
		"tint": Vector3.ZERO,
		"grain": 0.02,
		"saturation": 0.8,
		"darken": 0.1,
		},
	Age.Future:{
		"tint": Vector3(-0.1, 0.05, 0.05),
		"grain": 0.0,
		"saturation": 1,
		"darken": 0,
		} 
}

var age = Age.Present
var mat := material as ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_shader()
	set_process_unhandled_input(true)
	
	#eif für die time_arrows:
	warped_to_past.connect(TimeArrows.go_to_past)
	warped_to_present.connect(TimeArrows.go_to_present)
	warped_to_future.connect(TimeArrows.go_to_future)
	emit_signal("warped_to_present")


func apply_shader():
	mat.set_shader_parameter("tint", Params[age]["tint"])
	mat.set_shader_parameter("grain_amount", Params[age]["grain"])
	mat.set_shader_parameter("saturation", Params[age]["saturation"])
	mat.set_shader_parameter("darken", Params[age]["darken"])

func change_time(dir) -> bool:
	var new_age = age + dir

	if new_age < Age.Past or new_age > Age.Future:
		return false

	objects.shift(dir)
	age = new_age
	apply_shader()

	match age:
		Age.Past:
			emit_signal("warped_to_past")
		Age.Present:
			emit_signal("warped_to_present")
		Age.Future:
			emit_signal("warped_to_future")

	return true
	

#Should only happen on level change, need to implement level change logic first tho
func resize():
	var view_size = get_viewport_rect().size / camera.zoom
	size = view_size
	global_position = camera.get_screen_center_position() - view_size/2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	resize()
	pass
