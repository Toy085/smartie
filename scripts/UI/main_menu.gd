@icon("res://addons/at-icons/control/dropdown.svg")
extends Control

const _2PM_PM_MUSIC = preload("uid://hsqg7520rkuf")

func _ready() -> void:
	TransitionLayer.fade(0.0, 1.0, false)
	MusicManager.play_music(_2PM_PM_MUSIC)

func _on_play_button_pressed() -> void:
	Global.change_scene("res://Intro/intro_scene.tscn")
