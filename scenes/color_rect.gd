extends ColorRect
@onready var retry_last_hour: Button = $"retry last hour"
@onready var quit: Button = $quit
@onready var cam_button: Button = $"../cam_button"
@onready var mask_button: Button = $"../mask_button"
@onready var label: Label = $Label
@onready var entiergametime: Timer = $"../../../TIME SYSTEM/entiergametime"
@onready var mask_logic: Node = $"../../../mask_logic"
@onready var cameras: Node = $"../../../cameras"
@onready var text_label: Label = $"../Text label"
@onready var announcer_mesg: Sprite2D = $"../announcer mesg"
@onready var camera: Sprite2D = $"../camera"
@onready var crack: Sprite2D = $crack
@onready var cracksound_d: AudioStreamPlayer2D = $cracksoundD
@onready var herewegoagain: AnimationPlayer = $herewegoagain
@onready var gameover_gone: AnimationPlayer = $gameover_gone
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var crakcbegpme: AnimationPlayer = $crakcbegpme
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
var called:bool = false
@onready var toxin_bar: ProgressBar = $"../toxin_bar"

func _ready() -> void:
	animation_player.play("fade")
	Globals.parry_amount = 0
	Globals.jumpscared = true
	Globals.is_dead = false

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("PARRY"):
		Globals.is_dead = true
	if Globals.is_dead == true:
		entiergametime.stop()
		announcer_mesg.visible = false
		text_label.visible = false
		if !called:
			appear()

func appear() -> void:
	toxin_bar.visible = false
	called = true
	camera.visible = false
	cameras.cams = false
	mask_logic.mask_on = false
	visible = true
	retry_last_hour.visible= true
	quit.visible = true
	cam_button.visible = false
	mask_button.visible = false
	label.visible = true
	if crack.visible == false:
		var crack_placement = randi_range(1, 4)
		if crack_placement == 1:
			crack.position = Vector2(175, 424)
		if crack_placement == 2: 
			crack.position = Vector2(175, 200)
		if crack_placement == 3:
			crack.position = Vector2(900, 200)
		if crack_placement == 4:
			crack.position = Vector2(900, 424)
		cracksound_d.play()
		crack.visible = true

func _on_retry_last_hour_pressed() -> void:
	retry_last_hour.visible = false
	quit.visible = false
	gameover_gone.play("fade")
	crakcbegpme.play("fa")
	await gameover_gone.animation_finished
	herewegoagain.play("gogogo")
	animated_sprite_2d.visible = true
	animated_sprite_2d.play("default")
	await animated_sprite_2d.animation_finished
	herewegoagain.play_backwards("gogogo")
	await herewegoagain.animation_finished
	get_tree().reload_current_scene.call_deferred()


func _on_quit_pressed() -> void:
	retry_last_hour.visible = false
	quit.visible = false
	gameover_gone.play("fade")
	crakcbegpme.play("fa")
	await gameover_gone.animation_finished
	get_tree().change_scene_to_file.bind("res://scenes/main_men_uu.tscn").call_deferred()
