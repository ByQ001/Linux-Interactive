extends Node2D

var Hover = false
var translation = 0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Click") and Hover:
		if translation == 0:
			TranslationServer.set_locale("en")
		elif translation == 1:
			TranslationServer.set_locale("pl")

func _ready() -> void:
	$Name_texture_tab/Name.text = Distro_Scene_Data.Name
	var tween = create_tween()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", Vector2(556.0, 675.0), 2)


func _on_name_mouse_entered() -> void:
	Scale_to(Vector2(1.05, 1.05), 1)

func _on_name_mouse_exited() -> void:
	Scale_to(Vector2(1.0, 1.0), 1)

func Scale_to(scale: Vector2, smoothness: float):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", scale, smoothness)
