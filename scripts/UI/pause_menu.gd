@icon("res://addons/at-icons/control/pause.svg")
extends CanvasLayer
class_name Pause

var paused: bool = false
var current_mouse = Input.MOUSE_MODE_CAPTURED

func _ready() -> void:
	hide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		tooglePauseMenu()

func tooglePauseMenu():
	if paused:
		paused = false
		Input.set_mouse_mode(current_mouse)
		self.hide()
		get_tree().paused = false
	else:
		paused = true
		current_mouse = Input.mouse_mode
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		self.show()
		get_tree().paused = true

func quit():
	get_tree().quit()

func _on_save_button_pressed() -> void:
	Global.save_game(Global.current_save_slot)
