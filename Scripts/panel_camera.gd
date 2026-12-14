extends Camera2D

func _process(delta: float) -> void:
	offset = get_global_mouse_position() / 10
