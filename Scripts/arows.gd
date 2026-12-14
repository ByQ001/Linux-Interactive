extends Node2D

var scale_ 
var speed = 5
var amplitude = 200

func _process(delta: float) -> void:
	var parent_show = $"../.."._show
	if !$"../..".data.Sphere_size == null:
		scale_ = $"../..".data.Sphere_size
	if parent_show:
		scale = Vector2(scale_, scale_) * 5
	if $"../.."._show and $"../../../../Camera".states == 2:
		visible = true
	else:
		visible = false
