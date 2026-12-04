@icon("res://addons/at-icons/control/pause.svg")
extends CanvasLayer
class_name Pause

@onready var settings_panel: Panel = $SettingsPanel

var paused: bool = false
var current_mouse = Input.MOUSE_MODE_CAPTURED

func _ready() -> void:
	hide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		tooglePauseMenu()

func tooglePauseMenu():
	if paused:
		Input.set_mouse_mode(current_mouse)
	else:
		current_mouse = Input.mouse_mode
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	paused = not paused
	self.visible = paused
	get_tree().paused = paused

func quit():
	get_tree().quit()

func _on_save_button_pressed() -> void:
	Global.save_game(Global.current_save_slot)

func _on_settings_button_pressed() -> void:
	settings_panel.show()

func _on_back_button_pressed() -> void:
	settings_panel.hide()
