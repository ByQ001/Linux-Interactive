extends Sprite2D

var Description = tr(Distro_Scene_Data.Name + "_DESCRIPTIONS")
var text_id = 0

func Play_text():
	text_id += 1
	var current_id = text_id
	Description = tr(Distro_Scene_Data.Name + "_DESCRIPTIONS")
	$Description.visible_characters = 0
	for i in range(Description.length()):
		if current_id != text_id:
			return
		$Description.visible_characters = i + 1
		if Global.Play_text_blip:
			$Blip.pitch_scale = randf_range(0.9, 1.1)
			$Blip.play()
		if Description[i] == "." or Description[i] == "!":
			await get_tree().create_timer(0.2).timeout
		else:
			await get_tree().create_timer(0.02).timeout
