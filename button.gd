extends Node2D

@export var Button_BG_texture: Texture2D = preload("res://Assets/UI/Space.png")
@export var type: int = 0
@export var text: String = "Shake"
var can_click = 0

func _ready() -> void:
	$Text.text = text
	$BG.texture = Button_BG_texture

func _process(delta: float) -> void:
	if can_click and Input.is_action_just_pressed("Click"):
		if type == 0:
			Input.action_press("ui_accept")
			Input.action_release("ui_accept")
			print("shaking")
		elif type == 1:
			if $"../../../../Camera".states == 1:
				$"../../../../Camera".states = 0
				$"../../../Hiding_Ui".Fade_in()


func _on_button_area_mouse_entered() -> void:
	can_click = true

func _on_button_area_mouse_exited() -> void:
	can_click = false
