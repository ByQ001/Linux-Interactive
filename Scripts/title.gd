extends RichTextLabel

var faded = false

#region New Code Region
func _ready() -> void:
	if Global.Focused_node_name == "":
		show()
	else:
		hide()
#endregion

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and !faded:
		Fade_out()
		if Global.Focused_node_name == "":
			$"../Swosh".play()
			$"../Swosh2".play()
			await get_tree().create_timer(0.1).timeout
			$"../../../Camera".states = -1
		faded = true

func Fade_out() -> void:
	self.modulate.a = 1.0
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	await tween.finished
	print("Finished")
