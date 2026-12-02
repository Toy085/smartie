@icon("res://addons/at-icons/control/dropdown.svg")
extends Control

func _ready() -> void:
	TransitionLayer.fade(0.0)

func _on_play_button_pressed() -> void:
	Global.change_scene("res://Intro/intro_scene.tscn")
