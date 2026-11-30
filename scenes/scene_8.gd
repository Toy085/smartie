@icon("res://addons/at-icons/node2d/lighthouse.svg")
extends Node2D

@export var dialogues: Array[DialogueResource]
var player: Player

func _ready() -> void:
	player = get_tree().get_nodes_in_group("player")[0]
	setup_player()
	#player.in_dialouge = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	await TransitionLayer.fade(0.0).finished
	#DialogueManager.show_dialogue_balloon(dialogues[0])
	await DialogueManager.dialogue_ended

func move_dog():
	pass

func setup_player():
	player.camera_2d.limit_left = -80
	player.camera_2d.limit_right = 416
	player.camera_2d.limit_top = -208
	player.camera_2d.limit_bottom = 128
