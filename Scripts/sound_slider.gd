extends Node2D

var Volume: int = 5
@export var Name: String = "Music"
@export_multiline("Description") var description: String = "test!"

func _ready() -> void:
	$Type.text = Name

func _on_m_button__pressed() -> void:
	if Volume > 0:
		Volume -= 1

func _on_p_button__pressed() -> void:
	if Volume < 10:
		Volume += 1

func _process(delta: float) -> void:
	$Volume_bar.value = Volume
	$Volume_number.text = str(Volume)


func _on_monile_area_mouse_entered() -> void:
	$"../BG2/Description".text = description

func _on_monile_area_mouse_exited() -> void:
	$"../BG2/Description".text = ""
