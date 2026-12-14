extends CanvasLayer

func _process(delta: float) -> void:
	var mouse = get_viewport().get_mouse_position()
	var center = get_viewport().get_visible_rect().size / 2
	offset = -(mouse - center) / 30
