extends Node
@onready var cam_button: Button = $"../CanvasModulate/ui/cam_button"
var cams:bool = false
var cam_num:int = 1
@onready var camera: Sprite2D = $"../CanvasModulate/ui/camera"
@onready var cam_button_1: Button = $"../CanvasModulate/ui/camera/cam_button1"
@onready var cam_button_2: Button = $"../CanvasModulate/ui/camera/cam_button2"
@onready var cam_button_3: Button = $"../CanvasModulate/ui/camera/cam_button3"
@onready var cam_button_4: Button = $"../CanvasModulate/ui/camera/cam_button4"
@onready var sprite_2d: Sprite2D = $"../CanvasModulate/ui/camera/Sprite2D"
@onready var sprite_2d_2: Sprite2D = $"../CanvasModulate/ui/camera/Sprite2D2"
@onready var sprite_2d_3: Sprite2D = $"../CanvasModulate/ui/camera/Sprite2D3"
@onready var sprite_2d_4: Sprite2D = $"../CanvasModulate/ui/camera/Sprite2D4"
@onready var energ: Node2D = $"../energ"
@onready var camchagne: AudioStreamPlayer2D = $"../CanvasModulate/ui/camera/camchagne"
@onready var ma: AudioStreamPlayer2D = $ma
@onready var err: AudioStreamPlayer2D = $err
@onready var waht: AudioStreamPlayer2D = $waht


func _ready() -> void:
	camera.visible = false
	cam_button.pressed.connect(open_camera)

func open_camera():
	if camera.visible == false:
		if !energ.powerout:
			ma.play()
		else:
			err.play()
		camera.visible = true
		cams = true
	elif camera.visible == true:
		waht.play()
		camera.visible = false
		cams = false

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("cams") and Globals.is_dead == false and !energ.powerout:
		open_camera()
	if Input.is_action_just_pressed("1") and cams:
		camchagne.play()
		cam_num = 1
	if Input.is_action_just_pressed("2") and cams:
		camchagne.play()
		cam_num = 2
	if Input.is_action_just_pressed("3") and cams:
		camchagne.play()
		cam_num = 3
	if Input.is_action_just_pressed("4") and cams:
		camchagne.play()
		cam_num = 4
	if Globals.cambut == false:
		cam_button.visible = false
	if Globals.cambut == true and !Globals.is_dead:
		cam_button.visible = true
	if cams:
		cam_button_1.visible = true
		cam_button_2.visible = true
		cam_button_3.visible = true
		cam_button_4.visible = true

	if cam_num == 1:
		sprite_2d.visible = true
		sprite_2d_2.visible = false
		sprite_2d_3.visible = false
		sprite_2d_4.visible = false
	elif cam_num == 2:
		sprite_2d.visible = false
		sprite_2d_2.visible = true
		sprite_2d_3.visible = false
		sprite_2d_4.visible = false
	elif cam_num == 3:
		sprite_2d.visible = false
		sprite_2d_2.visible = false
		sprite_2d_3.visible = true
		sprite_2d_4.visible = false
	elif cam_num == 4:
		sprite_2d.visible = false
		sprite_2d_2.visible = false
		sprite_2d_3.visible = false
		sprite_2d_4.visible = true

func _on_button_pressed() -> void:
	camchagne.play()
	cam_num = 1


func _on_cam_button_2_pressed() -> void:
	camchagne.play()
	cam_num = 2


func _on_cam_button_3_pressed() -> void:
	camchagne.play()
	cam_num = 3


func _on_cam_button_4_pressed() -> void:
	camchagne.play()
	cam_num = 4
