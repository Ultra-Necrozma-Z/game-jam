extends Node

@onready var masked: Sprite2D = $"../CanvasModulate/ui/masked"
@onready var toxin_bar: ProgressBar = $"../CanvasModulate/ui/toxin_bar"
@onready var toxic_anim: AnimationPlayer = $"../CanvasModulate/ui/toxin_bar/toxic_anim"
@onready var mask_button: Button = $"../CanvasModulate/ui/mask_button"
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var err: AudioStreamPlayer2D = $err
@onready var waht: AudioStreamPlayer2D = $waht
@onready var win_screen: ColorRect = $"../CanvasModulate/ui/win screen"

var mask_on:bool = false
var burnout:bool = false

func _ready() -> void:
	mask_button.pressed.connect(put_on_mask)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("mask"):
		put_on_mask()
		
	if Globals.maskbut == false or win_screen.visible:
		mask_button.visible = false
	if Globals.maskbut == true and !Globals.is_dead and !win_screen.visible:
		mask_button.visible = true
	if mask_on:
		toxin_bar.value -= .4
	elif !mask_on and toxin_bar.value <= 100 and !burnout:
		toxin_bar.value += .5
	elif !mask_on and burnout:
		toxin_bar.value += .1

	if toxin_bar.value == 0:
		burnout = true
		mask_on = false
	elif toxin_bar.value == 100:
		burnout = false

	if mask_on:
		masked.visible = true
	if !mask_on:
		masked.visible = false

	if burnout:
		toxic_anim.play("burned_oxy")
	elif !burnout:
		toxic_anim.play("RESET")

func put_on_mask():
	if !mask_on and !burnout and !win_screen.visible:
		audio_stream_player_2d.play()
		mask_on = true
	elif !mask_on and burnout:
		err.play()
	elif mask_on:
		waht.play()
		mask_on = false
