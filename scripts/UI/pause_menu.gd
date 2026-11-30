@icon("res://addons/at-icons/control/pause.svg")
extends CanvasLayer
class_name Pause

var paused: bool = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		self.show()
		tooglePauseMenu()

func tooglePauseMenu():
	if paused:
		paused = false
	else:
		paused = true
