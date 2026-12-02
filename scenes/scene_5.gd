@icon("res://addons/at-icons/node2d/mountains.svg")
extends Node2D

@export var dialogues: Array[DialogueResource]

@onready var wife: CharacterBody2D = $Wife
@onready var exit_area: Area2D = $ExitArea
@onready var dialogue_actionable_2d: DialogueActionable2D = $DialogueActionable2D

var player: Player

func _ready() -> void:
	player = get_tree().get_nodes_in_group("player")[0]
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	player.in_dialouge = true
	exit_area.monitorable = false
	player.action.connect(exit)
	await TransitionLayer.fade(0.0).finished
	DialogueManager.show_dialogue_balloon(dialogues[0])
	await DialogueManager.dialogue_ended

func wear_shirt():
	player.in_dialouge = false

func leave():
	wife.hide()
	exit_area.monitorable = true
	dialogue_actionable_2d.monitorable = false

func exit():
	if exit_area.has_overlapping_areas():
		Global.change_scene("res://scenes/scene_6.tscn")
