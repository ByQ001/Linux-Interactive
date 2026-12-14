extends Node2D

var Hover = false
var translation = 1
var tween = create_tween()
var time_out = 2
var r_to = -2

func _ready() -> void:
	await get_tree().create_timer(0.5).timeout
	Tween_to(Vector2(1120.0, 620.0), 2, 0)
	Rotate_to((r_to - 2), 2)

func _process(delta: float) -> void:
	if time_out > 0:
		time_out -= 1 * delta
	if Input.is_action_just_pressed("Click") and Hover and !time_out > 0:
		$Crank_sound.pitch_scale = randf_range(0.9, 1.1)
		$Crank_sound.play()
		if translation == 0:
			TranslationServer.set_locale("en")
			translation = 1
		elif translation == 1:
			TranslationServer.set_locale("pl")
			translation = 0
		time_out += 1
		$"../../..".update_translation()
		Rotate_to((r_to - 2), 0.5)

func _on_trans_area_mouse_entered() -> void:
	Hover = true
	Scale_to(Vector2(1.2, 1.2), 0.8)

func _on_trans_area_mouse_exited() -> void:
	Hover = false
	Scale_to(Vector2(1.0, 1.0), 0.8)

func Rotate_to(amount: int, smoothness: float):
	r_to = amount
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Arrows, "rotation", amount, smoothness)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($T, "scale", scale, smoothness)

func Tween_to(pos: Vector2, smoothness: float, time: float):
	await get_tree().create_timer(time).timeout
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", pos, smoothness)
