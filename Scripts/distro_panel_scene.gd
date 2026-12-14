@icon("res://addons/at-icons/node2d/icons.svg")
extends Node2D

@onready var Color_rect = $CanvasLayer/Rect/ColorRect
@onready var Description_box = $CanvasLayer/Description/Description_box
@onready var Description_box_Description = $CanvasLayer/Description/Description_box/Description
@onready var Weight = $CanvasLayer/Tags/specifications_List/Weight
@onready var Difficulty = $CanvasLayer/Tags/specifications_List/Difficulty
@onready var Compatibility = $CanvasLayer/Tags/specifications_List/Compatibility
@onready var Extra_tag = $"CanvasLayer/Extra tags/Extra_tag"
var state = 0

func _ready() -> void:
	if !Distro_Scene_Data.See_tags:
		$CanvasLayer/Description/Description_box/Description.anchor_bottom = 700.0
	TranslationServer.set_locale("en")
	update_translation()
	print("Entered Distro")
	await get_tree().create_timer(0.2).timeout
	state = 1
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Exit") and state == 1:
		fade_in()

func fade_in() -> void:
	Color_rect.show()
	Color_rect.color.a = 0.0
	var tween = create_tween()
	tween.tween_property(Color_rect, "color:a", 1.0, 0.6)
	await tween.finished
	await get_tree().create_timer(0.1).timeout
	Change_scene()

func update_translation():
#region New Code Region
	var Description = tr(Distro_Scene_Data.Name + "_DESCRIPTIONS")
	Description_box_Description.text = Description
	Description_box.Play_text()
	
	Weight.global_position = Weight.start_pos
	Weight.Tween_to(Vector2(210.0 ,Weight.y_pos), 2.0, 0.0)
	
	Difficulty.global_position = Difficulty.start_pos
	Difficulty.Tween_to(Vector2(210.0 ,Difficulty.y_pos), 2.0, 0.2)
	
	Compatibility.global_position = Compatibility.start_pos
	Compatibility.Tween_to(Vector2(210.0 ,Compatibility.y_pos), 2.0, 0.4)
	
	Extra_tag.global_position = Extra_tag.start_pos
	Extra_tag.Tween_to(Vector2(995.0 ,Extra_tag.y_pos), 2.0)
#endregion

func Change_scene():
	$CanvasLayer/Description/Description_box.text_id += 1
	if !Distro_Scene_Data.Exit_to_LE:
		get_tree().change_scene_to_file("res://Scenes/space.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/extended_linux.tscn")
