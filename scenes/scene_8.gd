@icon("res://addons/at-icons/node2d/lighthouse.svg")
extends Node2D

@onready var dog: Sprite2D = $Dog

var player: Player

func _ready() -> void:
	player = get_tree().get_nodes_in_group("player")[0]
	setup_player()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	await TransitionLayer.fade(0.0).finished
	MusicManager.play_music(MusicManager.music_list[1])

func move_dog():
	dog.flip_h = false
	dog.position.x = 136
	dog.position.y = -14

func setup_player():
	player.camera_2d.limit_left = -80
	player.camera_2d.limit_right = 416
	player.camera_2d.limit_top = -208
	player.camera_2d.limit_bottom = 128
