extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var ending_text: RichTextLabel = $EndingText
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var started: bool = false

func _ready() -> void:
	rich_text_label.text = "Ending: %s" % Global.ending
	ending_text.text = Global.endings[Global.ending -1]
	MusicManager.stop_music()
	await TransitionLayer.fade(0.0, 4.0, false).finished
	started = true
	animation_player.play("end_cutscene")
	await animation_player.animation_finished
	Global.change_scene("res://scenes/UI-based/MainMenu.tscn")

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if not started:
			return
		Global.save_game(Global.current_save_slot)
		Global.change_scene("res://scenes/UI-based/MainMenu.tscn")
