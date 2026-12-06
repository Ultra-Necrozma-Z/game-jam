extends PointLight2D
@onready var cam_button: Button = $"../CanvasModulate/ui/cam_button"
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var cameras: Node = $"../cameras"

func _process(_delta: float) -> void:
	if not cam_button.is_hovered() and !cameras.cams:
		if Input.is_action_just_pressed("click") and visible == false:
			collision_shape_2d.disabled = false
			visible = true
		elif Input.is_action_just_pressed("click") and visible == true:
			visible = false
			collision_shape_2d.disabled = true
	position = get_global_mouse_position()
