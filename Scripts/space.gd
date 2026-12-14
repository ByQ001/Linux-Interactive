@icon("res://addons/at-icons/node2d/vortex.svg")
extends Node2D

@onready var Color_rect = $CanvasLayer/Control/ColorRect

func _ready() -> void:
	print("Ready!")
	fade_out()
	TranslationServer.set_locale("en")
	Color_rect.show()
	await get_tree().create_timer(0.5).timeout

func fade_out() -> void:
	print("fading!!!!!!!!!")
	Color_rect.color.a = 1.0
	var tween = create_tween()
	tween.tween_property(Color_rect, "color:a", 0.0, 1.0)

func fade_in() -> void:
	Color_rect.color.a = 0.0
	var tween = create_tween()
	tween.tween_property(Color_rect, "color:a", 1.0, 0.5)

func Change_scene(scene_path: String):
	print("fading change scene")
	fade_in()
	await get_tree().create_timer(0.8).timeout
	print("changing")
	var scene = load(scene_path) as PackedScene
	get_tree().change_scene_to_packed(scene)
