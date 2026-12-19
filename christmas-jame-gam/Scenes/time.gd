extends ColorRect

@onready var camera = $"../../CanvasLayer2/Camera2D"

signal warped_to_past
signal warped_to_present
signal warped_to_future

enum Age {Past, Present, Future}
var Params = {
	Age.Past: {
		"tint" :Vector3(0.5, 0.1, -0.1),
		"grain" : 0.05,
		"saturation": 0.5,
		},
	Age.Present: {
		"tint": Vector3.ZERO,
		"grain": 0.02,
		"saturation": 0.8,
		},
	Age.Future:{
		"tint": Vector3(-0.1, 0.05, 0.05),
		"grain": 0.0,
		"saturation": 1,
		} 
}

var age = Age.Present
var mat := material as ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mat.set_shader_parameter("tint", Params[age]["tint"])
	mat.set_shader_parameter("grain_amount", Params[age]["grain"])
	mat.set_shader_parameter("saturation", Params[age]["saturation"])
	set_process_unhandled_input(true)
	pass # Replace with function body.

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("warp_future"):
		change_time(1)
	elif event.is_action_pressed("warp_past"):
		change_time(-1)

func change_time(dir):
	var new_age = age + dir
	if new_age < Age.Past or new_age > Age.Future:
		return
	age = new_age
	mat.set_shader_parameter("tint", Params[age]["tint"])
	mat.set_shader_parameter("grain_amount", Params[age]["grain"])
	mat.set_shader_parameter("saturation", Params[age]["saturation"])
	match age: 
		Age.Past:
			emit_signal("warped_to_past")
		Age.Present:
			emit_signal("warped_to_present")
		Age.Future:
			emit_signal("warped_to_future")
	

#Should only happen on level change, need to implement level change logic first tho
func resize():
	var view_size = get_viewport_rect().size / camera.zoom
	size = view_size
	global_position = camera.get_screen_center_position() - view_size/2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	resize()
	pass
