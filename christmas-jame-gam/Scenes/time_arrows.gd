extends Sprite2D

var TimePositions = [Vector2(-505.0,8.0),Vector2(-5.0,-12.0),Vector2(512.0,-5.0)] #past, present, future
func go_to_past():
	position = TimePositions[0]
func go_to_present():
	position = TimePositions[1]
func go_to_future():
	position = TimePositions[2]
