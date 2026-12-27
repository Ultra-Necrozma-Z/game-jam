extends ColorRect
@onready var entiergametime: Timer = $"../../../TIME SYSTEM/entiergametime"
@onready var label: Label = $Label
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var toxin_bar: ProgressBar = $"../toxin_bar"
@onready var cameras: Node = $"../../../cameras"
@onready var camera: Sprite2D = $"../camera"
@onready var mask_logic: Node = $"../../../mask_logic"
@onready var cam_button: Button = $"../cam_button"
@onready var mask_button: Button = $"../mask_button"
@onready var label_2: Label = $Label2


func _ready() -> void:
	entiergametime.timeout.connect(winner_winner)

func _physics_process(_delta: float) -> void:
	if visible:
		cam_button.visible = false
		mask_button.visible = false
func winner_winner():
	Globals.jumpscared = true
	label_2.text = "Deaths: %s" % Globals.deaths
	Engine.time_scale = 1
	visible = true
	label.visible = true
	Globals.winner = true
	Globals.current_hour = 0
	audio_stream_player_2d.play()
	toxin_bar.visible = false
	camera.visible = false
	cameras.cams = false
	mask_logic.mask_on = false
	visible = true 
	cam_button.visible = false
	mask_button.visible = false
	label.visible = true

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file.bind("res://scenes/main_men_uu.tscn").call_deferred()
