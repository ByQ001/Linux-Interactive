extends Resource
class_name DistroNodeData

@export_group("Data")
@export var Name: String = "Linux"
@export var zoom: float = 1.0
@export var Enter_EL: bool = false
@export var Exit_to_EL: bool = false
@export var See_tags: bool = true

@export_group("Visuals")
@export var icon: Texture2D = preload("res://Assets/icon.svg")
@export var icon_size: float = 1.0
@export var Sphere_size: float = 0.4

@export_group("Scene Data")
@export_subgroup("Main Picture")
@export var Main_picture: Texture2D = preload("res://Assets/Desktop Images/Desktop_Ubuntu.png")
@export var Main_pic_size: float = 0.45
@export var Main_pic_offset: float = 100
@export_subgroup("Tags")
@export_range(-1, 1, 1) var Weight: int = 0
@export_range(-1, 1, 1) var Difficulty: int = 0
@export_range(-1, 1, 1) var Compatibility: int = 0
@export var DE: String = "KDE plasma"
@export var Extra_tag: bool = false
