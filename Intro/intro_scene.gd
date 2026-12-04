extends Node3D

@onready var elevator: Node3D = $Elevator
@onready var audio_stream_player: AudioStreamPlayer = $"No Options/AudioStreamPlayer"
@onready var cutscene_cam: Camera3D = $cutscene
@onready var cutscene_player: AnimationPlayer = $CutscenePlayer
@onready var _101_intro: AudioStreamPlayer = $"cutscene/101_Intro"
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@onready var crt_shader: ColorRect = $"CRT shader"

var door_open: bool = false
var done_doors: bool = false
var player: Player3D

func _ready() -> void:
	MusicManager.stop_music()
	elevator.close_door()
	player = get_tree().get_nodes_in_group("player")[0]
	player.frozen = true
	cutscene_cam.current = true
	TransitionLayer.fade(0.0, 1.0, false)
	cutscene_player.play("cutscene")
	await cutscene_player.animation_finished
	player.camera_3d.current = true
	player.frozen = false
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		cutscene_player.stop(true)
		_101_intro.stop()
		cutscene_player.emit_signal("animation_finished")
		canvas_layer.hide()
		mesh_instance_3d.hide()
		crt_shader.visible = false
		player.camera_3d.current = true

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body in get_tree().get_nodes_in_group("player"):
		await elevator.close_door()
		Global.change_scene("res://scenes/scene_1.tscn")

func _on_door_sensor_body_entered(_body: Node3D) -> void:
	if door_open:
		return
	await elevator.open_door()
	door_open = true

func _on_no_options_body_entered(body: Node3D) -> void:
	if done_doors:
		return
	if body is CharacterBody3D:
		audio_stream_player.play()
		done_doors = true
