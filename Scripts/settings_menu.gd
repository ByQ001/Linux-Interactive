extends Control

var state = 0
var tween = create_tween()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Exit") and state == 1:
		Tween_pos(932.0, 0)

func Change_state() -> void:
	if state == 0:
		Tween_pos(332.0, 1)
	else:
		Tween_pos(932.0, 0)

func Tween_pos(pos: int, _state: int):
	$BG/Switch_Button.tween.kill()
	state = _state
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($BG, "global_position", Vector2(288.0, pos), 1)
