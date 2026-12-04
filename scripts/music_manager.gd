@icon("res://addons/at-icons/node/note_double.svg")
extends Node

const WHIMSICAL_CONVERSATION_HEARTFALL_GAME = preload("res://sound/music/Whimsical Conversation - Heartfall Game.mp3")
const THE_BEACH_DAY_HEARTFALL_GAME = preload("res://sound/music/The Beach (Day) - Heartfall Game.mp3")
const LEMMINO_MELANCHOLY_BGM_LEMMINO_MUSIC = preload("res://sound/music/LEMMiNO - Melancholy (BGM) - LEMMiNO Music.mp3")
const RED_WINTER_IS_COMING_HEARTFALL_GAME = preload("uid://cpwr0pihraoci")
const music_list: Array[AudioStream] = [WHIMSICAL_CONVERSATION_HEARTFALL_GAME, THE_BEACH_DAY_HEARTFALL_GAME, LEMMINO_MELANCHOLY_BGM_LEMMINO_MUSIC, RED_WINTER_IS_COMING_HEARTFALL_GAME]

var audio_music: AudioStreamPlayer = AudioStreamPlayer.new()

func _ready() -> void:
	audio_music.bus = "Music"
	add_child(audio_music)
	
func play_music(Music: AudioStream = WHIMSICAL_CONVERSATION_HEARTFALL_GAME):
	audio_music.stream = Music
	audio_music.play()

func stop_music():
	audio_music.stream = null
	audio_music.stop()
