extends Sprite2D

func _ready() -> void:
	self.texture = Distro_Scene_Data.Main_picture
	scale = Vector2(Distro_Scene_Data.Main_picture_size, Distro_Scene_Data.Main_picture_size)
	var tween = create_tween()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "offset", Vector2((-1220 - Distro_Scene_Data.Main_pic_offset), 0), 2)
