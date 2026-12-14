extends RigidBody2D

@onready var line = $Connecting_line
var Connecting_node: Node2D
var time: int

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		add_force(100)
	if Connecting_node != null:
		var other_icon: Sprite2D = Connecting_node.get_node("Distro_Node/Sphere")
		line.clear_points()
		line.add_point(line.to_local($Sphere.global_position))
		line.add_point(line.to_local(other_icon.global_position))
	time += 1
	if time > 20:
		add_force(10)
		time = 0

func add_force(amout: int):
		apply_central_impulse((Vector2(randi_range(-5, 5), randi_range(-10, 10)) * amout) / mass)
