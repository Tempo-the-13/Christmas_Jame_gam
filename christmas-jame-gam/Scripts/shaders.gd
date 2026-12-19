extends CanvasGroup
signal warped_to_past
signal warped_to_present
signal warped_to_future
var colors = {
	"past": Vector3(0.5,0.3,0.3),
	"present": Vector3(0.1,0.2,0.2),
	"future": Vector3(0.1,0.5,0.5)
}
var time = "present"
var mat := material as ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mat.set_shader_parameter("tint", colors["present"])
	pass # Replace with function body.

func warp_future():
	match time:
		"present":
			mat.set_shader_parameter("tint",colors["future"])
			time = "future"
			emit_signal("warped_to_future")
		"past":
			mat.set_shader_parameter("tint",colors["present"])
			time = "present"
			emit_signal("warped_to_present")
		"future":
			pass
			
func warp_past():
	match time:
		"present":
			mat.set_shader_parameter("tint",colors["past"])
			time = "past"
			emit_signal("warped_to_past")
		"future":
			mat.set_shader_parameter("tint",colors["present"])
			time = "present"
			emit_signal("warped_to_present")
		"past":
			pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("warp_future"):
		warp_future()
	if Input.is_action_just_pressed("warp_past"):
		warp_past()
	pass
