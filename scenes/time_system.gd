extends Node
@onready var entiergametime: Timer = $entiergametime
@onready var label_time_show: Label = $labelTimeShow
@onready var energ: Node2D = $"../energ"
@onready var ff_effect: AnimatedSprite2D = $"../CanvasModulate/ui/FF effect"
@onready var cam_enemy_move: Node2D = $"../cam_enemy_move"
@onready var animation_player: AnimationPlayer = $"../CanvasModulate/AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await animation_player.animation_finished
	entiergametime.timeout.connect(winner)
	if Globals.current_hour == 1:
		entiergametime.start(300)
	if Globals.current_hour == 2:
		cam_enemy_move.current_cam_num = 1
		entiergametime.start(240)
	if Globals.current_hour == 3:
		entiergametime.start(180)
	if Globals.current_hour == 4:
		entiergametime.start(120)
	if Globals.current_hour == 5:
		entiergametime.start(60)
	if Globals.current_hour == 0:
		entiergametime.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if entiergametime.is_stopped():
		return
	label_time_show.text = "%.1f" % entiergametime.time_left
	if entiergametime.time_left <= 60:
		ff_effect.visible = true
		Engine.time_scale = 1.3
		Globals.parry_amount = -3
		Globals.current_hour = 5
	elif entiergametime.time_left <= 120:
		Globals.current_hour = 4
	elif entiergametime.time_left <= 180:
		Globals.current_hour = 3
	elif entiergametime.time_left <= 240:
		Globals.current_hour = 2
	elif entiergametime.time_left <= 300:
		Globals.current_hour = 1
	elif entiergametime.time_left <= 360:
		Globals.current_hour = 0
	if int(entiergametime.time_left) == 360 or int(entiergametime.time_left) == 300 or int(entiergametime.time_left) == 240 or int(entiergametime.time_left) == 180 or int(entiergametime.time_left) == 120 or int(entiergametime.time_left) == 60:
		Globals.dookie.emit()

func winner():
	Globals.winner = true
