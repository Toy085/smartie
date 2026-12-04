@icon("res://addons/at-icons/control/dropdown.svg")
extends Control

func _ready() -> void:
	TransitionLayer.fade(0.0, 1.0, false)

func _on_play_button_pressed() -> void:
	Global.change_scene("res://Intro/intro_scene.tscn")
