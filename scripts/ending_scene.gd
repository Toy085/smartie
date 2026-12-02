extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var ending_text: RichTextLabel = $EndingText
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	rich_text_label.text = "Ending: %s" % Global.ending
	ending_text.text = Global.endings[Global.ending -1]
	MusicManager.stop_music()
	await TransitionLayer.fade(0.0, 0.5).finished
	animation_player.play("end_cutscene")
