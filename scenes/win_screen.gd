extends ColorRect
@onready var entiergametime: Timer = $"../../../TIME SYSTEM/entiergametime"
@onready var label: Label = $Label
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _ready() -> void:
	entiergametime.timeout.connect(winner_winner)

func winner_winner():
	visible = true
	label.visible = true
	Globals.winner = true
	audio_stream_player_2d.play()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_men_uu.tscn")
