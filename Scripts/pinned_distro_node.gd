@icon("res://addons/at-icons/node2d/wheel.svg")
extends Node2D

@export var data: DistroNodeData
@export var Connecting_node: Node2D
@onready var Camera = $"../../Camera"
@onready var line = $Name_line
var can_click = false
var _show = false

func _ready() -> void:
	$Name_line.width = 10 * data.Sphere_size
	$Name.scale = Vector2(data.Sphere_size, data.Sphere_size) * 2.6
	$Name.text = data.Name
	$Distro_Node.Connecting_node = Connecting_node
	$Distro_Node.mass = data.Sphere_size * 5
	
	$Distro_Node/Sphere/Icon.texture = data.icon
	$Distro_Node/Sphere/Icon.scale = Vector2(data.icon_size, data.icon_size)
	$Distro_Node/Sphere.scale = Vector2(data.Sphere_size, data.Sphere_size) * 2

func _process(delta: float) -> void:
	if Engine.is_editor_hint() and data != null:
		if name != data.Name:
			name = data.Name
	if Camera.states == 1:
		if Input.is_action_just_pressed("Click") and can_click:
			Camera.states = 2
			_show = true
			print("Focusing")
			Global.Focused_node_pos = global_position
			Global.Focused_node_zoom = data.zoom
			Global.Prevouse_zoom = Camera.zoom.y
			Global.Focused_node_name = data.Name
			Play_sound()
			Draw_name()
			Scale_to(Vector2(data.Sphere_size, data.Sphere_size), 0.2)
	elif Camera.states == 2:
		if Input.is_action_just_pressed("Exit") and _show:
			Setup_exit()
		elif Input.is_action_just_pressed("Click") and can_click:
			Camera.states = 3
			Set_values()
			if data.Enter_EL:
				$"../..".Change_scene("res://Scenes/extended_linux.tscn")
			else:
				$"../..".Change_scene("res://Scenes/distro_panel_scene.tscn")

func _on_clickable_area_mouse_entered() -> void:
	can_click = true
	if Camera.states == 1:
		Scale_to(Vector2(data.Sphere_size + 0.05, data.Sphere_size + 0.05), 0.2)
		Play_sound()

func _on_clickable_area_mouse_exited() -> void:
	can_click = false
	Scale_to(Vector2(data.Sphere_size, data.Sphere_size), 0.2)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Distro_Node/Sphere, "scale", scale * 2, smoothness)

func Set_values():
	Distro_Scene_Data.Weight = data.Weight
	Distro_Scene_Data.Difficulty = data.Difficulty
	Distro_Scene_Data.Compatibility = data.Compatibility
	Distro_Scene_Data.Name = data.Name
	Distro_Scene_Data.DE = data.DE
	Distro_Scene_Data.Main_picture = data.Main_picture
	Distro_Scene_Data.Main_picture_size = data.Main_pic_size
	Distro_Scene_Data.Main_pic_offset = data.Main_pic_offset
	Distro_Scene_Data.Extra = data.Extra_tag
	Distro_Scene_Data.Exit_to_LE = data.Exit_to_EL
	Distro_Scene_Data.See_tags = data.See_tags

func Play_sound():
	$"Blip sound".pitch_scale = randf_range(1.0, 1.5)
	$"Blip sound".play()

func Draw_name():
	line.clear_points()
	line.add_point(Vector2.ZERO)  # the line's own origin = center of the node
	var offset = Vector2(randf_range(420, 410) * data.Sphere_size, randf_range(420, 410) * data.Sphere_size)
	line.add_point(offset)
	line.add_point(offset + Vector2(80 * $Name.text.length(), 0) * data.Sphere_size)
	$Name.show()
	$Name.position = offset + Vector2(10, -160 * data.Sphere_size)

func Setup_exit():
	_show = false
	line.clear_points()
	$Name.hide()
	print("Exiting")
