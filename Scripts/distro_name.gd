extends RichTextLabel

func _process(delta: float) -> void:
	var name = Global.Focused_node_name
	if name == null or $"../../../Camera".states != 2:
		text = ""
		return
	text = name
