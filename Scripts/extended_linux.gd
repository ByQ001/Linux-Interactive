@icon("res://addons/at-icons/node2d/database.svg")
extends Node2D

@onready var Color_rect = $CanvasLayer/Control/ColorRect

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Exit") and $Camera.states == 1:
		Change_scene("res://Scenes/space.tscn")
		Global.Focused_node_pos = Vector2(0, 0)

func _ready() -> void:
	TranslationServer.set_locale("en")
	Color_rect.show()
	await get_tree().create_timer(0.5).timeout
	fade_out()

func fade_out() -> void:
	Color_rect.color.a = 1.0
	var tween = create_tween()
	tween.tween_property(Color_rect, "color:a", 0.0, 1.0)
	await tween.finished
	print("Finished")

func fade_in() -> void:
	print("fading")
	Color_rect.show()
	Color_rect.color.a = 0.0
	var tween = create_tween()
	tween.tween_property(Color_rect, "color:a", 1.0, 0.6)

func Change_scene(scene_path: String):
	print("fading change scene")
	fade_in()
	await get_tree().create_timer(0.8).timeout
	print("changing")
	var scene = load(scene_path) as PackedScene
	get_tree().change_scene_to_packed(scene)
