extends Node

@export var Link: String = "https://hackatime.hackclub.com/@ByQ"

var Focused_node_pos: Vector2
var Focused_node_name: String = ""
var Focused_node_zoom: float
var Prevouse_zoom: float

var Mobile_Mode = false

var Play_text_blip = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Open_link"):
		OS.shell_open(Link)
	if Input.is_action_just_pressed("Mute text"):
		if Global.Play_text_blip:
			Play_text_blip = false
		else:
			Play_text_blip = true
