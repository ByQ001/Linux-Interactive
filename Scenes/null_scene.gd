extends Node2D

var scene = load("res://Scenes/space.tscn") as PackedScene

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_packed(scene)
	if Input.is_action_just_pressed("Down"):
		$Sound_test.play()
