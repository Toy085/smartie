@icon ("res://addons/at-icons/node/globe.svg")
extends Node

const END = preload("uid://duusmjvxluagm")

const SAVE_PATH := "user://"

var current_save_slot: int = 0

var current_scene: int = 0
var fikk_hund: bool = false
var tell_wife: bool = false
var force_give: bool = false
var wolf_not_smartie: bool = false
var endings = ["[i]Frihet?[/i]", "Same same, but different.", "Alone"]

var ending: int

var is_mobile_os = OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")
var is_web = OS.has_feature("web")

func change_scene(path: String):
	save_game(current_save_slot)
	await TransitionLayer.fade(1.0).finished
	get_tree().change_scene_to_file(path)

func do_ending(type: int):
	ending = type
	save_game(current_save_slot)
	await TransitionLayer.fade(1.0).finished
	get_tree().change_scene_to_file("res://scenes/UI-based/Ending.tscn")

func get_save(slot: int = 0) -> String:
	return SAVE_PATH.path_join("save_%s.tres" % slot)
	
func save_game(slot: int = 0) -> void:
	var data := Save.new()
	data.current_scene = current_scene
	data.fikk_hund = fikk_hund
	data.tell_wife = tell_wife
	data.force_give = force_give
	data.wolf_not_smartie = wolf_not_smartie
	data.ending = ending
	
	ResourceSaver.save(data, get_save(slot))

func load_game(slot: int = 0) -> void:
	if not ResourceLoader.exists(get_save(slot)):
		return

	var data := ResourceLoader.load(get_save(slot)) as Save
	if data:
		current_scene = data.current_scene
		fikk_hund = data.fikk_hund
		tell_wife = data.tell_wife
		force_give = data.force_give
		wolf_not_smartie = data.wolf_not_smartie
		ending = data.ending

func delete_save(slot: int = 0) -> void:
	if FileAccess.file_exists(get_save(slot)):
		DirAccess.remove_absolute(get_save(slot))
