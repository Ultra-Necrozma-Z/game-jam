extends PointLight2D
@onready var cam_button: Button = $"../CanvasModulate/ui/cam_button"
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var cameras: Node = $"../cameras"
@onready var mask_button: Button = $"../CanvasModulate/ui/mask_button"
@onready var to_gen: Button = $"../stage_areas/to gen"
@onready var to_office: Button = $"../stage_areas/to office"
@onready var to_vent: Button = $"../stage_areas/to vent"
@onready var button: Button = $"../stage_areas/lever/Area2D/Button"
@onready var tickle_time: Button = $"../vent_munster/tickle_time"
@onready var to_office_2: Button = $"../stage_areas/to office2"
@onready var curtainbut: Button = $"../la curtains/curtainbut"


func _process(_delta: float) -> void:
	if (Globals.right_mouse) or (not cam_button.is_hovered() and !mask_button.is_hovered() and !cameras.cams and !to_office.is_hovered() and !to_gen.is_hovered() and !button.is_hovered() and !to_vent.is_hovered() and !to_office_2.is_hovered() and !tickle_time.is_hovered() and !curtainbut.is_hovered()):
		if ((Input.is_action_just_pressed("click") and !Globals.right_mouse) or Input.is_action_just_pressed("flash")) and visible == false:
			collision_shape_2d.disabled = false
			visible = true
		elif ((Input.is_action_just_pressed("click") and !Globals.right_mouse) or Input.is_action_just_pressed("flash")) and visible == true:
			visible = false
			collision_shape_2d.disabled = true
	position = get_global_mouse_position()
