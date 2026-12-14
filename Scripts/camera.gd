extends Camera2D

var zoom_speed := 0.1
var min_zoom := 0.1
var max_zoom := 0.8
var smoothing := 1.0
var speed = 50
var target_zoom = Vector2(0.3, 0.3)
var tween: Tween
var time: float = 0
var velocity = Vector2.ZERO
var states: int

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and states == 1:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			target_zoom += Vector2.ONE * zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			target_zoom -= Vector2.ONE * zoom_speed
	target_zoom = target_zoom.clamp(Vector2.ONE * min_zoom,Vector2.ONE * max_zoom)

func _ready() -> void:
	if Global.Focused_node_name == "":
		states = 0
	else:
		states = 4
		$"../CanvasLayer/Hiding_Ui".played = true
		$"../CanvasLayer/Hiding_Ui".faded = true
		time = 0
		zoom = Vector2(20, 20)

func _process(delta: float) -> void:
	#print("state - ", states)
	#print("smoothnes - ", smoothing)
	match states:
#region New Code Region
		-1: # the start transition (zooms the camera to the center)
			smoothing = 1.0
			Tween_to(Vector2.ZERO, 0.5, 0.4, 1)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
			time += 1 * delta
			print(time)
			if time > 3:
				target_zoom = Vector2(0.4, 0.4)
				states = 1
#endregion

#region New Code Region
		0: # On start (sets the camera in the center and zoomed out far)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
			Tween_to(Vector2.ZERO, 0.1, 5, 1)
#endregion

#region New Code Region
		1: # Free mode (the basic mode, allows to move, zoom and click on nodes)
			if tween and tween.is_valid():
				tween.kill()
			smoothing = 8.0
			target_zoom.x = maxf(target_zoom.x, 0.01)
			target_zoom.y = maxf(target_zoom.y, 0.01)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
			Move(delta)
			if Input.is_action_just_pressed("Exit") and $"../CanvasLayer/Hiding_Ui".time_out <= 0:
				print("going main")
				$"../CanvasLayer/Hiding_Ui".Fade_in()
				states = 0
#endregion

#region New Code Region
		2: # Focus on node (moves and zooms the camera to the clicked node)
			Tween_to(Global.Focused_node_pos, Global.Focused_node_zoom, 0.5, 1)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
			if Input.is_action_just_pressed("Exit"):
				await get_tree().create_timer(0.0).timeout
				states = 1
				target_zoom = Vector2(Global.Prevouse_zoom, Global.Prevouse_zoom)
				tween.kill()
				states = 1
#endregion

#region New Code Region
		3: # Scene transition (zooms the camera to the node compleatly) 
			Tween_to(Global.Focused_node_pos, 60, 1, 0.5)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
#endregion

		4: # Node exit (zooms the camera out of the node)
			global_position = Global.Focused_node_pos
			Tween_to(global_position, Global.Focused_node_zoom, 10, 10)
			zoom = zoom.lerp(target_zoom, smoothing * delta)
			time += 1 * delta
			print(time)
			if time > 1:
				states = 1
				$"../CanvasLayer/Hiding_Ui".time_out += 1


#region New Code Region
func Tween_to(pos: Vector2, zoom: float, zoom_smoothes: float, pos_smoothes: float):
	target_zoom = Vector2(zoom, zoom)
	smoothing = zoom_smoothes
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", pos, pos_smoothes)
#endregion

func Move(delta):
	speed = 1200 - (target_zoom.x * 5)
	var direction = Input.get_vector("Left", "Right", "Up", "Down")
	var target_velocity = direction * speed
	velocity = velocity.lerp(target_velocity, 5.0 * delta)
	global_position += velocity * delta
