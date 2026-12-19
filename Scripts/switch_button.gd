extends Node2D

var can_click = false
var state = 0
var length: int = 56
var tween = create_tween()
@export var var_type: int = 0
@export var Name: String = "Mobile Mode"
@export_multiline("Description") var description: String = "test!"

func _ready() -> void:
	$Switch_name.text = Name

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Click") and can_click:
		if state == 0:
			Tween_ball(length, 1)
			Chanage_var(true)
		else:
			Tween_ball(-length, 0)
			Chanage_var(false)

func _on_switch_area_mouse_entered() -> void:
	can_click = true

func _on_switch_area_mouse_exited() -> void:
	can_click = false

func Tween_ball(way: int, _state: int):
	state = _state
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Ball, "global_position", Vector2((global_position.x + way), global_position.y), 1)

func Chanage_var(type: bool):
	if type:
		$Switch_state.text = "On"
	else:
		$Switch_state.text = "Off"
	if var_type == 0:
		Global.Mobile_Mode = type
	elif var_type == 1:
		pass


func _on_monile_area_mouse_entered() -> void:
	$"../BG2/Description".text = description

func _on_monile_area_mouse_exited() -> void:
	$"../BG2/Description".text = ""
