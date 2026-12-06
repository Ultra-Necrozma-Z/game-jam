extends PointLight2D
@onready var cam_button: Button = $"../CanvasModulate/ui/cam_button"
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var cameras: Node = $"../cameras"
@onready var mask_button: Button = $"../CanvasModulate/ui/mask_button"
@onready var to_gen: Button = $"../generator room/to gen"
@onready var to_office: Button = $"../generator room/to office"
@onready var area_2d: Area2D = $"../generator room/lever/Area2D"
@onready var button: Button = $"../generator room/lever/Area2D/Button"

func _process(_delta: float) -> void:
	if not cam_button.is_hovered() and !mask_button.is_hovered() and !cameras.cams and !to_office.is_hovered() and !to_gen.is_hovered() and !button.is_hovered():
		if Input.is_action_just_pressed("click") and visible == false:
			collision_shape_2d.disabled = false
			visible = true
		elif Input.is_action_just_pressed("click") and visible == true:
			visible = false
			collision_shape_2d.disabled = true
	position = get_global_mouse_position()
