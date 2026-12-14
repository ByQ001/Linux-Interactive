extends Sprite2D

var tween = create_tween()
var y_pos = 592.0
@onready var start_pos = self.position

func _ready() -> void:
	visible = Distro_Scene_Data.See_tags

func Tween_to(pos: Vector2, smoothness: float, time: float):
	var Compatibility = tr("Compatibility_" + str(Distro_Scene_Data.Compatibility))
	$Compatibility_text.text = "		 " + Compatibility
	if tween and tween.is_running():
		tween.kill()
	await get_tree().create_timer(time).timeout
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", pos, smoothness)

func Scale_to(scale: Vector2, smoothness: float):
	var s_tween = create_tween()
	s_tween.set_trans(Tween.TRANS_SINE)
	s_tween.set_ease(Tween.EASE_OUT)
	s_tween.tween_property(self, "scale", scale, smoothness)

func _on_compatibility_text_mouse_entered() -> void:
	$Hover_blip.pitch_scale = randf_range(0.9, 1.1)
	$Hover_blip.play()
	Tween_to(Vector2(230.0 ,y_pos), 1.0, 0)
	Scale_to(Vector2(4.2, 4.2), 2)

func _on_compatibility_text_mouse_exited() -> void:
	Tween_to(Vector2(210.0 ,y_pos), 1.0, 0)
	Scale_to(Vector2(4, 4), 2)
