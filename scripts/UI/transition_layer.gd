@icon("res://addons/at-icons/control/dropdown.svg")
extends CanvasLayer

const JINGLES_NES_03 = preload("uid://dfhfi5r4icjs2")
const JINGLES_NES_04 = preload("uid://bbxy3rstutag")

@onready var color_rect: ColorRect = $ColorRect
@onready var transition_sfx: AudioStreamPlayer = $TransitionSFX

var fadein: bool

func _ready() -> void:
	color_rect.material.set("shader_parameter/animation_progress", 0.0)

func fade(target_alpha: float, duration: float = 1.0, playSound: bool = true):
	fadein = false if target_alpha < 0.5 else true
	if playSound:
		transition_sfx.stream = JINGLES_NES_04 if fadein else JINGLES_NES_03
		transition_sfx.play()
		
	var tween = create_tween()
	tween.tween_property(color_rect, "material:shader_parameter/animation_progress", target_alpha, duration)
	
	return tween
