extends Sprite2D

@onready var start_pos = self.position
var tween = create_tween()
var y_pos = 545.0

func _ready() -> void:
	if Distro_Scene_Data.Extra == false:
		hide()

func Tween_to(pos: Vector2, smoothness: float):
	var Extra = tr(Distro_Scene_Data.Name + "_EXTRA")
	$Extra_text.text = Extra
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", pos, smoothness)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", scale, smoothness)

func _on_extra_text_mouse_entered() -> void:
	$Hover_blip.pitch_scale = randf_range(0.9, 1.1)
	$Hover_blip.play()
	Tween_to(Vector2(970.0 ,y_pos), 2.0)
	Scale_to(Vector2(4.2, 4.2), 2)

func _on_extra_text_mouse_exited() -> void:
	Tween_to(Vector2(990.0 ,y_pos), 2.0)
	Scale_to(Vector2(4, 4), 2)
