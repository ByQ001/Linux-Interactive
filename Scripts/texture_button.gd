extends TextureButton

func _process(delta: float) -> void:
	if $"../../../Camera".states == 0 or Global.Mobile_Mode == false:
		disabled = false
	else:
		disabled = true
