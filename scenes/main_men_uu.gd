extends Node2D
@onready var startup: Button = $startup
@onready var tv_time: AnimatedSprite2D = $tv_time
@onready var startgame: Button = $startgame
@onready var settings: Button = $settings


func _ready() -> void:
	startup.pressed.connect(turn_on)
	startgame.pressed.connect(intothethickofit)

func turn_on():
	startup.visible = false
	tv_time.play("turing on")
	await tv_time.animation_finished
	tv_time.play("lets-a-go")
	startgame.visible = true
	settings.visible = true

func intothethickofit():
	get_tree().change_scene_to_file("res://scenes/game.tscn")
