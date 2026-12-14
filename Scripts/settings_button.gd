extends Node2D

var Hover = false
var translation = 1
var tween = create_tween()
var time_out = 2
var r_to = -2

func _ready() -> void:
	Rotate_to((r_to - 2), 2)

func _process(delta: float) -> void:
	if time_out > 0:
		time_out -= 1 * delta
	if Input.is_action_just_pressed("Click") and Hover and !time_out > 0:
		time_out += 0.2
		Rotate_to((r_to - 2), 0.5)
		$"../Settings_menu".Change_state()

func Rotate_to(amount: int, smoothness: float):
	r_to = amount
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Icon, "rotation", amount, smoothness)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Icon, "scale", scale, smoothness)


func _on_area_2d_mouse_entered() -> void:
	Hover = true
	Scale_to(Vector2(1.2, 1.2), 0.8)

func _on_area_2d_mouse_exited() -> void:
	Hover = false
	Scale_to(Vector2(1.0, 1.0), 0.8)
