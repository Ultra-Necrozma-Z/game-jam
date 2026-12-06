extends Node
@onready var masked: Sprite2D = $"../CanvasModulate/ui/masked"
var mask_on:bool = false
var burnout:bool = false
@onready var toxin_bar: ProgressBar = $"../CanvasModulate/ui/toxin_bar"
@onready var toxic_anim: AnimationPlayer = $"../CanvasModulate/ui/toxin_bar/toxic_anim"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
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

func _on_mask_button_pressed() -> void:
	if !mask_on and !burnout:
		mask_on = true
	elif mask_on:
		mask_on = false
