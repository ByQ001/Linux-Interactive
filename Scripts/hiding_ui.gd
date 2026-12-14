extends Control

var faded = false
var played = false
var time_out = 1

#region New Code Region
func _ready() -> void:
	if Global.Focused_node_name == "":
		show()
	else:
		hide()
#endregion

func _process(delta: float) -> void:
	if time_out > 0:
		time_out -= 1 * delta

func _input(event: InputEvent) -> void:
	if (event is InputEventKey 
	and event.pressed 
	and not event.echo):
		Set_the_fade()

func Fade_out():
	time_out += 4
	faded = true
	self.modulate.a = 1.0
	show()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	await tween.finished
	print("Finished")

func Fade_in():
	time_out += 1
	faded = false
	self.modulate.a = 0.0
	show()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 1.0)
	await tween.finished
	print("Finished")

func Set_the_fade():
	if (!faded 
	and $Settings_menu.state == 0
	and !time_out > 0):
		Fade_out()
		if !played:
			$"../Control/Mobile_buttons".Fade_in()
			played = true
			$Swosh.play()
			$Swosh2.play()
		$"../../Camera".states = -1
		$"../../Camera".time = 0
		$"../../Camera".smoothing = 1.0


func _on_texture_button_pressed() -> void:
	if Global.Mobile_Mode:
		print("clicked_mobile")
		Set_the_fade()
