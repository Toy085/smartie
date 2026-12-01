extends Control

@onready var bgm_player: AudioStreamPlayer = $BGM_player
@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var ending_text: RichTextLabel = $EndingText

@export var end: AudioStreamMP3

func _ready() -> void:
	rich_text_label.text = "Ending: %s" % Global.ending
	ending_text.text = Global.endings[Global.ending -1]
	await TransitionLayer.fade(0.0, 0.5)
	#MusicManager.play_music(end)
	MusicManager.stop_music()
