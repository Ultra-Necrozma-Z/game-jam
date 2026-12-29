extends Node2D
@onready var startup: Button = $startup
@onready var tv_time: AnimatedSprite2D = $tv_time
@onready var startgame: Button = $startgame
@onready var settings: Button = $settings
@onready var panel: Panel = $Panel
@onready var exit: Button = $Exit
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var static_yue: AudioStreamPlayer2D = $"static(yue"
@onready var maintheme: AudioStreamPlayer2D = $maintheme
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d_2: Sprite2D = $Sprite2D2



func _ready() -> void:
	animation_player.play_backwards("fade")
	startup.pressed.connect(turn_on)
	startgame.pressed.connect(intothethickofit)
	settings.pressed.connect(showsettings)
	if Globals.winner:
		sprite_2d.visible = true
		if Globals.deaths == 0 and !Globals.changed or Globals.gotitonce:
			Globals.gotitonce = true
			sprite_2d_2.visible = true

func turn_on():
	startup.visible = false
	tv_time.play("turing on")
	static_yue.play()
	await tv_time.animation_finished
	static_yue.stop()
	maintheme.play()
	tv_time.play("lets-a-go")
	startgame.visible = true
	settings.visible = true
	exit.visible = true

func showsettings():
	panel.visible = true

func intothethickofit():
	var music_tween = create_tween()
	music_tween.tween_property(maintheme, "volume_db", -60.0, 0.4)
	animation_player.play("fade")
	await animation_player.animation_finished
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_exitsettings_pressed() -> void:
	panel.visible = false


func _on_exit_pressed() -> void:
	if !OS.has_feature("web"):
		get_tree().quit()
