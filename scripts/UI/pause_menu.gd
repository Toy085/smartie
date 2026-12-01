@icon("res://addons/at-icons/control/pause.svg")
extends CanvasLayer
class_name Pause

var paused: bool = false

func _ready() -> void:
	hide()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		tooglePauseMenu()

func tooglePauseMenu():
	if paused:
		paused = false
		self.hide()
		get_tree().paused = false
	else:
		paused = true
		self.show()
		get_tree().paused = true

func quit():
	get_tree().quit()
