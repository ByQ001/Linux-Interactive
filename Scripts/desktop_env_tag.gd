extends Sprite2D

var y_pos = 445.0

func _ready() -> void:
	Tween_to(Vector2(945.0 ,y_pos), 2.0)
	$DE_text.text = Distro_Scene_Data.DE
	visible = Distro_Scene_Data.See_tags

func Tween_to(pos: Vector2, smoothness: float):
	var tween = create_tween()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", pos, smoothness)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", scale, smoothness)

func _on_de_text_mouse_entered() -> void:
	$Hover_blip.pitch_scale = randf_range(0.9, 1.1)
	$Hover_blip.play()
	Tween_to(Vector2(925.0 ,y_pos), 2.0)
	Scale_to(Vector2(4.2, 4.2), 2)

func _on_de_text_mouse_exited() -> void:
	Tween_to(Vector2(945.0 ,y_pos), 2.0)
	Scale_to(Vector2(4, 4), 2)
